foreach f (`ls *.tcon.tcl`)
set blk = `echo $f | sed 's/.*\///'| sed 's/\.tcon.tcl//'`
echo $blk
c $f | g -v ',fscanovrdclk_.*,[r|f]|,tclk_25,|,ctfclk_slow,|,ctfclk_slow_gated,|,fscanclk_shift_pulsegen,|,ctfclk_div2,' | g '# for spec' | awk '{print $NF}' > all_spec_nologic_ft.csv
c $f  | g '# for spec|30% of clock period|# Clockperiod' | g '30% of clock period' -B2 | g -v '30% of clock|\-\-' | awk '/^# ClockPeriod / { if (line) print line; line = $0; next } { line = line ", " $0 } END { if (line) print line }' | sed 's/ *# ClockPeriod *=//' | sed 's/ # For SPEC: //' | awk 'BEGIN { OFS=FS=","}  {$7 = $1 * 0.3;} {print}' | sed 's/^ *[0-9\.,]*//' | g -v ',fscanovrdclk_.*,[r|f]|,tclk_25,|,ctfclk_slow,|,ctfclk_slow_gated,|,fscanclk_shift_pulsegen,|,ctfclk_div2,' > spec_30_with_new_delay.csv
c $f | g -v ',fscanovrdclk_.*,[r|f]|,tclk_25,|,ctfclk_slow,|,ctfclk_slow_gated,|,fscanclk_shift_pulsegen,|,ctfclk_div2,' | g 'set_max_delay|PureFeedthrough' | awk '/^# PureFeedthrough / { if (line) print line; line = $0; next } { line = line ", " $0 } END { if (line) print line }' | awk -v x="$blk" 'BEGIN {OFS=","} {print x,$11,"data,in,0",$NF,"ck_feedthru,r,ck_feedthru",$14",,,SELF_TCON;PHY_FEEDTHRU="$4"\n"x,$14,"data,out,0",$NF,"ck_feedthru,r,ck_feedthru",$11",,,SELF_TCON;PHY_FEEDTHRU="$4}' | sed 's/\],/,/g' | sed 's/,$//' > ft.csv 
cat all_spec_nologic_ft.csv spec_30_with_new_delay.csv  ft.csv | sed 's/,clk_for_feedthrough,/,ck_feedthru,/g'| sort -u | g -v '^ *$'  > ${blk}_spec_tcon_dup.csv
python /nfs/site/disks/xpg_dmrhub_0156/git/spec2sdf_public/SCRIPTS/remove_duplicates.py  ${blk}_spec_tcon_dup.csv  ${blk}_spec_tcon.csv

end




