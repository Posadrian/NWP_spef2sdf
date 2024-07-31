
foreach blk (`cat $ward/list_hier_timing_release.txt `)
mkdir -p $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk
cp /nfs/site/disks/xpg_dmrhub_0156/git/spec2sdf_public/SCRIPTS/default_io_constraints.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl 
cp $iocdir/${blk}_io_constraints.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl
end

foreach blk (`ls $iocdir/*_io_constraints.tcl|sed 's/_io_constraints.tcl//'|sed 's/.*\///'`)
echo $blk
mkdir -p $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk
cp $iocdir/${blk}_io_constraints.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl
end







foreach blk (`ls $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/`)
echo $blk
cp $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_high.TM_100.tttt.tcl
cp $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_low.TM_100.tttt.tcl
cp $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_burnin.RF_110.tttt.tcl
cp $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_med.TT_m40.tttt.tcl
cp $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TM_100.tttt.tcl
cp $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_high.TM_100.tttt.tcl
cp $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_med.TM_m40.tttt.tcl
cp $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_high.TM_m40.tttt.tcl
cp $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_hvqk.high.RF_110.tttt.tcl
cp $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_xpv3.TM_100.tttt.tcl
cp $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_xpv1.TM_100.tttt.tcl
#cp $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_xpv3.TT_100.tttt.tcl
cp $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_xpv1.TT_100.tttt.tcl
#cp $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_med.rcsscmaxpcss_125.pcss.tcl
#cp $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_med.rcsscmaxpcss_125.pcss.tcl
#cp $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_med.rcsscmaxpcss_m40.pcss.tcl
cp $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_med.rcsscmaxpcss_m40.pcff.tcl
cp $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_high.rcffcminpcff_125.prcs.tcl
cp $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_high.rcffcminpcff_m40.pcff.tcl
#cp $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_low2.TT_100.tttt.tcl
#cp $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_xpv4.TT_100.tttt.tcl

