#sed -i 's/set ivar(conman,jitter,ctfclk,ctfclk,f2r) 0.0/set ivar(conman,jitter,ctfclk,ctfclk,f2r) 234.0/' *_io_constraints.tcl
#sed -i 's/set ivar(conman,jitter,ctfclk,ctfclk,r2) 0.0/set ivar(conman,jitter,ctfclk,ctfclk,r2) 234.0/' *_io_constraints.tcl
#sed -i 's/set ivar(conman,jitter,ctfclk,ctfclk,r2f) 0.0/set ivar(conman,jitter,ctfclk,ctfclk,r2f) 234.0/' *_io_constraints.tcl
#sed -i 's/set ivar(conman,jitter,hptpclk,hptpclk,f2r) 0.0/set ivar(conman,jitter,hptpclk,hptpclk,f2r) 150.0/' *_io_constraints.tcl
#sed -i 's/set ivar(conman,jitter,hptpclk,hptpclk,r2) 0.0/set ivar(conman,jitter,hptpclk,hptpclk,r2) 150.0/' *_io_constraints.tcl
#sed -i 's/set ivar(conman,jitter,hptpclk,hptpclk,r2f) 0.0/set ivar(conman,jitter,hptpclk,hptpclk,r2f) 150.0/' *_io_constraints.tcl
#sed -i 's/set ivar(conman,jitter,mcclk,mcclk,r2) 0.0/set ivar(conman,jitter,mcclk,mcclk,r2) 13.0/' *_io_constraints.tcl
#sed -i 's/\(set ivar(conman,jitter,infraclk_div2,infraclk,r2.*)\) 0.0/\1 140.0/' *_io_constraints.tcl
#sed -i 's/\(set ivar(conman,jitter,infraclk_div2,infraclk_div2,r2.*)\) 0.0/\1 140.0/' *_io_constraints.tcl
#sed -i 's/\(set ivar(conman,jitter,infraclk_div4,infraclk_div4,r2.*)\) 0.0/\1 140.0/' *_io_constraints.tcl
#sed -i 's/\(set ivar(conman,jitter,infraclk,infraclk_div2,r2.*)\) 0.0/\1 140.0/' *_io_constraints.tcl

sed -i 's/\(set ivar(conman,jitter,ctfclk.*,ctfclk.*,.*)\) 0.0/\1 234.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,hptpclk,hptpclk,.*)\) 0.0/\1 232.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,ltclk_.*,ltclk_.*,r2.*) \)0.0/\1 8.0/' *_io_constraints.tcl

sed -i 's/\(set ivar(conman,jitter,rstbusclk.*,rstbusclk.*,r2f)\) 0.0/\1 5568.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,rstbusclk.*,rstbusclk.*,r2.*)\) 0.0/\1 2218.0/' *_io_constraints.tcl
#sed -i 's/\(set ivar(conman,jitter,rstbusclk.*,rstbusclk.*,r2)\) 0.0/\1 2218.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,rstbusclk.*,rstbusclk.*,f2.*)\) 0.0/\1 5568.0/' *_io_constraints.tcl



#sed -i 's/set ivar(conman,jitter,rstbusclk,rstbusclk,f2r) 0.0/set ivar(conman,jitter,rstbusclk,rstbusclk,f2r) 5568.0/' *_io_constraints.tcl


sed -i 's/\(set ivar(conman,jitter,i3cclk_debug.*,i3cclk_debug.*,f2.*)\) 0.0/\1 5568.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,i3cclk_debug.*,i3cclk_debug.*,r2f)\) 0.0/\1 5568.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,i3cclk_debug.*,i3cclk_debug.*,r2.*)\) 0.0/\1 2218.0/' *_io_constraints.tcl

sed -i 's/\(set ivar(conman,jitter,pwm.*clk,pwm.*clk,r2.*)\) 0.0/\1 2218.0/' *_io_constraints.tcl



#sed -i 's/\(set ivar(conman,jitter,visa_serstb.*,visa_serstb.*,r2.*)\) 0.0/\1 70.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,bclk0,bclk0,r2.*)\) 0.0/\1 30.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,bclk1,bclk1,r2.*)\) 0.0/\1 382.0/' *_io_constraints.tcl



