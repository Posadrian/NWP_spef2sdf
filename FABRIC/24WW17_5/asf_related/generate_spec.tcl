
proc find_cells_with_ufi_interface { block_names } {

	if {[llength $block_names] == 0} {
		puts "-E- Enter a non-zero list of block names"
		return 0
	}

	array unset ufi_modules 
	foreach block_name $block_names {
		set cells [get_cells  -hier -filter "full_name=~${block_name}/*"]

	        # exclude UFI repeater modules
        	set cells [remove_from_collection $cells [get_cells -hier -filter "full_name=~*ufi_rpt*"]]
                # exclude clkgate cells
        	set cells [remove_from_collection $cells [get_cells -hier -filter "full_name=~*clkgate*"]]
		# exclude physical only cells
	        set cells [remove_from_collection $cells [get_cells -hier -filter "full_name=~*physonly*"]]

		set ufi_filter "full_name=~*_ufi_a2f_*   || full_name=~*_ufi_f2a_*  || 
	                 	full_name=~*_ufi_*_a2f_* || full_name=~*ufi_*_f2a_* ||
	                	full_name=~*_ufi_A2F_*   || full_name=~*ufi_F2A_*   ||
	               		full_name=~*_ufi_*_A2F_* || full_name=~*ufi_*_F2A_*"

		foreach_in_collection c $cells {
			set ufi_pins [get_pins -of_objects [get_cells $c] -filter $ufi_filter]
			if {[sizeof_collection $ufi_pins] > 0} {
				set ref_name [get_attribute $c ref_name]
				lappend ufi_modules($ref_name) [get_object_name $c]
			}
		}
	}

	foreach module [lsort -dict [array names ufi_modules]] {
		puts "$module"
		foreach c $ufi_modules($module) {
			puts "\t$c"
		}
	}

	puts "UFI MODULES"
	foreach module [lsort -dict [array names ufi_modules]] {
		puts "$module"
	}

}


proc generate_ufi_spec { block_name } {

	set block_ref [get_attribute $block_name ref_name]
	puts "-I- Block: $block_name (ref: [get_attribute $block_name ref_name])"

	set ufi_filter "full_name=~*_ufi_a2f_*   || full_name=~*_ufi_f2a_*  || 
	                full_name=~*_ufi_*_a2f_* || full_name=~*ufi_*_f2a_* ||
	                full_name=~*_ufi_A2F_*   || full_name=~*ufi_F2A_*   ||
	                full_name=~*_ufi_*_A2F_* || full_name=~*ufi_*_F2A_*"
        set block_ports [get_pins -of_object [get_cells $block_name] -filter $ufi_filter]
        set ufi_feedthru [filter_collection $block_ports "name=~*FEEDTHRU*"]
	set ufi_ports  [remove_from_collection $block_ports $ufi_feedthru]

	set ufi_port_names [lsort -dict [get_object_name $ufi_ports]]
        set ufi_ft_names   [lsort -dict [get_object_name $ufi_feedthru]]

	# UFI ports
	set ufi_pin_spec [dict create]

	foreach port_name $ufi_port_names {
		set direction [get_attribute [get_pins $port_name] direction]
		set port_name [lindex [split $port_name "/"] end]

		if { [regexp {\S+\[(\d+)\]$} $port_name match sub] } {
			regsub "\\\[${sub}\]$" $match "\[*\]" regex_port_name
		        dict set ufi_pin_spec $regex_port_name $direction
		} else {
			dict set ufi_pin_spec $port_name $direction
		}
		#dict set ufi_pin_spec $port_name $direction
	}

	# write to file
	set ufi_pin_file ${block_ref}_UFI_spec.csv
	if { [catch {set out_file [open $ufi_pin_file "w"]}] } {
	    	puts "-E- Unable to open output file $ufi_pin_file"
	    	return 0
	}
	puts $out_file "Partition,Port-Regex,Dir,Delay(ps),RefClock,RefClkEdge,LibSetupTime"
	set setup 30 
        set period_uclk_mem 500

	dict for {port info} $ufi_pin_spec {
		set dir [dict get $ufi_pin_spec $port]
		if {$dir eq "in"} {
			if { [regexp {ufi_f2a_data_F2A_data_early_valid|ufi_f2a_rsp_F2A_rsp_early_valid|ufi_f2a_req_F2A_req_early_valid|ufi_f2a_data_F2A_data_is_valid|ufi_f2a_req_F2A_req_is_valid|ufi_f2a_rsp_F2A_rsp_is_valid} $port] } {      
                            #[regexp {ula_d2d_layer0_ufi_f2a_data_F2A_data_early_valid|ula_d2d_layer0_ufi_f2a_rsp_F2A_rsp_early_valid|ula_d2d_layer0_ufi_f2a_req_F2A_req_early_valid|ula_d2d_ufi_f2a_global_F2A_txcon_req|ula_d2d_layer0_ufi_f2a_data_F2A_data_is_valid|ula_d2d_layer0_ufi_f2a_req_F2A_req_is_valid|ula_d2d_layer0_ufi_f2a_rsp_F2A_rsp_is_valid} $port]
                            set delay [expr 2 * 30] ;# 2 buffers
			} else {
			    set delay [expr 1 * 30] ;# 1 buffers
			}

                        if {$block_ref eq "parscfubrd2dcbbtop"} {  ;# bridge is no longer flop-bound!
                            set delay [0.3*$period_uclk_mem - 50 - 14] ;# uncertainty=50 jitter=14
                        }
		} else {  ;# OUTPUT
			# special cases for certain pins
			if { [regexp {ula_d2d_layer0_ufi_a2f_req_A2F_req_header|ula_d2d_layer0_ufi_a2f_req_A2F_req_protocol_id|ula_d2d_layer0_ufi_a2f_req_A2F_req_vc_id|ula_d2d_layer0_ufi_a2f_req_A2F_req_shared_credit} $port] } {
		                set delay [expr 35+20+20]   ;# clocktoq + buffer + 1 logic
				set delay [expr 40+25]  ;# clktoq + buffer for now

		        } elseif { [regexp {ula_d2d_layer0_ufi_a2f_data_A2F_data_early_valid|ula_d2d_layer0_ufi_a2f_req_A2F_req_early_valid} $port] } {
				set delay [expr 35+20+60]   ;# clocktoq + buffer + 3 logic
				set delay [expr 40+25]  ;# clktoq + buffer for now

			} else {
				set delay [expr 40+25]  ;# clktoq + buffer 
			}
                        if {$block_ref eq "parscfubrd2dcbbtop"} {  ;# bridge is no longer flop-bound!
                            set delay [expr 0.3*$period_uclk_mem - 50 - 14] ;# uncertainty=50 jitter=14
                        }
		}
                if {$dir eq "in"} {
                    puts $out_file "$block_ref,$port,$dir,$delay,uclk_mem,r,$setup"
                } else {
                    puts $out_file "$block_ref,$port,$dir,$delay,uclk_mem,r"
                }
	}
	close $out_file

	#
	# UFI feedthroughs
	set ufi_ft_spec  [dict create]

	foreach port_name $ufi_ft_names {
		set direction [get_attribute [get_pins $port_name] direction]
		set port_name [lindex [split $port_name "/"] end]

		dict set ufi_ft_spec $port_name $direction
	}

	set ufi_ft_file ${block_ref}_ufi_feedthru.txt
	if { [catch {set out_file [open $ufi_ft_file "w"]}] } {
	    	puts "-E- Unable to open output file $ufi_ft_file"
	    	return 0
	}
	dict for {port info} $ufi_ft_spec {
		set dir [dict get $ufi_ft_spec $port]
		puts $out_file "$port,$dir"
	}
	close $out_file

	#puts "Number of UFI ports: [dict size $ufi_pin_spec]"
	#puts "Number of UFI feedthroughs: [dict size $ufi_ft_spec]"
}


