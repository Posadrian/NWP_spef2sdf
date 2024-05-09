echo "#Instance,Template" > template_inst_mapping.txt
foreach_in_collection cell [get_cells -hier * -filter "ref_name!~g1* && ref_name !~*logic*"] {
    echo "[get_obj $cell],[get_attr $cell ref_name]" >> template_inst_mapping.txt
}

##################################################
set ivar(conman,module_list) [get_attr [get_cells * -hier -filter "(ref_name =~ par* || ref_name =~ mpar* || ref_name =~ d2d* || ref_name =~ *physonly* || ref_name =~ *got* || ref_name =~ *phys* || ref_name =~ *phys_only* || ref_name =~ ddr1chg4 || ref_name =~ *fill*) && ref_name !~ g1*" -quiet] ref_name]
set ivar(conman,module_list) [lsort -u $ivar(conman,module_list)]
set_host_options -max_cores 16 

set version pre_release
source /p/hdk/pu_tu/prd/conman/$version/scripts/conman_procs.tcl
source /p/hdk/pu_tu/prd/conman/$version/scripts/path_data.tcl
source /nfs/site/disks/xpg_dmrhub_0158/pvijayak/IMH/SPEC/23WW39_1/conman_23WW39_2/conman/scripts/step_dump_conman_vrf_model.tcl
#source /p/hdk/pu_tu/prd/conman/$version/scripts/step_dump_conman_vrf_model.tcl
#source 	/nfs/site/disks/xpg_dmrhub_0156/xcai1/ConManWork/support/HSD_14020748125/test.tcl

#################################################


source /nfs/site/disks/xpg_dmrhub_0160/git/jhuang94/report.tcl
count_all

###############
source /nfs/site/disks/xpg_dmrhub_0156/git/spec2sdf_public/SCRIPTS/check_inverted_constraints.tcl

###########################

 source /nfs/site/disks/xpg_dmrhub_0156/git/spec2sdf_public/SCRIPTS/report_status.tcl
