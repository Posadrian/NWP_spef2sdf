
###
# Purpose: Maintain velocity of feedthrough paths
###

proc compute_feedthru_spec { port1 port2 } {

    # velocity ps/mm of port patterns
    # physonlymio1_1	NC1
    # physonlymio1_3	NC1
    # northcap2_physonly_1	NC2
    # northcap2_physonly_2	NC2
    # northcap2_physonlyfill_3	NC2
    # parsocnorthcap4fill	NC4
    # physonlymio4_3	NC4

    array set pattern_velocity {
        "subfcnorthcap/northcap1/physonlymio1_1/arbmux_top_arbmux_cxlio_lpif_"      800  ;# fblprx <=> pcie6tridelldp
        "subfcnorthcap/northcap1/physonlymio1_1/cxlcm_host_tx_top_cxlcm_lpif_"      250  ;# fblpl_txfcr <=> cxltx
        "subfcnorthcap/northcap1/physonlymio1_1/cxlcm_host_rx_top_cxlcm_lpif_pl_"   800  ;# fblpl_txfcr <=> cxlrx
        "subfcnorthcap/northcap1/physonlymio1_1/fblptop_uio_0_fblp_uxi_lpif_shared_signals_ula_uio_uio_0_ULA_LPIF__Shared_Agent_" 350     ;# fblpl_txfcr <=> ula
        "subfcnorthcap/northcap1/physonlymio1_1/fblptop_uio_0_fblp_uxi_per_port_lpif_signals_ula_uio_uio_0_ULA_LPIF__Perport_Agent_" 350  ;# fblpl_txfcr <=> ula
        "subfcnorthcap/northcap1/physonlymio1_1/TFB_cxlcm_host_tx_1g_dvp_CTF_ctf_prev_TFB_fblp_pclk_15_8_dvp_CTF_ctf_" 250
        "subfcnorthcap/northcap1/physonlymio1_1/fsa_cxps_tx_top_uio_0_pcie_txn_iosfsb_iosf_sb_cxps_tx_top_pcie_txn_iosfsb_" 500
        "subfcnorthcap/northcap1/physonlymio1_1/cxps_tx_top_side_pok_fsa_cxps_tx_top_uio_0_pcie_txn_iosfsb_side_pok_" 500
        "subfcnorthcap/northcap1/physonlymio1_1/parmiofblpl_txfcr_mio_pcie_ret_rpt_nstf_ring_pkt_parmiopcie6tridelldp_mio_pcie_ret_rpt_pstf_ring_pkt_" 800
        "subfcnorthcap/northcap1/physonlymio1_1/parmiopcie6tridelldp_mio_pcie_out_rpt_nstf_ring_pkt_parmiofblpl_txfcr_mio_pcie_in_rpt_pstf_ring_pkt_" 800
        "subfcnorthcap/northcap1/physonlymio1_3/fsa_iommu_pwtrk_uio_0_IOSF_SB_Agent_iosf_sb_iommu_pwtrk_IOSF_SB_Agent_" 500  ;# iosf
        "subfcnorthcap/northcap1/physonlymio1_3/iommu_iotlb_SFI_" 350  ;# otc <=> iommu_tlb
        "subfcnorthcap/northcap1/physonlymio1_3/ufi_asf_hiop_agent_ufi_"  325  ;# asfhiop <=> cpc
        "subfcnorthcap/northcap1/physonlymio1_3/ufi_asf_iommu_agent_ufi_"  200 ;# asfiommu <=> iommu_pwt
        "subfcnorthcap/northcap4/parsocnorthcap4fill/cxlcm_host_rx_top_cxlcm_lpif_" 800  ;# fblpl_txfcr <=> cxlrx
        "subfcnorthcap/northcap4/parsocnorthcap4fill/cxlcm_host_tx_top_cxlcm_lpif_" 250  ;# fblpl_txfcr <=> cxltx
        "subfcnorthcap/northcap4/parsocnorthcap4fill/TFB_cxlcm_host_tx_1g_dvp_CTF_ctf_prev_TFB_fblp_pclk_15_8_dvp_CTF_ctf_next_trig_fabric_" 250  ;# fblpl_txfcr <=> cxltx
        "subfcnorthcap/northcap4/physonlymio4_3/ufi_asf_hiop_agent_ufi_" 325   ;# asfhiop <=> cpc
        "subfcnorthcap/northcap4/physonlymio4_3/ufi_asf_iommu_agent_ufi_" 200  ;# asfiommu <=> iommu_pwt
        "subfcnorthcap/northcap4/physonlymio4_3/parmioasfhiop_mio_pcie_out_rpt_nstf_ring_pkt_parmiocpc_mio_pcie_in_rpt_pstf_ring_pkt" 325 
        "subfcnorthcap/northcap4/physonlymio4_3/parmiocpc_mio_pcie_ret_rpt_nstf_ring_pkt_parmioasfhiop_mio_pcie_ret_from_north_rpt_pstf_ring_pkt" 800
    }

    #"subfcnorthcap/northcap1/physonlymio1_1/parmioAxdieufi_uio_0_bridge_side_"  100    ;# doesn't exist
    #"subfcnorthcap/northcap1/physonlymio1_3/stf_parmioasfhiop_out_rpt_nstf_ring_pkt_stf_parmiocpc_in_rpt_pstf_ring_pkt" 100  ;# doesn't exist
    #"subfcnorthcap/northcap1/physonlymio1_3/stf_parmiocpc_ret_rpt_nstf_ring_pkt_stf_parmioasfhiop_ret_from_north_rpt_pstf_ring_pkt" 100   ;# doesn't exist
    #"subfcnorthcap/northcap2/northcap2_physonly_1/dtf_arb_uio_d_A0_arbiter2dst_arbiter_arb_0_vpsfnorthcap_arbiter2encoder_side_A_" 100  ;# doesn't exist

    set ft_delay -1
    foreach ptrn [array names pattern_velocity] {
        regexp {(\S+)\/(\S+)\/(\S+)\/(\S+)} $ptrn match subfc tile partn pin
        if { [regexp "$pin" $port1] } {
            set velocity $pattern_velocity($ptrn)

            scan [join [get_attribute [get_ports $port1] bbox]] "%f %f %f %f" llx_p1 lly_p1 urx_p1 ury_p1
            scan [join [get_attribute [get_ports $port2] bbox]] "%f %f %f %f" llx_p2 lly_p2 urx_p2 ury_p2
            set distance [expr abs($llx_p1 - $llx_p2) + abs($lly_p1 - $lly_p2)]
            set ft_delay [expr $distance / 1000.0 * $velocity]
            break
        }
    }
    #puts "$port1 --- $port2 : $ft_delay"
    return $ft_delay
}