proc generate_mio_spec { block_name } {

	set block_ref [get_attribute $block_name ref_name]
	puts "-I- Block: $block_name (ref: [get_attribute $block_name ref_name])"

        set ct_lfclk_1g_mio 1000.0
        set ct_lfclk_2g_mio 500.0
        set ct_uclk_io      500.0

	set ufi_filter ""
        switch $block_ref {
            parmiofblpl_txfcr {
                #set mio_filter "name=~arbmux_top_uio_0_lpif_x16_lnk1_* || name=~fblptop_uio_0_lpif_x16_lnk1_* || name=~sbpe_parmiofblpl_txfcr_uximux_lpif_x16_lnk2_*"
                #set mio_filter_1 "name=~arbmux_top_uio_0_lpif_x16_lnk1_* || name=~fblptop_uio_0_lpif_x16_lnk1_*"
                #set mio_filter_2 "name=~sbpe_parmiofblpl_txfcr_uximux_lpif_x16_lnk2_*"

                set mio_filter_1 "name=~arbmux_top_lpif_x16_lnk1_data_* || name=~arbmux_top_lpif_x16_lnk1_*"
                set mio_filter_2 "name=~sbpe_parmiofblpl_txfcr_uximux_lpif_x16_lnk2_*"

                set pin_spec [dict create]
                dict set pin_spec $mio_filter_1 clock lfclk_1g_mio
                dict set pin_spec $mio_filter_2 clock lfclk_1g_mio
                #dict set pin_spec $mio_filter_1 delay [expr $ct_lfclk_1g_mio * 0.7]
                dict set pin_spec $mio_filter_1 delay "flop_bound"
                #
                #dict set pin_spec $mio_filter_2 delay [expr $ct_lfclk_1g_mio * 0.5]
                dict set pin_spec $mio_filter_2 delay "flop_bound"
            }

            parmiocxltx {
                #set mio_filter "name=~cxlcm_host_tx_top_uio_0_cxlcm_lpif_lp_* || name=~fblptop_uio_0_lpif_x16_lnk1_* || name=~ufi_rpt1_f2a_*"
                #set mio_filter_1 "name=~cxlcm_host_tx_top_uio_0_cxlcm_lpif_lp_*"  ;# output pins only
                #set mio_filter_2 "name=~fblptop_uio_0_lpif_x16_lnk1_*"            ;# input pins only
                #set mio_filter_3 "name=~ufi_rpt1_f2a_*"

                set mio_filter_1 "name=~cxlcm_host_tx_top_cxlcm_lpif_* && direction==out"
                set mio_filter_2 "name=~cxlcm_host_tx_top_cxlcm_lpif_* && direction==in"
                set mio_filter_3 "name=~cxlcm_host_tx_top_*_f2a_*"

                set pin_spec [dict create]
                dict set pin_spec $mio_filter_1 clock lfclk_1g_mio
                dict set pin_spec $mio_filter_2 clock lfclk_1g_mio
                dict set pin_spec $mio_filter_3 clock lfclk_2g_mio

                set internal_delay [expr $ct_lfclk_1g_mio * 0.95 - 610]
                set delay [expr ($internal_delay > [expr $ct_lfclk_1g_mio * 0.45]) ? [expr $ct_lfclk_1g_mio * 0.45] : $internal_delay]  ;# cap at 45% CT
                dict set pin_spec $mio_filter_1 delay $delay
                #
                set internal_delay [expr $ct_lfclk_1g_mio * 0.95 - 610]
                set delay [expr ($internal_delay > [expr $ct_lfclk_1g_mio * 0.45]) ? [expr $ct_lfclk_1g_mio * 0.45] : $internal_delay]  ;# cap at 45% CT
                dict set pin_spec $mio_filter_2 delay $delay
                #
                dict set pin_spec $mio_filter_3 delay "flop_bound"
            }

            parmiocxlrx {
                #set mio_filter "name=~fblptop_uio_0_lpif_x16_lnk1_* || name=~ufi_rpt0_a2f_*"
                #set mio_filter_1 "name=~fblptop_uio_0_lpif_x16_lnk1_*"  ;# input pins only
                #set mio_filter_2 "name=~ufi_rpt0_a2f_*"                 ;# connects to ULA
                set mio_filter_1 "name=~cxlcm_host_rx_top_cxlcm_lpif_*"  ;# input pins only
                set mio_filter_2 "name=~cxlcm_host_rx_top_*a2f*"         ;# connects to ULA

                set pin_spec [dict create]
                dict set pin_spec $mio_filter_1 clock lfclk_1g_mio
                dict set pin_spec $mio_filter_2 clock lfclk_2g_mio
                
                set internal_delay [expr $ct_lfclk_1g_mio * 0.95 - 840]
                set delay [expr ($internal_delay > [expr $ct_lfclk_1g_mio * 0.45]) ? [expr $ct_lfclk_1g_mio * 0.45] : $internal_delay]  ;# cap at 45% CT
                dict set pin_spec $mio_filter_1 delay $delay
                #
                dict set pin_spec $mio_filter_2 delay "flop_bound"
            }

            parmioula {
                #set mio_filter "name=~fblptop_uio_0_fblp_uxi_per_port_lpif_signals_0ULA_LPIF__Perport_Agent_* || name=~fblptop_uio_0_fblp_uxi_lpif_shared_signals_0ULA_LPIF__Shared_Agent_* || name=~ ula_uio_uio_0_ula_uio_* || name=~parmiostaticmux_uio_0_agt_side_o_uxi_* || name=~ufi_rpt0_a2f_* || name=~ufi_rpt1_f2a_*"
                #set mio_filter_1 "name=~fblptop_uio_0_fblp_uxi_per_port_lpif_signals_0ULA_LPIF__Perport_Agent_* || name=~fblptop_uio_0_fblp_uxi_lpif_shared_signals_0ULA_LPIF__Shared_Agent_*"
                #set mio_filter_2 "name=~ ula_uio_uio_0_ula_uio_* || name=~parmiostaticmux_uio_0_agt_side_o_uxi_* || name=~ufi_rpt0_a2f_* || name=~ufi_rpt1_f2a_*"  ;# last two are FEEDTHRU
                set mio_filter_1 "name=~ula_uio_uio_0_ULA_LPIF_*"
                set mio_filter_2 "name=~ula_uio_uio_0_ula_uio_* || name=~ufi_rpt0_a2f_* || name=~ufi_rpt0_a2f_*"  ;# last two are FEEDTHRU

                set pin_spec [dict create]
                dict set pin_spec $mio_filter_1 clock lfclk_1g_mio
                dict set pin_spec $mio_filter_2 clock lfclk_2g_mio

                set internal_delay [expr $ct_lfclk_1g_mio * 0.95 - 800]
                set delay [expr ($internal_delay > [expr $ct_lfclk_1g_mio * 0.45]) ? [expr $ct_lfclk_1g_mio * 0.45] : $internal_delay]  ;# cap at 45% CT
                dict set pin_spec $mio_filter_1 delay $delay
                #
                dict set pin_spec $mio_filter_2 delay "flop_bound"
            }

            parmioasfhiop {
                #set mio_filter "name=~ufi_asf_hiop_uio_0_agent_ufi_*"
                #set mio_filter_valid "name=~*_valid || name=~*_shared"
                #set mio_filter_dstrs "name=~ufi_asf_hiop_uio_0_agent_ufi_*_distress_resource*"
                #set mio_filter_other "name=~ufi_asf_hiop_uio_0_agent_ufi_* && name!~*_valid && name!~*_shared && name!~*_distress_resource*"

                set mio_filter       "name=~ufi_asf_hiop_agent_ufi_*"
                set mio_filter_valid "name=~ufi_asf_hiop_agent_ufi_*_valid || name=~ufi_asf_hiop_agent_ufi_*_shared"
                set mio_filter_dstrs "name=~ufi_asf_hiop_agent_ufi_*_distress_resource*"
                set mio_filter_other "name=~ufi_asf_hiop_agent_ufi_* && name!~*_valid && name!~*_shared && name!~*_distress_resource*"

                set brg_filter       "name=~sbpe_parmioasfhiop_ufi_asf_hiop_fabric_ufi_*"
                set brg_filter_valid "name=~sbpe_parmioasfhiop_ufi_asf_hiop_fabric_ufi_*_valid || name=~sbpe_parmioasfhiop_ufi_asf_hiop_fabric_ufi_*_shared"
                set brg_filter_other "name=~sbpe_parmioasfhiop_ufi_asf_hiop_fabric_ufi_* && name!~*_valid && name!~*_shared"

                set pin_spec [dict create]
                dict set pin_spec $mio_filter_valid clock lfclk_2g_mio
                dict set pin_spec $mio_filter_dstrs clock lfclk_2g_mio
                dict set pin_spec $mio_filter_other clock lfclk_2g_mio
                dict set pin_spec $brg_filter_valid clock uclk_io
                dict set pin_spec $brg_filter_other clock uclk_io

                set delay [expr 5 * 20]  ;# for valid signals w/ 5 stages of logic
                dict set pin_spec $mio_filter_valid delay $delay
                #
                set delay [expr 4 * 20]  ;# for distress_resource signals w/ 4 stages of logic
                dict set pin_spec $mio_filter_dstrs delay $delay
                #
                set internal_delay [expr $ct_lfclk_2g_mio * 0.95 - 325]
                set delay [expr ($internal_delay > [expr $ct_lfclk_2g_mio * 0.45]) ? [expr $ct_lfclk_2g_mio * 0.45] : $internal_delay]  ;# cap at 45% CT
                dict set pin_spec $mio_filter_other delay $delay
                #
                set delay [expr 6 * 20]  ;# for valid signals w/ 6 stages of logic
                dict set pin_spec $brg_filter_valid delay $delay
                #
                set internal_delay [expr $ct_uclk_io * 0.95 - 325]
                set delay [expr ($internal_delay > [expr $ct_uclk_io * 0.45]) ? [expr $ct_uclk_io * 0.45] : $internal_delay]  ;# cap at 45% CT
                dict set pin_spec $brg_filter_other delay $delay
            }

            parmiocpc {
                #set mio_filter "name=~ufi_asf_hiop_uio_0_agent_ufi_*"
                set mio_filter "name=~hiop_cpc_ufi_*" 

                set pin_spec [dict create]
                dict set pin_spec $mio_filter clock lfclk_2g_mio
                dict set pin_spec $mio_filter delay "flop_bound"
            }

            parmioiommu_pwt {
                #set mio_filter "name=~ufi_asf_iommu_uio_0_agent_ufi_*"
                set mio_filter "name=~iommu_pwtrk_ufi_*"

                set pin_spec [dict create]
                dict set pin_spec $mio_filter clock lfclk_1g_mio
                dict set pin_spec $mio_filter delay "flop_bound"
            }
            
            parmioiommu_tlb {
                #set mio_filter "name=~hiop_itc_uio_0_sfi_iommu_* || name=~iommu_iotlb_uio_0_SFI_*"
                set mio_filter "name=~iommu_iotlb_SFI_*"

                set pin_spec [dict create]
                dict set pin_spec $mio_filter clock lfclk_1g_mio
                dict set pin_spec $mio_filter delay "flop_bound"
            }

            parmioasfiommu {
                #set mio_filter "name=~ufi_asf_iommu_uio_0_agent_ufi_*"
                #set mio_filter_valid "name=~*_valid || name=~*_shared"
                #set mio_filter_dstrs "name=~ufi_asf_iommu_uio_0_agent_ufi_*_distress_resource*"
                #set mio_filter_other "(name=~ufi_asf_iommu_uio_0_agent_ufi_*) && name!~*_valid && name!~*_shared && name!~*_distress_resource*"

                set mio_filter       "name=~ufi_asf_iommu_agent_ufi_*"
                set mio_filter_valid "name=~ufi_asf_iommu_agent_ufi_*_valid || name=~ufi_asf_iommu_agent_ufi_*_shared"
                set mio_filter_dstrs "name=~ufi_asf_iommu_agent_ufi_*_distress_resource*"
                set mio_filter_other "(name=~ufi_asf_iommu_agent_ufi_*) && name!~*_valid && name!~*_shared && name!~*_distress_resource*"

                set brg_filter       "name=~sbpe_parmioasfiommu_ufi_asf_iommu_fabric_ufi_*"
                set brg_filter_valid "name=~sbpe_parmioasfiommu_ufi_asf_iommu_fabric_ufi_*_valid || name=~sbpe_parmioasfiommu_ufi_asf_iommu_fabric_ufi_*_shared"
                set brg_filter_dstrs "name=~sbpe_parmioasfiommu_ufi_asf_iommu_fabric_ufi_*_distress_resource*"
                set brg_filter_other "(name=~sbpe_parmioasfiommu_ufi_asf_iommu_fabric_ufi_*) && name!~*_valid && name!~*_shared && name!~*_distress_resource*"
                
                set pin_spec [dict create]
                dict set pin_spec $mio_filter_valid clock lfclk_2g_mio
                dict set pin_spec $mio_filter_dstrs clock lfclk_2g_mio
                dict set pin_spec $mio_filter_other clock lfclk_2g_mio
                dict set pin_spec $brg_filter_valid clock uclk_io
                dict set pin_spec $brg_filter_dstrs clock uclk_io
                dict set pin_spec $brg_filter_other clock uclk_io

                set delay [expr 5 * 20]  ;# for valid signals w/ 5 stages of logic
                dict set pin_spec $mio_filter_valid delay $delay
                #
                set delay [expr 4 * 20]  ;# for distress_resource signals w/ 4 stages of logic
                dict set pin_spec $mio_filter_dstrs delay $delay
                #
                set internal_delay [expr $ct_lfclk_2g_mio * 0.95 - 360]
                set delay [expr ($internal_delay > [expr $ct_lfclk_2g_mio * 0.45]) ? [expr $ct_lfclk_2g_mio * 0.45] : $internal_delay]  ;# cap at 45% CT
                dict set pin_spec $mio_filter_other delay $delay
                #
                set delay [expr 6 * 20]  ;# for valid signals w/ 6 stages of logic
                dict set pin_spec $brg_filter_valid delay $delay
                #
                set delay [expr 3 * 20]  ;# for distress_resource signals w/ 3 stages of logic
                dict set pin_spec $brg_filter_dstrs delay $delay
                #
                set internal_delay [expr $ct_uclk_io * 0.95 - 360]
                set delay [expr ($internal_delay > [expr $ct_uclk_io * 0.45]) ? [expr $ct_uclk_io * 0.45] : $internal_delay]  ;# cap at 45% CT
                dict set pin_spec $brg_filter_other delay $delay
            }

            parmiostaticmux {
                #set mio_filter "name=~ufi_rpt0_a2f_* || name=~ufi_rpt1_f2a_* || name=~ufi_rpt1_a2f_* || name=~ufi_rpt0_f2a_* || name=~ufi_mux_uxi_cxl_uio_0_asf_side_o_A2F_* || name=~ufi_mux_uxi_cxl_uio_0_asf_side_o_F2A_* || name=~agt_side_i_uxi_* || name=~agt_side_o_uxi_*"
                #set mio_filter_1 "name=~ufi_rpt0_a2f_* || name=~ufi_rpt1_f2a_* || name=~agt_side_i_uxi_* || name=~agt_side_o_uxi_*"  ;# left edge
                #set mio_filter_2 "name=~ufi_rpt1_a2f_* || name=~ufi_rpt0_f2a_* || name=~ufi_mux_uxi_cxl_uio_0_asf_side_o_A2F_* || name=~ufi_mux_uxi_cxl_uio_0_asf_side_o_F2A_*"  ;# right edge
                #set mio_filter_flop  "name=~ufi_rpt1_a2f_* || name=~ufi_rpt0_f2a_* || name=~ufi_mux_uxi_cxl_uio_0_asf_side_o_A2F_* || name=~ufi_mux_uxi_cxl_uio_0_asf_side_o_F2A_*"
                set mio_filter_cxlrx "name=~ufi_rpt0_a2f_*_agent_side_ufi_a2f_*"
                set mio_filter_cxltx "name=~ufi_rpt1_f2a_*_agent_side_ufi_f2a_*"
                set mio_filter_ula   "name=~agt_side_i_uxi_A2F_* || name=~agt_side_i_uxi_F2A_* || name=~agt_side_o_uxi_A2F_* || name=~agt_side_o_uxi_F2A_*"
                set mio_filter_flop  "name=~ufi_rpt0_a2f_*_bridge_side_ufi_a2f_* || name=~ufi_rpt1_f2a_*_bridge_side_ufi_f2a_* || name=~ufi_mux_uxi_cxl_asf_side_*"
                
                set pin_spec [dict create]
                dict set pin_spec $mio_filter_cxlrx clock lfclk_2g_mio
                dict set pin_spec $mio_filter_cxltx clock lfclk_2g_mio
                dict set pin_spec $mio_filter_ula   clock lfclk_2g_mio
                dict set pin_spec $mio_filter_flop  clock lfclk_2g_mio

                #set internal_delay [expr $ct_lfclk_2g_mio * 0.95 - 475]
                set internal_delay [expr $ct_lfclk_2g_mio - 475]  ;# too tight
                set delay [expr ($internal_delay > [expr $ct_lfclk_2g_mio * 0.45]) ? [expr $ct_lfclk_2g_mio * 0.45] : $internal_delay]  ;# cap at 45% CT
                dict set pin_spec $mio_filter_cxlrx delay $delay
                #
                set internal_delay [expr $ct_lfclk_2g_mio * 0.95 - 450]
                set delay [expr ($internal_delay > [expr $ct_lfclk_2g_mio * 0.45]) ? [expr $ct_lfclk_2g_mio * 0.45] : $internal_delay]  ;# cap at 45% CT
                dict set pin_spec $mio_filter_cxltx delay $delay
                #
                set internal_delay [expr $ct_lfclk_2g_mio * 0.95 - 380]
                set delay [expr ($internal_delay > [expr $ct_lfclk_2g_mio * 0.45]) ? [expr $ct_lfclk_2g_mio * 0.45] : $internal_delay]  ;# cap at 45% CT
                dict set pin_spec $mio_filter_ula delay $delay
                #
                #set internal_delay [expr $ct_lfclk_2g_mio * 0.95 - 495]
                set internal_delay [expr $ct_lfclk_2g_mio - 490]  ;# too tight
                set delay [expr ($internal_delay > [expr $ct_lfclk_2g_mio * 0.45]) ? [expr $ct_lfclk_2g_mio * 0.45] : $internal_delay]  ;# cap at 45% CT
                dict set pin_spec $mio_filter_flop delay $delay
            }

            parmioufiflop {
                #set mio_filter "name=~ufi_rpt1_a2f_* || name=~ufi_rpt0_f2a_* || name=~ufi_mux_uxi_cxl_uio_0_asf_side_o_A2F_* || name=~ufi_mux_uxi_cxl_uio_0_asf_side_o_F2A_* || name=~ufi_asf_cxlcm_uxi_uio_0_*"
                set mio_filter "name=~ufi_rpt1_a2f_* || name=~ufi_rpt0_f2a_*"
                set pin_spec [dict create]
                dict set pin_spec $mio_filter clock lfclk_2g_mio
                dict set pin_spec $mio_filter delay "flop_bound"
            }

            parmioasfcxl {
                #set mio_filter "name=~ufi_asf_cxlcm_uxi_uio_0_agent_ufi_*"
                #set mio_filter_valid "name=~ufi_asf_cxlcm_uxi_uio_0_agent_ufi_*_valid || name=~ufi_asf_cxlcm_uxi_uio_0_agent_ufi_*_shared && direction==in"
                #set mio_filter_dstrs "name=~ufi_asf_cxlcm_uxi_uio_0_agent_ufi_*_distress_resource*"
                #set mio_filter_other "name=~ufi_asf_cxlcm_uxi_uio_0_agent_ufi_* && name!~*_valid && name!~*_shared && name!~*_distress_resource*"

                set mio_filter       "name=~ufi_asf_cxlcm_uxi_agent_ufi_*"
                set mio_filter_valid "name=~ufi_asf_cxlcm_uxi_agent_ufi_*_valid || name=~ufi_asf_cxlcm_uxi_agent_ufi_*_shared && direction==in"
                set mio_filter_dstrs "name=~ufi_asf_cxlcm_uxi_agent_ufi_*_distress_resource*"
                set mio_filter_other "name=~ufi_asf_cxlcm_uxi_agent_ufi_* && name!~*_valid && name!~*_shared && name!~*_distress_resource*"

                set brg_filter_valid "name=~sbpe_parmioasfcxl_ufi_asf_cxlcm_uxi_fabric_ufi_*_valid || name=~sbpe_parmioasfcxl_ufi_asf_cxlcm_uxi_fabric_ufi_*_shared && direction==in"
                set brg_filter_dstrs "name=~sbpe_parmioasfcxl_ufi_asf_cxlcm_uxi_fabric_ufi_*_distress_resource*"
                set brg_filter_other "name=~sbpe_parmioasfcxl_ufi_asf_cxlcm_uxi_fabric_ufi_* && name!~*_valid && name!~*_shared && name!~*_distress_resource*"

                set pin_spec [dict create]
                dict set pin_spec $mio_filter_valid clock lfclk_2g_mio
                dict set pin_spec $mio_filter_dstrs clock lfclk_2g_mio
                dict set pin_spec $mio_filter_other clock lfclk_2g_mio
                dict set pin_spec $brg_filter_valid clock uclk_io
                dict set pin_spec $brg_filter_dstrs clock uclk_io
                dict set pin_spec $brg_filter_other clock uclk_io

                set delay [expr 5 * 20]  ;# for valid signals w/ 5 stages of logic
                dict set pin_spec $mio_filter_valid delay $delay
                #
                set delay [expr 4 * 20]  ;# for distress_resource signals w/ 4 stages of logic
                dict set pin_spec $mio_filter_dstrs delay $delay
                #
                set internal_delay [expr $ct_lfclk_2g_mio * 0.95 - 360]
                set delay [expr ($internal_delay > [expr $ct_lfclk_2g_mio * 0.45]) ? [expr $ct_lfclk_2g_mio * 0.45] : $internal_delay]  ;# cap at 45% CT
                dict set pin_spec $mio_filter_other delay $delay
                #
                set delay [expr 6 * 20]  ;# for valid signals w/ 6 stages of logic
                dict set pin_spec $brg_filter_valid delay $delay
                #
                set delay [expr 3 * 20]  ;# for distress_resource signals w/ 3 stages of logic
                dict set pin_spec $brg_filter_dstrs delay $delay
                #
                set internal_delay [expr $ct_uclk_io * 0.95 - 360]
                set delay [expr ($internal_delay > [expr $ct_uclk_io * 0.45]) ? [expr $ct_uclk_io * 0.45] : $internal_delay]  ;# cap at 45% CT
                dict set pin_spec $brg_filter_other delay $delay
            }

            parmiootc {
                #set mio_filter "name=~iommu_iotlb_uio_0_SFI_*"
                set mio_filter "name=~hiop_otc_sfi_* || name=~hiop_cpc_a2f_* || name=~hiop_cpc_cpc2iosu_* || name=~hiop_cpc_cpc2otc_* || name=~hiop_otc_otc2itc_* || name=~hiop_otc_otc2cpc_* || name=~hiop_otc_misc2itc_* || name=~hiop_otc_iosu2cpc_*"

                set pin_spec [dict create]
                dict set pin_spec $mio_filter clock lfclk_1g_mio

                set internal_delay [expr $ct_lfclk_1g_mio * 0.95 - 660]
                set delay [expr ($internal_delay > [expr $ct_lfclk_1g_mio * 0.45]) ? [expr $ct_lfclk_1g_mio * 0.45] : $internal_delay]  ;# cap at 45% CT
                dict set pin_spec $mio_filter delay $delay
            }

            parmioitc {
                #set mio_filter "name=~hiop_itc_uio_0_sfi_iommu_ordered_* || name=~iommu_iotlb_uio_0_SFI_* || name=~hiop_itc_uio_0_sfi_iommu_upstream_*"
                set mio_filter "name=~hiop_itc_sfi_*"

                set pin_spec [dict create]
                dict set pin_spec $mio_filter clock lfclk_1g_mio

                set internal_delay [expr $ct_lfclk_1g_mio * 0.95 - 530]
                set delay [expr ($internal_delay > [expr $ct_lfclk_1g_mio * 0.45]) ? [expr $ct_lfclk_1g_mio * 0.45] : $internal_delay]  ;# cap at 45% CT
                dict set pin_spec $mio_filter delay $delay
            }

            parmiopcie6trcore {
                set mio_filter "name=~trx_pcie_txn_sfi_* || name=~trx_tr2tt_* || name=~txn_tr2tt_* || name=~txn_tt2tr_*"

                set pin_spec [dict create]
                dict set pin_spec $mio_filter clock lfclk_1g_mio          
                dict set pin_spec $mio_filter delay "flop_bound"
            }
            
            parmiopcie6ttcore {
                set mio_filter "name=~txn_pcie_txn_sfi_* || name=~trx_tr2tt_* || name=~txn_tr2tt_* || name=~txn_tt2tr_* || name=~txn_t2l_* || name=~txn_t2pl_* || name=~phy_p2t_* || name=~phy_t2p_* || name=~txn_p2t_* || name=~txn_t2p_* || name=~lnk_l2t_* || name=~lnk_li2ti_* || name=~rti_tr2tt_*"

                set pin_spec [dict create]
                dict set pin_spec $mio_filter clock lfclk_1g_mio          
                dict set pin_spec $mio_filter delay "flop_bound"
            }

            parmiopcie6tridelldp {
                set mio_filter "name=~phy_p2t_* || name=~txn_p2t_* || name=~txn_l2t_* || name=~txn_t2l_* || name=~txn_t2p_* || name=~txn_t2pl_* || name=~lnk_l2t_* || name=~rti_tr2tt_* || name=~rti_ide_rxn_* || name=~tti_to2lo_* || name=~phy_dphy_lpif_*"

                set pin_spec [dict create]
                dict set pin_spec $mio_filter clock lfclk_1g_mio          
                dict set pin_spec $mio_filter delay "flop_bound"
            }

            parmiopcie6ttidecee {
                set mio_filter "name=~rti_ide_rxn_* || name=~lnk_lo2to_* || name=~tti_to2lo_* || name=~rti_tr2tt_ide_* || name=~tti_tt2tr_ide_*"

                set pin_spec [dict create]
                dict set pin_spec $mio_filter clock lfclk_1g_mio          
                dict set pin_spec $mio_filter delay "flop_bound"
            }
        }


        # aggragated MIO ports spec dictionary 
        set mio_pin_spec [dict create]

        dict for {port_filter info} $pin_spec {
            #puts "Filter: $port_filter"
            dict with info {
                #puts "\tClock: $clock Delay: $delay"
                
                set block_ports [get_pins -of_object [get_cells $block_name] -filter $port_filter]
                set mio_feedthru [filter_collection $block_ports "name=~*FEEDTHRU*"]
                set mio_ports  [remove_from_collection $block_ports $mio_feedthru]
                set mio_port_names [lsort -dict [get_object_name $mio_ports]]
                set mio_ft_names   [lsort -dict [get_object_name $mio_feedthru]]


                foreach port_name $mio_port_names {
                    set direction [get_attribute [get_pins $port_name] direction]
                    set port_name [lindex [split $port_name "/"] end]
                    if { [regexp {\S+\[(\d+)\]$} $port_name match sub] } {
                        regsub "\\\[${sub}\]$" $match "\[*\]" regex_port_name
                        dict set mio_pin_spec $regex_port_name direction $direction
                        dict set mio_pin_spec $regex_port_name clock     $clock
                        if {$delay eq "flop_bound"} {
                            set adj_delay [expr { ($direction eq "in") ? 40.0 : [expr 50+20] }]
                        } else {
                            #set adj_delay $delay
                            #set adj_delay [expr { ($direction eq "in") ? $delay : [expr 50+20] }] ;# output clk2q+buffer
                            set adj_delay [expr { ($direction eq "in") ? $delay : $delay }]
                        }
                        dict set mio_pin_spec $regex_port_name delay $adj_delay
                    } else {
			dict set mio_pin_spec $port_name direction $direction
                        dict set mio_pin_spec $port_name clock     $clock
                        if {$delay eq "flop_bound"} {
                            set adj_delay [expr { ($direction eq "in") ? 40.0 : [expr 50+20] }]
                        } else {
                            #set adj_delay $delay
                            #set adj_delay [expr { ($direction eq "in") ? $delay : [expr 50+20] }] ;# output clk2q+buffer
                            set adj_delay [expr { ($direction eq "in") ? $delay : $delay }]
                        }
                        dict set mio_pin_spec $port_name delay $adj_delay
                    }
                }
            }
        }

        # write to file
	set mio_pin_file ${block_ref}_UFI_spec.csv
	if { [catch {set out_file [open $mio_pin_file "w"]}] } {
	    	puts "-E- Unable to open output file $mio_pin_file"
	    	return 0
	}
	puts $out_file "Partition,Port-Regex,Dir,Delay(ps),RefClock,RefClkEdge,LibSetupTime"
        set setup 30   ;# 30ps @0.55V
        set clk2q 35   ;# 40ps @0.55V

        dict for {port info} $mio_pin_spec {
            dict with info {
                if {$direction eq "in"} {  ;# Does direction matter for spec??
                    puts $out_file "$block_ref,$port,$direction,$delay,$clock,r,$setup"
                } else {
                    puts $out_file "$block_ref,$port,$direction,$delay,$clock,r"
                }
            }
        }
        close $out_file
        return 1
}