/nfs/site/disks/xpg_dmrhub_0156/git/spec2sdf_public/SCRIPTS/scale_constraints_dmrimh1a0.pl -block $blk -ward $ward -tech $tech -from func.nom.TT_100.tttt -to func1.med.TT_100.tttt.tcl            -file $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl -from_param $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/dmrimh1_clock_params_func.nom.TT_100.tttt.tcl -to_param $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/dmrimh1_clock_params_func1.med.TT_100.tttt.tcl            -from_uncertainty $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/clock_uncertainty_func.nom.TT_100.tttt.tcl -to_uncertainty $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/clock_uncertainty_func1.med.TT_100.tttt.tcl > $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_med.TT_100.tttt.tcl
/nfs/site/disks/xpg_dmrhub_0156/git/spec2sdf_public/SCRIPTS/scale_constraints_dmrimh1a0.pl -block $blk -ward $ward -tech $tech -from func.nom.TT_100.tttt -to func7.low.TT_100.tttt.tcl            -file $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl -from_param $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/dmrimh1_clock_params_func.nom.TT_100.tttt.tcl -to_param $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/dmrimh1_clock_params_func7.low.TT_100.tttt.tcl            -from_uncertainty $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/clock_uncertainty_func.nom.TT_100.tttt.tcl -to_uncertainty $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/clock_uncertainty_func7.low.TT_100.tttt.tcl > $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_low.TT_100.tttt.tcl
/nfs/site/disks/xpg_dmrhub_0156/git/spec2sdf_public/SCRIPTS/scale_constraints_dmrimh1a0.pl -block $blk -ward $ward -tech $tech -from func.nom.TT_100.tttt -to func25.low2.TT_100.tttt.tcl          -file $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl -from_param $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/dmrimh1_clock_params_func.nom.TT_100.tttt.tcl -to_param $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/dmrimh1_clock_params_func25.low2.TT_100.tttt.tcl          -from_uncertainty $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/clock_uncertainty_func.nom.TT_100.tttt.tcl -to_uncertainty $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/clock_uncertainty_func25.low2.TT_100.tttt.tcl > $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_low2.TT_100.tttt.tcl
/nfs/site/disks/xpg_dmrhub_0156/git/spec2sdf_public/SCRIPTS/scale_constraints_dmrimh1a0.pl -block $blk -ward $ward -tech $tech -from func.nom.TT_100.tttt -to func.xpv2.TT_100.tttt.tcl            -file $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl -from_param $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/dmrimh1_clock_params_func.nom.TT_100.tttt.tcl -to_param $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/dmrimh1_clock_params_func.xpv2.TT_100.tttt.tcl            -from_uncertainty $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/clock_uncertainty_func.nom.TT_100.tttt.tcl -to_uncertainty $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/clock_uncertainty_func.xpv2.TT_100.tttt.tcl > $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_xpv2.TT_100.tttt.tcl
/nfs/site/disks/xpg_dmrhub_0156/git/spec2sdf_public/SCRIPTS/scale_constraints_dmrimh1a0.pl -block $blk -ward $ward -tech $tech -from func.nom.TT_100.tttt -to func.xpv3.TT_100.tttt.tcl            -file $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl -from_param $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/dmrimh1_clock_params_func.nom.TT_100.tttt.tcl -to_param $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/dmrimh1_clock_params_func.xpv3.TT_100.tttt.tcl            -from_uncertainty $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/clock_uncertainty_func.nom.TT_100.tttt.tcl -to_uncertainty $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/clock_uncertainty_func.xpv3.TT_100.tttt.tcl           > $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_xpv3.TT_100.tttt.tcl
/nfs/site/disks/xpg_dmrhub_0156/git/spec2sdf_public/SCRIPTS/scale_constraints_dmrimh1a0.pl -block $blk -ward $ward -tech $tech -from func.nom.TT_100.tttt -to func.xpv4.TT_100.prcs.tcl            -file $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl -from_param $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/dmrimh1_clock_params_func.nom.TT_100.tttt.tcl -to_param $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/dmrimh1_clock_params_func.xpv4.TT_100.prcs.tcl            -from_uncertainty $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/clock_uncertainty_func.nom.TT_100.tttt.tcl -to_uncertainty $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/clock_uncertainty_func.xpv4.TT_100.prcs.tcl                       > $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_xpv4.TT_100.prcs.tcl
/nfs/site/disks/xpg_dmrhub_0156/git/spec2sdf_public/SCRIPTS/scale_constraints_dmrimh1a0.pl -block $blk -ward $ward -tech $tech -from func.nom.TT_100.tttt -to func9.med.rcsscmaxpcss_125.pcss.tcl  -file $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl -from_param $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/dmrimh1_clock_params_func.nom.TT_100.tttt.tcl -to_param $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/dmrimh1_clock_params_func9.med.rcsscmaxpcss_125.pcss.tcl  -from_uncertainty $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/clock_uncertainty_func.nom.TT_100.tttt.tcl -to_uncertainty $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/clock_uncertainty_func9.med.rcsscmaxpcss_125.pcss.tcl   > $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_med.rcsscmaxpcss_125.pcss.tcl
/nfs/site/disks/xpg_dmrhub_0156/git/spec2sdf_public/SCRIPTS/scale_constraints_dmrimh1a0.pl -block $blk -ward $ward -tech $tech -from func.nom.TT_100.tttt -to func11.med.rcsscmaxpcss_m40.pcss.tcl -file $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_nom.TT_100.tttt.tcl -from_param $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/dmrimh1_clock_params_func.nom.TT_100.tttt.tcl -to_param $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/dmrimh1_clock_params_func11.med.rcsscmaxpcss_m40.pcss.tcl -from_uncertainty $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/clock_uncertainty_func.nom.TT_100.tttt.tcl -to_uncertainty $ward/runs/dmrimh1/1276.4/release/latest/clock_collateral/clock_uncertainty_func11.med.rcsscmaxpcss_m40.pcss.tcl > $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk/${blk}_io_constraints_med.rcsscmaxpcss_m40.pcss.tcl