sed -i 's/\(set ivar(conman,jitter,croclk.*)\) 0.0/\1 70.0/' *_io_constraints.tcl
#sed -i 's/\(set ivar(conman,jitter,croclk_div8,croclk_div8,r2.*)\) 0.0/\1 70.0/' *_io_constraints.tcl

sed -i 's/\(set ivar(conman,jitter,ctfclk_div2,ctfclk_div2,r2.*)\) 0.0/\1 232.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,debug_capabilities_enabling,debug_capabilities_enabling,r2.*)\) 0.0/\1 140.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,default_clk,default_clk,r2.*)\) 0.0/\1 50.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,dficlk.*,dficlk.*,r2.*)\) 0.0/\1 13.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,dficlk.*,dficlk.*,f2.*)\) 0.0/\1 23.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,dficlk.*,mc.*,r2.*)\) 0.0/\1 13.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,dficlk.*,mc.*,f2.*)\) 0.0/\1 23.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,mc.*,dficlk.*,r2.*)\) 0.0/\1 13.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,mc.*,dficlk.*,f2.*)\) 0.0/\1 23.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,mcclk,mcclk,.*)\) 0.0/\1 13.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,mctrkrclk,mctrkrclk,.*)\) 0.0/\1 13.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,mc.*,mc.*,r2.*)\) 0.0/\1 13.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,mc.*,mc.*,f2.*)\) 0.0/\1 23.0/' *_io_constraints.tcl

sed -i 's/\(set ivar(conman,jitter,dtfclk,dtfclk,r2.*)\) 0.0/\1 70.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,dtfclk1,dtfclk1,r2.*)\) 0.0/\1 70.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,fbscan_tclk,fbscan_tclk,r2.*)\) 0.0/\1 554.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,hsfclk,hsfclk,r2.*)\) 0.0/\1 15.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,i3cclk_spd,i3cclk_spd,r2.*)\) 0.0/\1 140.0/' *_io_constraints.tcl

sed -i 's/\(set ivar(conman,jitter,idvclk,idvclk,r2.*)\) 0.0/\1 270.0/' *_io_constraints.tcl


sed -i 's/\(set ivar(conman,jitter,infraclk.*,infraclk.*,r2f)\) 0.0/\1 124.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,infraclk.*,infraclk.*,f2r)\) 0.0/\1 124.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,infraclk.*,infraclk.*,f2f)\) 0.0/\1 140.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,infraclk.*,infraclk.*,r2.*)\) 0.0/\1 140.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,infraclk,lcpshiftclk,r2.*)\) 0.0/\1 140.0/' *_io_constraints.tcl

sed -i 's/\(set ivar(conman,jitter,lcpclk,lcpclk,r2.*)\) 0.0/\1 532.0/' *_io_constraints.tcl

sed -i 's/\(set ivar(conman,jitter,lcpshiftclk,infraclk,r2.*)\) 0.0/\1 140.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,lcpshiftclk,lcpshiftclk,r2.*)\) 0.0/\1 140.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter.*lcpshift2clk.*)\) 0.0/\1 140.0/' *_io_constraints.tcl