proc analyze_connectivity { block1_name block2_name {filter ""} } {

    # B1
    set block1_top [lindex [split $block1_name "/"] end]
    set block1 [get_cells $block1_name]
    set block1_pins [get_pins -of $block1 -filter "port_type!=power && port_type!=ground && full_name!~*FEEDTHRU*"]
    set block1_ports ""
    set block1_port_cnt 0

    # B2
    set block2_top [lindex [split $block2_name "/"] end]
    set block2 [get_cells $block2_name]
    set block2_pins [get_pins -of $block2 -filter "port_type!=power && port_type!=ground && full_name!~*FEEDTHRU*"]
    set block2_ports ""
    set block2_port_cnt 0

    set out_file_name ${block1_top}_conn.txt
    if { [catch {set out_file [open $out_file_name "w"]}] } {
        puts "-E- Unable to open output file $out_file_name"
	return 0
    }

    # block1 ports
    set pin_data [dict create]
    set fabric_port_names [get_object_name $block1_pins]

    foreach port_name $fabric_port_names {
        if { [lindex [split $port_name "/"] end-1] eq $block1_top } {  ;# only top level pins
            if { [regexp {\S+\[(\d+)\]$} $port_name match sub] } {
                regsub "\\\[${sub}\]$" $match "\[*\]" regex_port_name
                dict set pin_data $regex_port_name $port_name     ;# port[*] => port[0]
            } else {
                dict set pin_data $port_name $port_name
            }
        }
    }

    # check if a block2 port is connected
    dict size $pin_data
    dict for {port info} $pin_data {
        set port_name [dict get $pin_data $port]
        #puts "$port_name"

        set nets [get_nets -quiet -segments -of $port_name]
        #set nets [get_nets -quiet -of $port_name -boundary_type upper]
        if { [sizeof_collection $nets] == 0 } {
            puts "-W- No net found on $port_name"
            continue
        }
        set pins1 [get_pins -of $nets -filter "cell.full_name=~ *${block1_name}* && port_type!=ground && port_type!=power"]
        set pins2 [get_pins -of $nets -filter "cell.full_name=~ *${block2_name}  && port_type!=ground && port_type!=power"] 
        if { ([sizeof_collection $pins1] > 0) && ([sizeof_collection $pins2] > 0) } {
            lappend block1_ports $port
            lappend block2_ports [get_object_name $pins2]
            puts $out_file "$port_name <=> [get_object_name $pins2]"
        }
    }
    close $out_file

    # count block ports 
    foreach port $block1_ports {
        if { $filter eq "" } {
            set cnt [sizeof_collection [get_pins $port]]
             #puts "$port: $cnt"
        } else {
            set port_filter "full_name=~*${filter}*" 
            set cnt [sizeof_collection [get_pins $port -filter $port_filter]]
        }
        set block1_port_cnt [expr $block1_port_cnt + $cnt]
    }
    puts "$block1_name <=> $block2_name: $block1_port_cnt ports"
}



