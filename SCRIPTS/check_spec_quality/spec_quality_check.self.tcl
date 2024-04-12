set bname $ivar(design_name)
set csvspec /nfs/site/disks/xpg_dmrhub_0156/git/GOLDEN_SPEC/${bname}_spec.csv
source /nfs/site/disks/xpg_dmrhub_0156/git/spec2sdf_public/SCRIPTS/check_spec_quality/spec_quality_check.tcl
spec_quality_check -in $csvspec -block $bname -out ./$bname.check_spec_quality.csv