sed -i 's/\(set ivar(conman,jitter,lfclk_.*,r2.*)\) 0.0/\1 8.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,lsclk.*,r2.*)\) 0.0/\1 8.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,lfclk_.*,f2.*)\) 0.0/\1 22.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,lsclk.*,f2.*)\) 0.0/\1 22.0/' *_io_constraints.tcl
#sed -i 's/\(set ivar(conman,jitter,lfclk_1g_mio,lfclk_2g_mio,r2.*)\) 0.0/\1 8.0/' *_io_constraints.tcl
#sed -i 's/\(set ivar(conman,jitter,lfclk_1g_mio,lsclk250_mio,r2.*)\) 0.0/\1 8.0/' *_io_constraints.tcl
#sed -i 's/\(set ivar(conman,jitter,lfclk_1g_mio,lsclk_mio,r2.*)\) 0.0/\1 8.0/' *_io_constraints.tcl
#sed -i 's/\(set ivar(conman,jitter,lfclk_1g_pclk,lfclk_1g_pclk,r2.*)\) 0.0/\1 8.0/' *_io_constraints.tcl
#sed -i 's/\(set ivar(conman,jitter,lfclk_1g_pclk,lfclk_2g_pclk,r2.*)\) 0.0/\1 8.0/' *_io_constraints.tcl
#sed -i 's/\(set ivar(conman,jitter,lfclk_1g_pclk,lsclk_pclk,r2.*)\) 0.0/\1 8.0/' *_io_constraints.tcl
#sed -i 's/\(set ivar(conman,jitter,lfclk_2g_mio,lfclk_1g_mio,r2.*)\) 0.0/\1 8.0/' *_io_constraints.tcl
#sed -i 's/\(set ivar(conman,jitter,lfclk_2g_mio,lfclk_2g_mio,r2.*)\) 0.0/\1 8.0/' *_io_constraints.tcl
#sed -i 's/\(set ivar(conman,jitter,lfclk_2g_pclk,lfclk_1g_pclk,r2.*)\) 0.0/\1 8.0/' *_io_constraints.tcl
#sed -i 's/\(set ivar(conman,jitter,lfclk_2g_pclk,lfclk_2g_pclk,r2.*)\) 0.0/\1 8.0/' *_io_constraints.tcl
#sed -i 's/\(set ivar(conman,jitter,lsclk250_mio,lfclk_1g_mio,r2.*)\) 0.0/\1 8.0/' *_io_constraints.tcl
#sed -i 's/\(set ivar(conman,jitter,lsclk250_mio,lsclk250_mio,r2.*)\) 0.0/\1 8.0/' *_io_constraints.tcl
#sed -i 's/\(set ivar(conman,jitter,lsclk_mio,lfclk_1g_mio,r2.*)\) 0.0/\1 8.0/' *_io_constraints.tcl
#sed -i 's/\(set ivar(conman,jitter,lsclk_mio,lsclk_mio,r2.*)\) 0.0/\1 8.0/' *_io_constraints.tcl
#sed -i 's/\(set ivar(conman,jitter,lsclk_pclk,lfclk_1g_pclk,r2.*)\) 0.0/\1 8.0/' *_io_constraints.tcl
#sed -i 's/\(set ivar(conman,jitter,lsclk_pclk,lsclk_pclk,r2.*)\) 0.0/\1 8.0/' *_io_constraints.tcl

sed -i 's/\(set ivar(conman,jitter,pmtclk,pmtclk,r2.*)\) 0.0/\1 50.0/' *_io_constraints.tcl
#policy update is always phase path
sed -i 's/\(set ivar(conman,jitter,policy_update,policy_update,r2.*)\) 0.0/\1 140.0/' *_io_constraints.tcl


sed -i 's/\(set ivar(conman,jitter,tclk_d2d.*,tclk_d2d.*,.2.*)\) 0.0/\1 140.0/' *_io_constraints.tcl
#sed -i 's/\(set ivar(conman,jitter,tclk_d2d.*,tclk_d2d.*,r2.*)\) 0.0/\1 4432.0/' *_io_constraints.tcl


sed -i 's/\(set ivar(conman,jitter,tclk,tclk,r2.*)\) 0.0/\1 554.0/' *_io_constraints.tcl
#sed -i 's/\(set ivar(conman,jitter,tclk,tclk,f2.*)\) 0.0/\1 532.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,lcpclk,tclk,r2.*)\) 0.0/\1 554.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,lcpclk,tclk,f2.*)\) 0.0/\1 532.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,tclk,lcpclk,r2.*)\) 0.0/\1 554.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,tclk,lcpclk,f2.*)\) 0.0/\1 532.0/' *_io_constraints.tcl
sed -i 's/set ivar(conman,jitter,tclk,tclk,f2f) 0.0/set ivar(conman,jitter,tclk,tclk,f2f) 554.0/' *_io_constraints.tcl
sed -i 's/set ivar(conman,jitter,tclk,tclk,f2r) 0.0/set ivar(conman,jitter,tclk,tclk,f2r) 532.0/' *_io_constraints.tcl


sed -i 's/\(set ivar(conman,jitter,uclk_io,uclk_io,r2.*)\) 0.0/\1 24.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,uclk_mem,uclk_mem,r2.*)\) 0.0/\1 24.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,uclk_mem,uclk_mem,f2.*)\) 0.0/\1 30.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,uhclk_mem,u.*clk_mem,r2.*)\) 0.0/\1 24.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,uqclk_io,uqclk_io,r2.*)\) 0.0/\1 24.0/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,uqclk_mem,uqclk_mem,r2.*)\) 0.0/\1 24.0/' *_io_constraints.tcl