proc repeater_plan { cell_name {pb1_name ""} {rpt1_offset 0} {pb2_name ""} {rpt2_offset 0} } {
    set rpt_width 16.2
    if { [sizeof_collection [get_cells -quiet $cell_name]] > 0 } {
        set bbox [get_attribute [get_cells $cell_name] bbox]
        scan $bbox "{%f %f} {%f %f}" llx lly urx ury
        
        if { $rpt1_offset ne 0 && $pb1_name ne "" } {
            set rpt1_offset [expr int($rpt1_offset/5.4)*5.4]
            set rpt_llx [expr $llx + $rpt1_offset - $rpt_width]
            set rpt_urx [expr $llx + $rpt1_offset + $rpt_width]
            create_placement_blockage -name $pb1_name -boundary "{$rpt_llx 8979.84} {$rpt_urx 9740.16}"
        }
        if { $rpt2_offset ne 0 && $pb2_name ne "" } {
            set rpt2_offset [expr int($rpt2_offset/5.4)*5.4]
            set rpt_llx [expr $urx - $rpt2_offset - $rpt_width]
            set rpt_urx [expr $urx - $rpt2_offset + $rpt_width]
            create_placement_blockage -name $pb2_name -boundary "{$rpt_llx 8979.84} {$rpt_urx 9740.16}"
        }
        return 1
    } else {
        puts "-E- Not found cell $cell_name"
        return 0
    }
}

