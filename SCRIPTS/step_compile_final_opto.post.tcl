#SPEC: for STOs to get seed spec
set cur_dir [pwd]
set rpt_dir $cur_dir/reports/compile_final_opto
if {![file exists $cur_dir/reports/compile_final_opto]} {
    file mkdir $rpt_dir
}

puts "HEALER SPEC: cur directory : $cur_dir -- [pwd]"
cd $rpt_dir
puts "HEALER SPEC: report directory : $rpt_dir -- [pwd]"

if {[file exists /nfs/site/disks/xpg_dmrhub_0122/git/spec2sdf_public/SCRIPTS/io_rpt.tcl]} {
    echo "HEALER SPEC: Generating Seed Spec"    
    source /nfs/site/disks/xpg_dmrhub_0122/git/spec2sdf_public/SCRIPTS/io_rpt.tcl 
    write_io_rpt

} elseif {[file exists /nfs/site/disks/xpg_dmrhub_0156/git/spec2sdf_public/SCRIPTS/io_rpt.tcl]} {
    echo "HEALER SPEC: Generating Seed Spec"    
    source /nfs/site/disks/xpg_dmrhub_0156/git/spec2sdf_public/SCRIPTS/io_rpt.tcl
    write_io_rpt

} else {
    echo "HEALER SPEC: Could not Generate Seed Spec"    

}

if { [file exists /nfs/site/disks/xpg_dmrhub_0156/git/spec2sdf_public/SCRIPTS/clock_update.tcl] } {
    source /nfs/site/disks/xpg_dmrhub_0156/git/spec2sdf_public/SCRIPTS/clock_update.tcl
}


cd $cur_dir
puts "HEALER SPEC DONE:  RESET to Current directory: [pwd]"
