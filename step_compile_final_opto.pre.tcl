################################################

#ez: 12/5/22: for DEs to get inverted spec automatically
echo "HEALER SPEC: before applying healer"
report_ports -input_delay [get_ports -filter "direction==in"] -nosp
report_ports -output_delay [get_ports -filter "direction==out"] -nosp

source /nfs/site/disks/xpg_dmrhub_0122/git/spec2sdf_public/healer_utils.tcl
source /nfs/site/disks/xpg_dmrhub_0122/git/spec2sdf_public/execute_healers_on_block.tcl

echo "HEALER SPEC: after applying healer"
report_ports -input_delay [get_ports -filter "direction==in"] -nosp
report_ports -output_delay [get_ports -filter "direction==out"] -nosp

