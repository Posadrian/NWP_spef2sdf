################################################

#ez: 12/5/22: for DEs to get inverted spec automatically
echo "HEALER SPEC: before applying healer"
report_ports -input_delay [get_ports -filter "direction==in"] -nosp
report_ports -output_delay [get_ports -filter "direction==out"] -nosp
set write_sdc 0

if {[file exists /nfs/site/disks/xpg_dmrhub_0122/git/spec2sdf_public/SCRIPTS/healer_utils.tcl]} {

    source /nfs/site/disks/xpg_dmrhub_0122/git/spec2sdf_public/SCRIPTS/healer_utils.tcl
    source /nfs/site/disks/xpg_dmrhub_0122/git/spec2sdf_public/SCRIPTS/execute_healers_on_block.tcl

    set scen [current_scenario]
    foreach_in_collection scenario [get_scenarios -filter "active==true && setup==true" -quiet] {
        echo "HEALER SPEC: after applying healer in [get_object_name $scenario]"
        current_scenario $scenario

        report_ports -input_delay [get_ports -filter "direction==in"] -nosp
        report_ports -output_delay [get_ports -filter "direction==out"] -nosp
        if ($write_sdc) {
            #    cpu_tile_io_constraints_nom.TT_100.tttt.tcl
            set block_name [get_attribute -quiet [current_block] name]
            set curr_corn [get_object_name [current_corner]]
            set outsdc $ivar(rpt_dir)/${block_name}_io_constraints_${curr_corn}.sdc
            
            write_sdc -nosplit -output $outsdc
        }        
    }
    current_scenario $scen
    
    
} elseif {[file exists /nfs/site/disks/xpg_dmrhub_0156/git/spec2sdf_public/SCRIPTS/healer_utils.tcl]} {

    source /nfs/site/disks/xpg_dmrhub_0156/git/spec2sdf_public/SCRIPTS/healer_utils.tcl
    source /nfs/site/disks/xpg_dmrhub_0156/git/spec2sdf_public/SCRIPTS/execute_healers_on_block.tcl

    set scen [current_scenario]
    foreach_in_collection scenario [get_scenarios -filter "active==true && setup==true" -quiet] {
        echo "HEALER SPEC: after applying healer in [get_object_name $scenario]"
        current_scenario $scenario
        report_ports -input_delay [get_ports -filter "direction==in"] -nosp
        report_ports -output_delay [get_ports -filter "direction==out"] -nosp
        if ($write_sdc) {
            #    cpu_tile_io_constraints_nom.TT_100.tttt.tcl
            set block_name [get_attribute -quiet [current_block] name]
            set curr_corn [get_object_name [current_corner]]
            set outsdc $ivar(rpt_dir)/${block_name}_io_constraints_${curr_corn}.sdc
            
            write_sdc -nosplit -output $outsdc
        }        
    }
    current_scenario $scen

    
} else {
    echo "HEALER SPEC: Healer Scripts could not be found"

}




