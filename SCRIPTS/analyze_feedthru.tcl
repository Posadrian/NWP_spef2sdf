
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
            puts $spec_file "$module,$port1,data,$dir,0,$delay,ck_feedthru,r,ck_feedthru,$port2,DEF,UNACK,"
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
    set velocity_file_name /nfs/site/disks/xpg_dmrhub_0577/hkutuk/dmr_work/utils/physonly_spec.txt
    set block_name "subfcnorthcap/northcap1/physonlymio1_1"
    set block_name "subfcnorthcap/northcap4/parsocnorthcap4fill"
    set block_name "subfcnorthcap/northcap4/physonlymio4_3"
    set block_name "subfcnorthcap/northcap1/physonlymio1_3"
    set block_name "subfcnorthcap/northcap2/northcap2_physonly_2"
    set block_name "subfcnorthcap/northcap2/northcap2_physonly_1"

    set physonly_blocks {subfcnorthcap/northcap1/physonlymio1_1 \
        subfcnorthcap/northcap1/physonlymio1_3
        subfcnorthcap/northcap4/parsocnorthcap4fill \
        subfcnorthcap/northcap4/physonlymio4_3 \
        subfcnorthcap/northcap2/northcap2_physonly_2 \
        subfcnorthcap/northcap2/northcap2_physonly_1 \
        subfcnorthcap/northcap0/northcap0_physonly \
        subfcnorthcap/northcap3/northcap3_physonly \
        subfcnorthcap/northcap2/northcap2_physonlyfill_3 \
        subfcmemleft/memtopleft/hsf1xcms4xwrapper_row0/hsf2xcms4xwrappertype2_physonly \
        subfcmemleft/memtopleft/hsf2xcms4xwrappertype1_row1/hsf2xcms4xwrappertype2_physonly \
        subfcmemleft/membotleft/hsf2xcms4xwrappertype2_leftrow2/hsf2xcms4xwrappertype2_physonly \
        subfcmemleft/membotleft/hsf2xcms4xwrappertype2_leftrow3/hsf2xcms4xwrappertype2_physonly \
        subfcmemright/memtopright/hsf1xcms4xwrapper_row0/hsf2xcms4xwrappertype2_physonly \
        subfcmemright/memtopright/hsf2xcms4xwrappertype1_row1/hsf2xcms4xwrappertype2_physonly \
        subfcmemright/membotright/hsf2xcms4xwrappertype2_rightrow2/hsf2xcms4xwrappertype2_physonly \
        subfcmemright/membotright/hsf2xcms4xwrappertype2_rightrow3/hsf2xcms4xwrappertype2_physonly \
        subfcmemleft/memtopleft/parhsfcmsgotphysfill2 \
        subfcmemleft/memtopleft/parhsfcmsgotphysfill3 \
        subfcmemleft/memtopleft/parhsfcmsgotphysfill1 \
        subfcmemleft/membotleft/parhsfcmsgotphysfill3 \
        subfcmemleft/membotleft/parhsfcmsgotphysfill2 \
        subfcmemleft/membotleft/parhsfcmsgotphysfill4 \
        subfcmemright/memtopright/parhsfcmsgotphysfill2 \
        subfcmemright/memtopright/parhsfcmsgotphysfill3 \
        subfcmemright/memtopright/parhsfcmsgotphysfill1 \
        subfcmemright/membotright/parhsfcmsgotphysfill3 \
        subfcmemright/membotright/parhsfcmsgotphysfill2 \
        subfcmemright/membotright/parhsfcmsgotphysfill4 \
        subfcmemleft/memtopleft/vmesh_hrpt1 \
        subfcmemleft/membotleft/vmesh_hrpt3 \
        subfcmemleft/membotleft/vmesh_hrpt2 \
        subfcmemright/memtopright/vmesh_hrpt1 \
        subfcmemright/membotright/vmesh_hrpt2 \
        subfcmemright/membotright/vmesh_hrpt3 \
        subfcmemleft/membotleft/parmcbotgotxphysfill \
        subfcmemright/membotright/parmcclsgotxphysfill_botright \
        subfcmemleft/memtopleft/parmctopgotxphysfill \
        subfcmemright/memtopright/parmctopgotxphysfill \
        subfcmemleft/membotleft/parsochmcclk \
        subfcmemright/membotright/parsochmcclk \
        subfccenter/center0/physonlycenter0_2 \
        subfccenter/center1/physonlycenter1_1 \
        subfccenter/center1/physonlycenter1_2 \
        subfccenter/center1/physonlycenter1_3 \
        subfccenter/center1/physonlycenter1_5 \
        subfccenter/center2/physonlycenter2_1 \
        subfcnorthcap/northcap1/a_edge_keepout \
        subfcnorthcap/northcap4/c_edge_keepout \
        subfcnorthcap/northcap2/northcap2_physonlyfill_1 \
        subfcnorthcap/northcap2/northcap2_physonlyfill_2 \
        subfcmemleft/memtopleft/parddrphysfill0 \
        subfcmemleft/membotleft/parddrphysfill2 \
        subfcmemright/memtopright/parddrphysfill0 \
        subfcmemright/membotright/parddrphysfill6 \
        subfcmemleft/memtopleft/parddrphysfill1 \
        subfcmemright/memtopright/parddrphysfill1 \
        subfcmemleft/membotleft/parhsfcmsgotv2physfill4 \
        subfcmemright/membotright/parhsfcmsgotv2physfill4 \
        subfcmemleft/memtopleft/parmcclsgotphysfill1 \
        subfcmemleft/memtopleft/parmcclsgotphysfill2 \
        subfcmemleft/memtopleft/parmcclsgotphysfill3 \
        subfcmemleft/memtopleft/parmcclsgotphysfill4 \
        subfcmemleft/membotleft/parmcclsgotphysfill0 \
        subfcmemleft/membotleft/parmcclsgotphysfill1 \
        subfcmemleft/membotleft/parmcclsgotphysfill2 \
        subfcmemleft/membotleft/parmcclsgotphysfill3 \
        subfcmemright/memtopright/parmcclsgotphysfill1 \
        subfcmemright/memtopright/parmcclsgotphysfill2 \
        subfcmemright/memtopright/parmcclsgotphysfill3 \
        subfcmemright/memtopright/parmcclsgotphysfill4 \
        subfcmemright/membotright/parmcclsgotphysfill0 \
        subfcmemright/membotright/parmcclsgotphysfill1 \
        subfcmemright/membotright/parmcclsgotphysfill2 \
        subfcmemright/membotright/parmcclsgotphysfill3 \
        subfcnorthcap/northcap0/physonly_d2d1 \
        subfcnorthcap/northcap0/physonly_nc0bot \
        subfcnorthcap/northcap0/physonly_nc0top \
        subfcnorthcap/northcap3/physonly_nc3bot \
        subfcnorthcap/northcap3/physonly_nc3d2d1 \
        subfcnorthcap/northcap3/physonly_nc3top \
        subfcnorthcap/northcap3/physonly_ne_corner \
        subfcnorthcap/northcap0/physonly_nw_corner \
        subfcnorthcap/northcap1/physonly4 \
        subfccenter/center0/physonlycenter0_1 \
        subfccenter/center1/physonlycenter1_4 \
        subfccenter/center1/physonlycenter1_6 \
        subfccenter/center2/physonlycenter2_2 \
        subfcnorthcap/northcap1/physonlymio1_2 \
        subfcnorthcap/northcap4/physonlymio4_2 \
        subfcsouthcap/southcap1/physonlyparsc1_br \
        subfcsouthcap/southcap1/physonlyparsc1_gpios0 \
        subfcsouthcap/southcap0/physonlysc0_crsp2p \
        subfcsouthcap/southcap0/physonlysc0_d2d \
        subfcsouthcap/southcap0/physonlysc0_rclk \
        subfcsouthcap/southcap1/physonlysc1_crsp2p \
        subfcnorthcap/northcap0/physonlyucie_eoa \
        subfcnorthcap/northcap3/physonlyucie_eoa \
        subfcsouthcap/southcap0/physonlyucie2_eoa \
        subfcsouthcap/southcap0/physonlyucie4_eoa \
        subfcsouthcap/southcap1/physonlyucie3_eoa \
        subfcsouthcap/southcap1/physonlyucie5_eoa \
        subfcsouthcap/southcap0/southcap0_physonly_03 \
        subfcsouthcap/southcap1/southcap1_physonly_03 \
        subfcnorthcap/northcap2/northcap2_physonlyfill_4 \
        subfcsouthcap/southcap0/southcap0_physonly_04 \
        subfcsouthcap/southcap1/southcap1_physonly_02 \
        subfcsouthcap/southcap0/physonlysc0_bl2 \
        subfcsouthcap/southcap1/southcap1_physonly_04 \
        subfcsouthcap/southcap0/southcap0_physonly_02 }

    #redirect /tmp/phys { join [lsort -dict [get_object_name [get_cells -hier -filter "full_name=~*phys* && is_hierarchical"]]] \n }
    set physonly_blocks {subfccenter/center0/mparsoccenter0bot/physonlycenter0_5
subfccenter/center0/mparsoccenter0bot/physonlycenter0_6
subfccenter/center0/mparsoccenter0bot/physonlycenter0_7
subfccenter/center0/mparsoccenter0top/physonlycenter0_3
subfccenter/center0/mparsoccenter0top/physonlycenter0_4
subfccenter/center0/physonlycenter0_1
subfccenter/center0/physonlycenter0_2
subfccenter/center1/physonlycenter1_1
subfccenter/center1/physonlycenter1_2
subfccenter/center1/physonlycenter1_3
subfccenter/center1/physonlycenter1_4
subfccenter/center1/physonlycenter1_5
subfccenter/center1/physonlycenter1_6
subfccenter/center2/mparsoccenter2bot/physonlycenter2_5
subfccenter/center2/mparsoccenter2bot/physonlycenter2_6
subfccenter/center2/mparsoccenter2bot/physonlycenter2_7
subfccenter/center2/mparsoccenter2top/physonlycenter2_3
subfccenter/center2/mparsoccenter2top/physonlycenter2_4
subfccenter/center2/physonlycenter2_1
subfccenter/center2/physonlycenter2_2
subfcmemleft/membotleft/hsf2xcms4xwrappertype2_leftrow2/hsf2xcms4xwrappertype2_physonly
subfcmemleft/membotleft/hsf2xcms4xwrappertype2_leftrow3/hsf2xcms4xwrappertype2_physonly
subfcmemleft/membotleft/parddrphysfill2
subfcmemleft/membotleft/parhsfcmsgotphysfill2
subfcmemleft/membotleft/parhsfcmsgotphysfill3
subfcmemleft/membotleft/parhsfcmsgotphysfill4
subfcmemleft/membotleft/parhsfcmsgotv2physfill4
subfcmemleft/membotleft/parmcbotgotxphysfill
subfcmemleft/membotleft/parmcclsgotphysfill0
subfcmemleft/membotleft/parmcclsgotphysfill1
subfcmemleft/membotleft/parmcclsgotphysfill2
subfcmemleft/membotleft/parmcclsgotphysfill3
subfcmemleft/memtopleft/hsf1xcms4xwrapper_row0/hsf2xcms4xwrappertype2_physonly
subfcmemleft/memtopleft/hsf2xcms4xwrappertype1_row1/hsf2xcms4xwrappertype2_physonly
subfcmemleft/memtopleft/parddrphysfill0
subfcmemleft/memtopleft/parddrphysfill1
subfcmemleft/memtopleft/parhsfcmsgotphysfill1
subfcmemleft/memtopleft/parhsfcmsgotphysfill2
subfcmemleft/memtopleft/parhsfcmsgotphysfill3
subfcmemleft/memtopleft/parmcclsgotphysfill1
subfcmemleft/memtopleft/parmcclsgotphysfill2
subfcmemleft/memtopleft/parmcclsgotphysfill3
subfcmemleft/memtopleft/parmcclsgotphysfill4
subfcmemleft/memtopleft/parmctopgotxphysfill
subfcmemright/membotright/hsf2xcms4xwrappertype2_rightrow2/hsf2xcms4xwrappertype2_physonly
subfcmemright/membotright/hsf2xcms4xwrappertype2_rightrow3/hsf2xcms4xwrappertype2_physonly
subfcmemright/membotright/parddrphysfill6
subfcmemright/membotright/parhsfcmsgotphysfill2
subfcmemright/membotright/parhsfcmsgotphysfill3
subfcmemright/membotright/parhsfcmsgotphysfill4
subfcmemright/membotright/parhsfcmsgotv2physfill4
subfcmemright/membotright/parmcclsgotphysfill0
subfcmemright/membotright/parmcclsgotphysfill1
subfcmemright/membotright/parmcclsgotphysfill2
subfcmemright/membotright/parmcclsgotphysfill3
subfcmemright/membotright/parmcclsgotxphysfill_botright
subfcmemright/memtopright/hsf1xcms4xwrapper_row0/hsf2xcms4xwrappertype2_physonly
subfcmemright/memtopright/hsf2xcms4xwrappertype1_row1/hsf2xcms4xwrappertype2_physonly
subfcmemright/memtopright/parddrphysfill0
subfcmemright/memtopright/parddrphysfill1
subfcmemright/memtopright/parhsfcmsgotphysfill1
subfcmemright/memtopright/parhsfcmsgotphysfill2
subfcmemright/memtopright/parhsfcmsgotphysfill3
subfcmemright/memtopright/parmcclsgotphysfill1
subfcmemright/memtopright/parmcclsgotphysfill2
subfcmemright/memtopright/parmcclsgotphysfill3
subfcmemright/memtopright/parmcclsgotphysfill4
subfcmemright/memtopright/parmctopgotxphysfill
subfcnorthcap/northcap0/northcap0_physonly
subfcnorthcap/northcap0/physonly_d2d1
subfcnorthcap/northcap0/physonly_nc0bot
subfcnorthcap/northcap0/physonly_nc0top
subfcnorthcap/northcap0/physonly_nw_corner
subfcnorthcap/northcap0/physonlyucie_eoa
subfcnorthcap/northcap1/northcap1_physonly1
subfcnorthcap/northcap1/northcap1_physonly2
subfcnorthcap/northcap1/northcap1_physonlyfill1
subfcnorthcap/northcap1/northcap1_physonlyfill2
subfcnorthcap/northcap1/northcap1_physonlygot1
subfcnorthcap/northcap2/northcap2_physonly_1
subfcnorthcap/northcap2/northcap2_physonly_2
subfcnorthcap/northcap2/northcap2_physonlyfill_1
subfcnorthcap/northcap2/northcap2_physonlyfill_2
subfcnorthcap/northcap2/northcap2_physonlyfill_3
subfcnorthcap/northcap2/northcap2_physonlyfill_4
subfcnorthcap/northcap3/northcap3_physonly
subfcnorthcap/northcap3/physonly_nc3bot
subfcnorthcap/northcap3/physonly_nc3d2d1
subfcnorthcap/northcap3/physonly_nc3top
subfcnorthcap/northcap3/physonly_ne_corner
subfcnorthcap/northcap3/physonlyucie_eoa
subfcnorthcap/northcap4/northcap4_physonly1
subfcnorthcap/northcap4/northcap4_physonly2
subfcnorthcap/northcap4/northcap4_physonlyfill1
subfcnorthcap/northcap4/northcap4_physonlyfill2
subfcnorthcap/northcap4/northcap4_physonlygot1
subfcsouthcap/southcap0/physonlysc0_bl2
subfcsouthcap/southcap0/physonlysc0_crsp2p
subfcsouthcap/southcap0/physonlysc0_d2d
subfcsouthcap/southcap0/physonlysc0_rclk
subfcsouthcap/southcap0/physonlyucie2_eoa
subfcsouthcap/southcap0/physonlyucie4_eoa
subfcsouthcap/southcap0/southcap0_physonly_02
subfcsouthcap/southcap0/southcap0_physonly_03
subfcsouthcap/southcap0/southcap0_physonly_04
subfcsouthcap/southcap1/physonlyparsc1_br
subfcsouthcap/southcap1/physonlyparsc1_gpios0
subfcsouthcap/southcap1/physonlysc1_crsp2p
subfcsouthcap/southcap1/physonlyucie3_eoa
subfcsouthcap/southcap1/physonlyucie5_eoa
subfcsouthcap/southcap1/southcap1_physonly_02
subfcsouthcap/southcap1/southcap1_physonly_03
subfcsouthcap/southcap1/southcap1_physonly_04}
    set block_cnt 0
    foreach block_name $physonly_blocks {
        puts "-I- $block_cnt. Analyzing $block_name"
        analyze_feedthru_net_based $block_name $velocity_file_name $debug
        incr block_cnt
        #if {$block_cnt == 8} { break }
    }
}