set mio_buffer_plan 0
if {$mio_buffer_plan} {
remove_placement_blockages pb_hzt_*
repeater_plan subfcnorthcap/northcap1/uio_0/cxltop_uio_0/parmiocxlrx    pb_hzt_1  425
repeater_plan subfcnorthcap/northcap1/uio_0/cxltop_uio_0/parmiocxltx    pb_hzt_2  280
repeater_plan subfcnorthcap/northcap1/uio_0/parmiopcie6tridelldp_uio_0  pb_hzt_3  70
repeater_plan subfcnorthcap/northcap1/uio_0/parmiopcie6trcore_uio_0     pb_hzt_4  50  pb_hzt_5  210
repeater_plan subfcnorthcap/northcap1/uio_0/parmiocpc_uio_0             pb_hzt_6  400
repeater_plan subfcnorthcap/northcap1/uio_0/parmiocpc_uio_0             ""        0   pb_hzt_7  -80
repeater_plan subfcnorthcap/northcap1/uio_0/parmioiommu_pwt_uio_0       pb_hzt_8  350
repeater_plan subfcnorthcap/northcap2/parpsf2                           pb_hzt_9  450
repeater_plan subfcnorthcap/northcap2/uio_1/parmiopcie6tridelldp_uio_1  pb_hzt_10 70
repeater_plan subfcnorthcap/northcap2/uio_1/parmiopcie6trcore_uio_1     pb_hzt_11 50  pb_hzt_12 210
repeater_plan subfcnorthcap/northcap2/uio_1/parmiocpc_uio_1             pb_hzt_13 400
repeater_plan subfcnorthcap/northcap2/uio_1/parmiocpc_uio_1             ""        0   pb_hzt_14 -80
repeater_plan subfcnorthcap/northcap2/uio_1/parmioiommu_pwt_uio_1       pb_hzt_15 350
repeater_plan subfcnorthcap/northcap4/uio_2/parmioiommu_pwt_uio_2       ""        0   pb_hzt_16 350
repeater_plan subfcnorthcap/northcap4/uio_2/parmioiommu_pwt_uio_2       ""        0   pb_hzt_17 -150
repeater_plan subfcnorthcap/northcap4/uio_2/parmiocpc_uio_2             ""        0   pb_hzt_18 400
repeater_plan subfcnorthcap/northcap4/uio_2/parmiopcie6trcore_uio_2     pb_hzt_19 210 pb_hzt_20 50
repeater_plan subfcnorthcap/northcap4/uio_2/parmiopcie6tridelldp_uio_2  ""        0   pb_hzt_21 70
repeater_plan subfcnorthcap/northcap4/uio_2/cxltop_uio_2/parmiocxltx    ""        0   pb_hzt_22 280
repeater_plan subfcnorthcap/northcap4/uio_2/cxltop_uio_2/parmiocxlrx    ""        0   pb_hzt_23 425
change_selection [get_placement_blockages pb_hzt_*]


foreach_in_collection pb [get_placement_blockages pb_hzt_*] {
    scan [get_attribute $pb bbox] "{%f %f} {%f %f}" llx lly urx ury
    puts "-I- Placement blockage [get_attribute $pb name] center x-coordinate: [expr 0.5*($llx+$urx)]"
}
}

