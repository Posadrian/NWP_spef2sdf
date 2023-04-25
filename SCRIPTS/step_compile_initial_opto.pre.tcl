################################################

#ez: 12/5/22: for DEs to get inverted spec automatically
echo "HEALER SPEC: before applying healer"
report_ports -input_delay [get_ports -filter "direction==in"] -nosp
report_ports -output_delay [get_ports -filter "direction==out"] -nosp

if {[file exists /nfs/site/disks/xpg_dmrhub_0122/git/spec2sdf_public/SCRIPTS/healer_utils.tcl]} {

    source /nfs/site/disks/xpg_dmrhub_0122/git/spec2sdf_public/SCRIPTS/healer_utils.tcl
    source /nfs/site/disks/xpg_dmrhub_0122/git/spec2sdf_public/SCRIPTS/execute_healers_on_block.tcl

    echo "HEALER SPEC: after applying healer"
    report_ports -input_delay [get_ports -filter "direction==in"] -nosp
    report_ports -output_delay [get_ports -filter "direction==out"] -nosp

} elseif {[file exists /nfs/site/disks/xpg_dmrhub_0156/git/spec2sdf_public/SCRIPTS/healer_utils.tcl]} {

    source /nfs/site/disks/xpg_dmrhub_0156/git/spec2sdf_public/SCRIPTS/healer_utils.tcl
    source /nfs/site/disks/xpg_dmrhub_0156/git/spec2sdf_public/SCRIPTS/execute_healers_on_block.tcl

    echo "HEALER SPEC: after applying healer"
    report_ports -input_delay [get_ports -filter "direction==in"] -nosp
    report_ports -output_delay [get_ports -filter "direction==out"] -nosp

} else {
    echo "HEALER SPEC: Healer Scripts could not be found"

}