set physonly_blocks "northcap0_physonly
northcap3_physonly
physonlymio1_1
physonlymio1_3
northcap2_physonly_1
northcap2_physonly_2
northcap2_physonlyfill_3
parsocnorthcap4fill
physonlymio4_3
hsf2xcms4xwrappertype2_physonly
parhsfcmsgotphysfill
parhsfcmsvmeshrptrphysfill
parmcbotgotxphysfill
parmctopgotxphysfill
parsochmcclk
physonlycenter0_2
physonlycenter1_1
physonlycenter1_2
physonlycenter1_3
physonlycenter1_5
physonlycenter2_1
a_edge_keepout
c_edge_keepout
northcap2_physonlyfill_1
northcap2_physonlyfill_2
parddrphysfill
parddrphysv2fill
parhsfcmsgotv2physfill
parmcclsgotphysfill
physonly_d2d1
physonly_nc0bot
physonly_nc0top
physonly_nc3bot
physonly_nc3d2d1
physonly_nc3top
physonly_ne_corner
physonly_nw_corner
physonly4
physonlycenter0_1
physonlycenter1_4
physonlycenter1_6
physonlycenter2_2
physonlymio1_2
physonlymio4_2
physonlyparsc1_br
physonlyparsc1_gpios0
physonlysc0_crsp2p
physonlysc0_d2d
physonlysc0_rclk
physonlysc1_crsp2p
physonlyucie_eoa
southcap0_physonly_03
southcap1_physonly_03
northcap2_physonlyfill_4
southcap0_physonly_04
southcap1_physonly_02
physonlysc0_bl2
southcap1_physonly_04
southcap0_physonly_02"

#redirect /tmp/c { foreach block $physonly_blocks {
    #puts "$block => [get_attr [get_cells -hier -filter "ref_name==${block}"] full_name]"
#    puts "[get_attr [get_cells -hier -filter "ref_name==${block}"] full_name] "
#}
#}