################

#find_cells_with_ufi_interface "subfcnorthcap/northcap0 subfcnorthcap/northcap1 subfcnorthcap/northcap2 subfcnorthcap/northcap4 subfcnorthcap/northcap3"
set generate_spec 1 
if {$generate_spec} {
generate_ufi_spec subfcnorthcap/northcap0/parscfubr_d2d_c1r0
#generate_ufi_spec subfcnorthcap/northcap0/d2d_0
#generate_ufi_spec subfcnorthcap/northcap0/parsocnorthcap0
#generate_ufi_spec subfcnorthcap/northcap3/parsocnorthcap3
#generate_ufi_spec subfcnorthcap/northcap2/uio_1/parmioDxdieufi_uio_1/d2d_ufi_tq_wrapper_ubr17p1_d2d0p0_uio_1
#generate_ufi_spec subfcnorthcap/northcap1/uio_0/parmioAxdieufi_uio_0
#generate_ufi_spec subfcnorthcap/northcap2/uio_1/parmioDxdieufi_uio_1
#generate_ufi_spec subfcnorthcap/northcap4/uio_2/parmioCxdieufi_uio_2
}

# generate MIO tming spec
set generate_mio_spec 0 
if {$generate_mio_spec} {
generate_mio_spec subfcnorthcap/northcap1/uio_0/fblptop_uio_0/parmiofblpl_txfcr
generate_mio_spec subfcnorthcap/northcap1/uio_0/cxltop_uio_0/parmiocxlrx
generate_mio_spec subfcnorthcap/northcap1/uio_0/cxltop_uio_0/parmiocxltx
generate_mio_spec subfcnorthcap/northcap1/uio_0/parmioasfhiop_uio_0
generate_mio_spec subfcnorthcap/northcap1/uio_0/parmioufiflop_uio_0
generate_mio_spec subfcnorthcap/northcap1/uio_0/parmioasfiommu_uio_0
generate_mio_spec subfcnorthcap/northcap1/uio_0/parmioula_uio_0
generate_mio_spec subfcnorthcap/northcap1/uio_0/parmioasfcxl_uio_0
generate_mio_spec subfcnorthcap/northcap1/uio_0/parmiostaticmux_uio_0
generate_mio_spec subfcnorthcap/northcap1/uio_0/parmiocpc_uio_0
generate_mio_spec subfcnorthcap/northcap1/uio_0/parmioiommu_pwt_uio_0
generate_mio_spec subfcnorthcap/northcap1/uio_0/parmioiommu_tlb_uio_0
generate_mio_spec subfcnorthcap/northcap1/uio_0/parmiootc_uio_0
generate_mio_spec subfcnorthcap/northcap1/uio_0/parmioitc_uio_0
generate_mio_spec subfcnorthcap/northcap1/uio_0/parmiopcie6trcore_uio_0
generate_mio_spec subfcnorthcap/northcap1/uio_0/parmiopcie6ttcore_uio_0
generate_mio_spec subfcnorthcap/northcap1/uio_0/parmiopcie6ttidecee_uio_0 
generate_mio_spec subfcnorthcap/northcap1/uio_0/parmiopcie6tridelldp_uio_0
#generate_spec subfcnorthcap/northcap2/parpsf2
}

