#SPEC: for STOs to get seed spec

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