###
# Purpose: Find feedthrough ports and compute delay values based on their Manhattan distance
#          Write out spec.csv and shell.v files so IOC can be generated for phys-only blocks
###

proc analyze_feedthru_net_based { block_name velocity_file_name {debug 0} } {

    current_design dmrimh1  ;# setting to top level

    if { [sizeof_collection [get_cells -quiet $block_name]] > 0 } {
        set module [get_attribute [get_cells -quiet $block_name] ref_name]
    } else {
        puts "-E- Cell $block_name not found, exiting..."
        return 0
    }

    set default_velocity 450
    set top_design [current_design]
    current_design $module

    set ft_ports [get_ports -filter "full_name=~*FEEDTHRU*"]
    set ft_ports_count [sizeof_collection $ft_ports]
    if { $ft_ports_count == 0 } {
        puts "-I- Block $block_name has $ft_ports_count feedthru ports based on naming, skipping..."
        #current_design $top_design
        #return 1
    } else {
         puts "-I- Block $block_name has $ft_ports_count feedthru ports based on naming"
    }

    array unset feedthru_ports
    foreach_in_collection port $ft_ports {
        set port_name [get_object_name $port]
        set ports_on_net [get_ports -of_objects [get_nets -of_objects $port]]

        if { [sizeof_collection $ports_on_net] > 1 } {

            # check if this port has already been part of another feedthrough net, if so skip it
            set exist 0
            foreach p [array names feedthru_ports] {
                if { [lsearch -sorted -exact $feedthru_ports($p) $port_name] >= 0 } {
                    set exist 1
                    break
                }
            }
            if {!$exist} {
                set other_ports [remove_from_collection $ports_on_net $port]
                set feedthru_ports($port_name) [lsort -dict [get_object_name $other_ports]]
            }
        }
    }
    if {$debug} {
        parray feedthru_ports
    }
   
    # read the spec file for velocities
    if { [catch {set velocity_file [open $velocity_file_name "r"]}] } {
    	puts "-E- Unable to open output file $velocity_file_name"
        current_design $top_design
        return 0
    }
    array unset pattern_velocity
    while {[gets $velocity_file line] >= 0} {
        if { [regexp "^$" $line] } { continue }  ;# empty line
        if { [regexp "^#" $line] } { continue }  ;# comment
        regexp {(\S+)\s+(\S+)} $line match pattern velocity
        if {$debug} {
            puts "-I- Pattern: $pattern Velocity: $velocity"
        }
        set pattern_velocity($pattern) $velocity
    }
    if {$debug} {
        parray pattern_velocity
    }
    close $velocity_file

    # compute feedthrough net delay spec and write to spec file
    set spec_file ${module}_spec.csv
    if { [catch {set spec_file [open $spec_file "w"]}] } {
    	puts "-E- Unable to open output file $spec_file"
        current_design $top_design
        return 0
    }
    puts $spec_file "Module,Port,PortType,Dir,Slack,Delay(ps),RefClock,RefClkEdge,RefClockPin,FeedthruPort,Status,Update,Comment"
    foreach port1 [lsort -dict [array names feedthru_ports]] {
        foreach port2 $feedthru_ports($port1) {
            #set delay [compute_feedthru_spec $port1 $port2]
            set ft_delay -1
            foreach ptrn [array names pattern_velocity] {
                regexp {(\S+)\/(\S+)\/(\S+)\/(\S+)} $ptrn match subfc tile partn pin
                if { [regexp "$pin" $port1] } {
                    set velocity $pattern_velocity($ptrn)
                    scan [join [get_attribute [get_ports $port1] bbox]] "%f %f %f %f" llx_p1 lly_p1 urx_p1 ury_p1
                    scan [join [get_attribute [get_ports $port2] bbox]] "%f %f %f %f" llx_p2 lly_p2 urx_p2 ury_p2
                    set distance [expr abs($llx_p1 - $llx_p2) + abs($lly_p1 - $lly_p2)]
                    set ft_delay [expr $distance / 1000.0 * $velocity]
                    break
                }
            }

            if {$ft_delay > 0} {
                set delay $ft_delay
            } else {
                #set delay 100
                #puts "-W- Default spec of 100ps for $port1 $port2"
                # compute delay based on distance
                scan [join [get_attribute [get_ports $port1] bbox]] "%f %f %f %f" llx_p1 lly_p1 urx_p1 ury_p1
                scan [join [get_attribute [get_ports $port2] bbox]] "%f %f %f %f" llx_p2 lly_p2 urx_p2 ury_p2
                set distance [expr abs($llx_p1 - $llx_p2) + abs($lly_p1 - $lly_p2)]
                set ft_delay [expr $distance / 1000.0 * $default_velocity]
                set delay $ft_delay
            }
            set dir [get_attribute [get_ports $port1] direction]
            set dir2 [get_attribute [get_ports $port2] direction]
            puts $spec_file "$module,$port1,data,$dir,0,$delay,ck_feedthru,r,ck_feedthru,$port2,DEF,UNACK,"
            puts $spec_file "$module,$port2,data,$dir2,0,$delay,ck_feedthru,r,ck_feedthru,$port1,DEF,UNACK,"
        }
    }
    close $spec_file

    # write out shell netlist
    write_verilog -hierarchy top -shell_only ${module}.shell.v

    current_design $top_design  ;# dmrimh1.nlib:dmrimh1.design
    return 1
}

#
# test by executing
#
set test 1 
if {$test} {
    set debug 0 
    #set velocity_file_name /nfs/site/disks/xpg_dmrhub_0577/hkutuk/dmr_work/utils/physonly_spec.txt
    #set velocity_file_name /nfs/site/disks/xpg_dmrhub_0161/jhuang94/physonly_speccsv/physonly_spec.txt 
    set velocity_file_name /nfs/site/disks/xpg_dmrhub_0156/git/spec2sdf_public/SCRIPTS/physonly_spec.txt 

    set all_physonly_cells [get_cells -hier -filter "phys_only==true"]
    set physonly_blocks [get_object_name $all_physonly_cells]
    set block_cnt 0
    foreach block_name $physonly_blocks {
        puts "-I- $block_cnt. Analyzing $block_name"
        analyze_feedthru_net_based $block_name $velocity_file_name $debug
        incr block_cnt
        #if {$block_cnt == 8} { break }
    }
    puts "there are total physonly blocks cell count = [sizeof_collection $all_physonly_cells]"
    puts "there are total physonly blocks template count = [llength [lsort -uniq [get_attr [get_cells -hier -filter phys_only==true] ref_name ]]]"
}