set analyze_mio_connectivity 1
if {$analyze_mio_connectivity} {

# parmioasfcxl
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmioasfcxl_uio_0 subfcnorthcap/northcap1/uio_0/parmioufiflop_uio_0
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmioasfcxl_uio_0 subfcnorthcap/northcap1/uio_0/parmiootc_uio_0
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmioasfcxl_uio_0 subfccenter/center1/parscfubruiodata_c4r1

# parmiootc
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmiootc_uio_0 subfcnorthcap/northcap1/uio_0/parmioasfcxl_uio_0  ;# only feedthrough
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmiootc_uio_0 subfcnorthcap/northcap1/uio_0/parmiocpc_uio_0
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmiootc_uio_0 subfcnorthcap/northcap1/uio_0/parmioiommu_tlb_uio_0
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmiootc_uio_0 subfcnorthcap/northcap1/uio_0/parmioiommu_pwt_uio_0
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmiootc_uio_0 subfcnorthcap/northcap1/uio_0/parmiopcie6ttcore_uio_0
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmiootc_uio_0 subfcnorthcap/northcap1/uio_0/parmiopcie6trcore_uio_0

# parmioitc
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmioitc_uio_0 subfcnorthcap/northcap1/uio_0/parmioiommu_tlb_uio_0
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmioitc_uio_0 subfcnorthcap/northcap1/uio_0/parmioiommu_pwt_uio_0
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmioitc_uio_0 subfcnorthcap/northcap1/uio_0/parmiocpc_uio_0
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmioitc_uio_0 subfcnorthcap/northcap1/uio_0/parmiopcie6trcore_uio_0

# parmioufiflop
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmioufiflop_uio_0 subfcnorthcap/northcap1/uio_0/parmiostaticmux_uio_0
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmioufiflop_uio_0 subfcnorthcap/northcap1/uio_0/parmioasfcxl_uio_0

# parmioasfiommu
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmioasfiommu_uio_0 subfcnorthcap/northcap1/uio_0/parmioiommu_pwt_uio_0 
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmioasfiommu_uio_0 subfccenter/center1/parscfubruiodata_c4r1

# parmioiommu_tlb
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmioiommu_tlb_uio_0 subfcnorthcap/northcap1/uio_0/parmioitc_uio_0
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmioiommu_tlb_uio_0 subfcnorthcap/northcap1/uio_0/parmioasfiommu_uio_0
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmioiommu_tlb_uio_0 subfcnorthcap/northcap1/uio_0/parmiootc_uio_0
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmioiommu_tlb_uio_0 subfcnorthcap/northcap1/uio_0/parmioiommu_pwt_uio_0

# parmioiommu_pwt
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmioiommu_pwt_uio_0 subfcnorthcap/northcap1/uio_0/parmioasfiommu_uio_0
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmioiommu_pwt_uio_0 subfcnorthcap/northcap1/uio_0/parmioiommu_tlb_uio_0
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmioiommu_pwt_uio_0 subfcnorthcap/northcap1/uio_0/parmioitc_uio_0 
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmioiommu_pwt_uio_0 subfcnorthcap/northcap1/uio_0/parmiootc_uio_0

# parmiocpc
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmiocpc_uio_0 subfcnorthcap/northcap1/uio_0/parmiootc_uio_0
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmiocpc_uio_0 subfcnorthcap/northcap1/uio_0/parmioitc_uio_0
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmiocpc_uio_0 subfcnorthcap/northcap1/uio_0/parmioasfhiop_uio_0 

# parmioasfhiop
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmioasfhiop_uio_0 subfccenter/center1/parscfubruiodata_c4r1
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmioasfhiop_uio_0 subfcnorthcap/northcap1/uio_0/parmiocpc_uio_0

# parmiocxlrx
#analyze_connectivity subfcnorthcap/northcap1/uio_0/cxltop_uio_0/parmiocxlrx subfcnorthcap/northcap1/uio_0/fblptop_uio_0/parmiofblpl_txfcr
#analyze_connectivity subfcnorthcap/northcap1/uio_0/cxltop_uio_0/parmiocxlrx subfcnorthcap/northcap1/uio_0/parmiostaticmux_uio_0
#analyze_connectivity subfcnorthcap/northcap1/uio_0/cxltop_uio_0/parmiocxlrx subfcnorthcap/northcap1/uio_0/parmioula_uio_0

# parmiocxltx
#analyze_connectivity subfcnorthcap/northcap1/uio_0/cxltop_uio_0/parmiocxltx subfcnorthcap/northcap1/uio_0/fblptop_uio_0
#analyze_connectivity subfcnorthcap/northcap1/uio_0/cxltop_uio_0/parmiocxltx subfcnorthcap/northcap1/uio_0/fblptop_uio_0/parmiofblpl_txfcr
#analyze_connectivity subfcnorthcap/northcap1/uio_0/cxltop_uio_0/parmiocxltx subfcnorthcap/northcap1/uio_0/parmioula_uio_0
#analyze_connectivity subfcnorthcap/northcap1/uio_0/cxltop_uio_0/parmiocxltx subfcnorthcap/northcap1/uio_0/parmiostaticmux_uio_0

# parmiofblpl_txfcr
#analyze_connectivity subfcnorthcap/northcap1/uio_0/fblptop_uio_0/parmiofblpl_txfcr subfcnorthcap/northcap1/uio_0/cxltop_uio_0/parmiocxlrx
#analyze_connectivity subfcnorthcap/northcap1/uio_0/fblptop_uio_0/parmiofblpl_txfcr subfcnorthcap/northcap1/uio_0/cxltop_uio_0/parmiocxltx
#analyze_connectivity subfcnorthcap/northcap1/uio_0/fblptop_uio_0/parmiofblpl_txfcr subfcnorthcap/northcap1/uio_0/parmioula_uio_0

# parmioula 
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmioula_uio_0 subfcnorthcap/northcap1/uio_0/cxltop_uio_0/parmiocxlrx
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmioula_uio_0 subfcnorthcap/northcap1/uio_0/cxltop_uio_0/parmiocxltx
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmioula_uio_0 subfcnorthcap/northcap1/uio_0/fblptop_uio_0/parmiofblpl_txfcr
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmioula_uio_0 subfcnorthcap/northcap1/uio_0/parmiostaticmux_uio_0

# parmiostaticmux
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmiostaticmux_uio_0 subfcnorthcap/northcap1/uio_0/cxltop_uio_0/parmiocxlrx
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmiostaticmux_uio_0 subfcnorthcap/northcap1/uio_0/cxltop_uio_0/parmiocxltx
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmiostaticmux_uio_0 subfcnorthcap/northcap1/uio_0/parmioula_uio_0
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmiostaticmux_uio_0 subfcnorthcap/northcap1/uio_0/parmioufiflop_uio_0

#### PCIE
# parmiopcie6tridelldp
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmiopcie6tridelldp_uio_0 subfcnorthcap/northcap1/uio_0/parmiopcie6ttcore_uio_0
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmiopcie6tridelldp_uio_0 subfcnorthcap/northcap1/uio_0/parmiopcie6ttidecee_uio_0
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmiopcie6tridelldp_uio_0 subfcnorthcap/northcap1/uio_0/fblptop_uio_0/parmiofblpl_txfcr

# parmiopcie6ttidecee
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmiopcie6ttidecee_uio_0 subfcnorthcap/northcap1/uio_0/parmiopcie6tridelldp_uio_0
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmiopcie6ttidecee_uio_0 subfcnorthcap/northcap1/uio_0/parmiopcie6trcore_uio_0

# parmiopcie6trcore
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmiopcie6trcore_uio_0 subfcnorthcap/northcap1/uio_0/parmioitc_uio_0
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmiopcie6trcore_uio_0 subfcnorthcap/northcap1/uio_0/parmiopcie6ttcore_uio_0
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmiopcie6trcore_uio_0 subfcnorthcap/northcap1/uio_0/parmiopcie6ttidecee_uio_0

# parmiopcie6ttcore
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmiopcie6ttcore_uio_0 subfcnorthcap/northcap1/uio_0/parmiootc_uio_0
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmiopcie6ttcore_uio_0 subfcnorthcap/northcap1/uio_0/parmiopcie6trcore_uio_0
#analyze_connectivity subfcnorthcap/northcap1/uio_0/parmiopcie6ttcore_uio_0 subfcnorthcap/northcap1/uio_0/parmiopcie6tridelldp_uio_0

}