end


mkdir -p $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/center0
mkdir -p $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/center1
mkdir -p $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/center2
mkdir -p $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/membotleft
mkdir -p $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/membotright
mkdir -p $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/memtop
mkdir -p $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/northcap0
mkdir -p $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/northcap1
mkdir -p $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/northcap2
mkdir -p $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/northcap3
mkdir -p $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/northcap4
mkdir -p $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/southcap0
mkdir -p $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/southcap1


cp $tile_ioc/out/center0/center0_io_constraints*.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/center0/
cp $tile_ioc/out/center1/center1_io_constraints*.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/center1/
cp $tile_ioc/out/center2/center2_io_constraints*.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/center2/
cp $tile_ioc/out/membotleft/membotleft_io_constraints*.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/membotleft/
cp $tile_ioc/out/membotright/membotright_io_constraints*.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/membotright/
cp $tile_ioc/out/memtop/memtop_io_constraints*.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/memtop/
cp $tile_ioc/out/northcap0/northcap0_io_constraints*.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/northcap0/
cp $tile_ioc/out/northcap1/northcap1_io_constraints*.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/northcap1/
cp $tile_ioc/out/northcap2/northcap2_io_constraints*.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/northcap2/
cp $tile_ioc/out/northcap3/northcap3_io_constraints*.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/northcap3/
cp $tile_ioc/out/northcap4/northcap4_io_constraints*.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/northcap4/
cp $tile_ioc/out/southcap0/southcap0_io_constraints*.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/southcap0/
cp $tile_ioc/out/southcap1/southcap1_io_constraints*.tcl $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/southcap1/


mkdir -p $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/parscfscmsio_top
mkdir -p $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/parscfscmsio_bot
mkdir -p $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/parscfscrsp2p
mkdir -p $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/parscfscrs2x
mkdir -p $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/parscfubruioadaktype1
mkdir -p $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/parscfubruioadak_c4r2
mkdir -p $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/parscfubruioadak_c5r1
mkdir -p $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/hptp

cp   $mpar_child_ioc/out/parscfscmsio_bot/parscfscmsio_bot_io_constraints*           $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/parscfscmsio_bot/
cp   $mpar_child_ioc/out/parscfscmsio_top/parscfscmsio_top_io_constraints*           $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/parscfscmsio_top/
cp   $mpar_child_ioc/out/parscfscrs2x/parscfscrs2x_io_constraints*                   $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/parscfscrs2x/
cp   $mpar_child_ioc/out/parscfscrsp2p/parscfscrsp2p_io_constraints*                 $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/parscfscrsp2p/
cp   $mpar_child_ioc/out/parscfubruioadak_c4r2/parscfubruioadak_c4r2_io_constraints* $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/parscfubruioadak_c4r2/
cp   $mpar_child_ioc/out/parscfubruioadak_c5r1/parscfubruioadak_c5r1_io_constraints* $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/parscfubruioadak_c5r1/
cp   $mpar_child_ioc/out/parscfubruioadaktype1/parscfubruioadaktype1_io_constraints* $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/parscfubruioadaktype1/
cp   $mpar_child_ioc/out/hptp/hptp_io_constraints*                                   $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/hptp/





cd $ward

g 'pmtclk 1000.0 .get_ports \$nonclockports_out2' $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/*/*io_constraints_nom.TT*tcl | g '/par|/mpar' |g -v '#'



#foreach blk (`ls $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/`)
#$ARC/bin/arc.pl -put -block $blk -bundle timing_collateral -tag $tag -bom_dir $ward/runs/dmrimh1/1276.4/release/latest/timing_collateral/$blk
#end
