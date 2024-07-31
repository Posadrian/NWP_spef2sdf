#1) Change tclk_25 to tclk
   sed -i 's/,tclk_25,/,tclk,/g' *_spec.csv
   sed -i 's/_mcr,/_ddr,/g' *_spec.csv
   sed -i 's/_mcr_vccinf,/_ddr_vccinf,/g' *_spec.csv
   sed -i 's/_vdiv2,/,/g' *_spec.csv
   sed -i 's/,lcpshift2clk_port,/,lcpshift2clk,/g' *_spec.csv

#2) change fscanclk to master clock if any
sed -i 's/,fscanovrdclk_/,/g' *_spec.csv


#3)ctfclk_slow_gated
#sed -i 's/,ctfclk_slow_gated,/,ctfclk,/g' *_spec.csv
#sed -i 's/,ctfclk_slow,/,ctfclk,/g' *_spec.csv


#4)policy update and debug_capabilities_enabling phase path
#parsocvpsfnorthcap,parsocvpsfnorthcap_secure_buffer_fdfx_security_policy[0],data,in,1306.225098,35.856445,policy_update,f,parsocvpsfnorthcap_secure_buffer_fdfx_policy_up
#sed -i 's/\(,data,in,.*,policy_update,\)r,/\1f,/g' *_spec.csv
#sed -i 's/\(,data,in,.*,debug_capabilities_enabling,\)r,/\1f,/g' *_spec.csv

#5)
   sed -i 's/_ctmesh,/,/g' *_spec.csv
   sed -i 's/_VIRTUAL,/,/g' *_spec.csv


#6) CLOCK HACK

# HAck the data pin to clock pin in SPEC CSV
sed -i 's/\(.*\),data,\(.*IsClockPin\)/\1,clock,\2/' *_spec.csv 

sed -i 's/\(,ck.*,\)data,/\1clock,/' *spec.csv
sed -i 's/\(,clk_.*,\)data,/\1clock,/' *spec.csv
sed -i 's/\(,gctunit_.*,\)data,/\1clock,/' *spec.csv
sed -i 's/\(,.*_.dop_out,\)data,/\1clock,/' *spec.csv
sed -i 's/\(,.*_ck_.*_.dop_out.*,\)data,/\1clock,/' *spec.csv
sed -i 's/\(,.*clk_in,\)data,/\1clock,/' *spec.csv
sed -i 's/\(,.*_tck_out,\)data,/\1clock,/' *spec.csv
sed -i 's/\(,.*_TCK,\)data,/\1clock,/' *spec.csv
sed -i 's/\(,.*_TCK__.*,\)data,/\1clock,/' *spec.csv
sed -i 's/\(,.*stf2_clk.*,\)data,/\1clock,/' *spec.csv
sed -i 's/\(,.*_.dop_clkout.*,\)data,/\1clock,/' *spec.csv
sed -i 's/\(,.*clk.*_.dop_.*clkout,\)data,/\1clock,/' *spec.csv
sed -i 's/\(,p_clk,\)data,/\1clock,/' *spec.csv
sed -i 's/\(,.*_RING_CLK.*,\)data,/\1clock,/' *spec.csv
sed -i 's/\(,.*_policy_update.*,\)data,/\1clock,/' *spec.csv
sed -i 's/\(,.*_fdfx_debug_capabilities_enabling_valid,\)data,/\1clock,/' *spec.csv
sed -i 's/\(,p_clk,\)data,/\1clock,/' *spec.csv
sed -i 's/\(,.*pd_vinf_bisr_clk.*,\)data,/\1clock,/' *spec.csv
sed -i 's/\(,.*freqa.*,\)data,/\1clock,/' *spec.csv
sed -i 's/\(,.*freqb.*,\)data,/\1clock,/' *spec.csv
sed -i 's/\(,.*tclkin.*,\)data,/\1clock,/' *spec.csv
sed -i 's/\(,.*tclkout.*,\)data,/\1clock,/' *spec.csv
sed -i 's/\(,.*lcp_fwrd_clk.*,\)data,/\1clock,/' *spec.csv




sed -i 's/\(,ljpll_fivr_ckpllclkout.,\)data,/\1clock,/' *spec.csv
sed -i 's/\(,ljpll_dfd_ckpllclkout.,\)data,/\1clock,/' *spec.csv
sed -i 's/\(,rclk50_o_clk_xtal_clk_out_dig,\)data,/\1clock,/' *spec.csv
sed -i 's/\(uclk_io_in,\)data,/\1clock,/' *spec.csv
sed -i 's/\(bclk1_in,\)data,/\1clock,/' *spec.csv
sed -i 's/\(uclk_mem_in,\)data,/\1clock,/' *spec.csv
sed -i 's/\(_clkpllbypass,\)data,/\1clock,/' *spec.csv


#7)

# Overriding FT to 100ps
foreach f ( `ls *_spec.csv` )
cp $f ${f}.orig.1
awk 'BEGIN {FS=OFS=","} $2 ~ /FEEDTHRU/ && $10 ~ /FEEDTHRU/ && $11 == "" {$6 = 100;$11= "DEF"; $12 = "UNACK"} {print} ' ${f}.orig.1 > $f
cp $f ${f}.orig.2
awk 'BEGIN {FS=OFS=","} $10 !~ /NA/ && $10 != "" && $6 > 500  && $11 == "" {$6 = 500;$11= "DEF"; $12 = "UNACK"} {print} ' ${f}.orig.2 > $f
end
 

#8)test

sed -i 's/,\([a-z0-9A-Z_]*\)\(,[r|f],\)default_clk,/,\1\2\1,/' *_spec.csv
sed -i 's/,\([a-z0-9A-Z_]*\)\(,[r|f],\)ck_feedthru,/,\1\2\1,/' *_spec.csv
sed -i 's/,\([a-z0-9A-Z_]*\)\(,[r|f],\)NA,/,\1\2\1,/' *_spec.csv
sed -i 's/,\([a-z0-9A-Z_]*\)\(,[r|f],\),/,\1\2\1,/' *_spec.csv
sed -i 's/,\([a-z0-9A-Z_]*\)\(,[r|f],\)fscanclk_shift_pulsegen,/,\1\2\1,/' *spec.csv

#9) Removing crit_frz
sed -i 's/,CRIT_FRZ,/,DEF,/' *_spec.csv