sed -i 's/\(set ivar(conman,jitter,visa_serstb,visa_serstb,r2.*)\) 0.0/\1 140.0/' *_io_constraints.tcl
sed -i 's/set ivar(conman,jitter,visa_serstb,visa_serstb,f2r) 0.0/set ivar(conman,jitter,visa_serstb,visa_serstb,f2r) 124.0/' *_io_constraints.tcl


sed -i 's/\(set ivar(conman,jitter,visa_serstb_.*,visa_serstb_.*,.2.*)\) 0.0/\1 24.0/' *_io_constraints.tcl


sed -i 's/\(set ivar(conman,jitter,xtalclk,xtalclk,r2f)\) 0.0/\1 5568/' *_io_constraints.tcl
sed -i 's/\(set ivar(conman,jitter,xtalclk,xtalclk,r2.*)\) 0.0/\1 2218/' *_io_constraints.tcl
sed -i 's/set ivar(conman,jitter,xtalclk,xtalclk,f2r) 0.0/set ivar(conman,jitter,xtalclk,xtalclk,f2r) 5568/' *_io_constraints.tcl
sed -i 's/set ivar(conman,jitter,xtalclk,xtalclk,f2f) 0.0/set ivar(conman,jitter,xtalclk,xtalclk,f2r) 2218/' *_io_constraints.tcl

sed -i 's/set ivar(conman,jitter,croclk,croclk,f2r) 0.0/set ivar(conman,jitter,croclk,croclk,f2r) 98.0/' *_io_constraints.tcl

sed -i 's/set ivar(conman,jitter,debug_capabilities_enabling,debug_capabilities_enabling,f2r) 0.0/set ivar(conman,jitter,debug_capabilities_enabling,debug_capabilities_enabling,f2r) 140.0/' *_io_constraints.tcl

sed -i 's/set ivar(conman,jitter,infraclk,infraclk,f2r) 0.0/set ivar(conman,jitter,infraclk,infraclk,f2r) 124.0/' *_io_constraints.tcl
sed -i 's/set ivar(conman,jitter,infraclk,infraclk_div\(.\),f2r) 0.0/set ivar(conman,jitter,infraclk,infraclk_div\1,f2r) 124.0/' *_io_constraints.tcl
sed -i 's/set ivar(conman,jitter,infraclk_div\(.\),infraclk,f2r) 0.0/set ivar(conman,jitter,infraclk_div\1,infraclk,f2r) 124.0/' *_io_constraints.tcl

sed -i 's/set ivar(conman,jitter,infraclk_div2,infraclk_div2,f2r) 0.0/set ivar(conman,jitter,infraclk_div2,infraclk_div2,f2r) 140.0/' *_io_constraints.tcl

sed -i 's/set ivar(conman,jitter,infraclk_div4,infraclk,f2r) 0.0/set ivar(conman,jitter,infraclk_div4,infraclk,f2r) 124.0/' *_io_constraints.tcl

sed -i 's/set ivar(conman,jitter,lcpclk,lcpclk,f2r) 0.0/set ivar(conman,jitter,lcpclk,lcpclk,f2r) 532.0/' *_io_constraints.tcl

#sed -i 's/set ivar(conman,jitter,lfclk_1g_mio,lfclk_1g_mio,f2r) 0.0/set ivar(conman,jitter,lfclk_1g_mio,lfclk_1g_mio,f2r) 8.0/' *_io_constraints.tcl
#sed -i 's/set ivar(conman,jitter,lfclk_2g_mio,lfclk_1g_mio,f2r) 0.0/set ivar(conman,jitter,lfclk_2g_mio,lfclk_1g_mio,f2r) 22.0/' *_io_constraints.tcl
#sed -i 's/set ivar(conman,jitter,lfclk_2g_mio,lfclk_2g_mio,f2r) 0.0/set ivar(conman,jitter,lfclk_2g_mio,lfclk_2g_mio,f2r) 22.0/' *_io_constraints.tcl
sed -i 's/set ivar(conman,jitter,policy_update,policy_update,f2r) 0.0/set ivar(conman,jitter,policy_update,policy_update,f2r) 140.0/' *_io_constraints.tcl


