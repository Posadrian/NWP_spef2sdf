 #HACK IOC
#1) the FT is 100ps
# sed -i 's/# Set default output configs/# Setting 100ps internal delay to TD FT signals\nif { [sizeof_collection [get_ports $nonclockports_in2  -quiet -filter "full_name=~*FEEDTHRU*"]] > 0 } {\n    set_input_delay -source_latency_included -network_latency_included -max -rise -clock ck_feedthru 0 [get_ports $nonclockports_in2 -quiet -filter "full_name=~*FEEDTHRU*"]\n    set_input_delay -source_latency_included -network_latency_included -max -fall -clock ck_feedthru 0 [get_ports $nonclockports_in2 -quiet -filter "full_name=~*FEEDTHRU*"]\n}\n\nif { [sizeof_collection [get_ports $nonclockports_out2 -quiet -filter "full_name=~*FEEDTHRU*"]] > 0 } {\n    set_output_delay -source_latency_included -network_latency_included -max -rise -clock ck_feedthru 9900.0 [get_ports $nonclockports_out2 -quiet -filter "full_name=~*FEEDTHRU*" ]\n    set_output_delay -source_latency_included -network_latency_included -max -fall -clock ck_feedthru 9900.0 [get_ports $nonclockports_out2 -quiet -filter "full_name=~*FEEDTHRU*" ]\n}\n\n\n# Set default output configs/' *_io_constraints.tcl 
 #sed -i 's/set_clock_uncertainty -from \[get_clocks ck_feedthru\] -to \[get_clocks ck_feedthru\] 0/set_clock_uncertainty -from [get_clocks ck_feedthru] -to [get_clocks ck_feedthru] 200/' *_io_constraints.tcl
 sed -i 's/# Set default output configs/# Setting 100ps internal delay to TD FT signals\nif { [sizeof_collection [get_ports $nonclockports_in2  -quiet -filter "full_name=~*FEEDTHRU*"]] > 0 } {\n    set_input_delay -source_latency_included -network_latency_included -max -rise -clock ck_feedthru 0 [get_ports $nonclockports_in2 -quiet -filter "full_name=~*FEEDTHRU*"]\n    set_input_delay -source_latency_included -network_latency_included -max -fall -clock ck_feedthru 0 [get_ports $nonclockports_in2 -quiet -filter "full_name=~*FEEDTHRU*"]\n}\n\nif { [sizeof_collection [get_ports $nonclockports_out2 -quiet -filter "full_name=~*FEEDTHRU*"]] > 0 } {\n    set_output_delay -source_latency_included -network_latency_included -max -rise -clock ck_feedthru 9900.0 [get_ports $nonclockports_out2 -quiet -filter "full_name=~*FEEDTHRU*" ]\n    set_output_delay -source_latency_included -network_latency_included -max -fall -clock ck_feedthru 9900.0 [get_ports $nonclockports_out2 -quiet -filter "full_name=~*FEEDTHRU*" ]\n}\n\n\n# Setting pmtclk on XX inout signals \nif { [sizeof_collection [get_ports *xx*  -quiet -nocase -filter "direction==inout"]] > 0 } {\n    set_input_delay -add_delay -source_latency_included -network_latency_included -max -rise -clock pmtclk 1000.0 [get_ports *xx* -quiet -nocase -filter "direction==inout"]\n    set_input_delay -add_delay -source_latency_included -network_latency_included -max -fall -clock pmtclk 1000.0 [get_ports *xx* -quiet -nocase -filter "direction==inout"]\n    set_output_delay -add_delay -source_latency_included -network_latency_included -max -rise -clock pmtclk 1000.0 [get_ports *xx* -quiet -nocase -filter "direction==inout" ]\n    set_output_delay -add_delay -source_latency_included -network_latency_included -max -fall -clock pmtclk 1000.0 [get_ports *xx* -quiet -nocase -filter "direction==inout" ]\n}\n\n\# Set default output configs/' *_io_constraints.tcl 

#2 Hard coded hack
 
 sed -i 's/\(put_delay.* \)\(dficlk_ddr\) \(\-*[0-9]\+\.*[0-9]* \)/\1\2 [expr \3 - $ivar(conman,uncert,\2,\2,r2) - $ivar(conman,jitter,\2,\2,r2)] /' *_io_constraints.tcl 
 sed -i 's/\(put_delay.* \)\(lfclk_[a-z0-9_]*\) \(\-*[0-9]\+\.*[0-9]* \)/\1\2 [expr \3 - $ivar(conman,uncert,\2,\2,r2) - $ivar(conman,jitter,\2,\2,r2)] /' *_io_constraints.tcl 
 sed -i 's/\(put_delay.* \)\(uclk_[a-z]*\) \(\-*[0-9]\+\.*[0-9]* \)/\1\2 [expr \3 - $ivar(conman,uncert,\2,\2,r2) - $ivar(conman,jitter,\2,\2,r2)] /' *_io_constraints.tcl

  #2) order in IOC is sourced , latency and uncertainty is not sourced
 #sed -i 's/\( *set ideal_latency \)/\10\n\1/' *_io_constraints.tcl
 #sed -i 's/if {$headerIndex == -1}/if {\![info exists headerIndex] || $headerIndex == -1}/' *_io_constraints.tcl

 #3) Check for set_max_delay
# grep "set_max_delay" *_io_constraints.tcl

 #4) Clock Latency hack for new clock
   #g -h 'set_clock_latency 0' *_io_constraints.tcl | sort -u

 #5)
#DFI CLK

#sed -i 's/\(^ *set_.*put_delay.*-clock \)dficlk\(.*\)/\1dficlk\2\nif {[get_clocks -quiet dficlk_mcr] ne ""} {\1dficlk_mcr\2}\nif {[get_clocks -quiet dficlk_ddr] ne ""} {\1dficlk_ddr\2 -add_delay}/' *_io_constraints.tcl 
#sed -i 's/\(^ *set_.*put_delay.*-clock \)mcclk\(.*\)/\1mcclk\2\nif {[get_clocks -quiet mcclk_mcr] ne ""} {\1mcclk_mcr\2}\nif {[get_clocks -quiet mcclk_ddr] ne ""} {\1mcclk_ddr\2 -add_delay}/' *_io_constraints.tcl 
#sed -i 's/\(^ *set_.*put_delay.*-clock \)mctrkrclk\(.*\)/\1mctrkrclk\2\nif {[get_clocks -quiet mcclk_mcr] ne ""} {\1mctrkrclk_mcr\2}\nif {[get_clocks -quiet mcclk_ddr] ne ""} {\1mctrkrclk_ddr\2 -add_delay}/' *_io_constraints.tcl 


sed -i 's/_ddr\] ne ""/_*] ne ""/' *_io_constraints.tcl
sed -i 's/\(get_clocks [a-z]*_\)ddr\]/\1*]/g' *_io_constraints.tcl

sed -i 's/\(^ *set_.*put_delay.*-clock \)dficlk_ddr\(.*\)/\1dficlk_ddr\2\nif {[get_clocks -quiet dficlk_mcr] ne ""} {\1dficlk_mcr\2 -add_delay }\n/' *_io_constraints.tcl 
sed -i 's/\(^ *set_.*put_delay.*-clock \)mcclk_ddr\(.*\)/\1mcclk_ddr\2\nif {[get_clocks -quiet mcclk_mcr] ne ""} {\1mcclk_mcr\2 -add_delay}\n/' *_io_constraints.tcl 
sed -i 's/\(^ *set_.*put_delay.*-clock \)mctrkrclk_ddr\(.*\)/\1mctrkrclk_ddr\2\nif {[get_clocks -quiet mcclk_mcr] ne ""} {\1mctrkrclk_mcr\2 -add_delay}\n/' *_io_constraints.tcl 

#sed -i 's/\(^ *set_.*put_delay.*-clock \)dficlk\(.*\)/\1dficlk\2\nif {[get_clocks -quiet dficlk_mcr] ne ""} {\1dficlk_mcr\2}/' *_io_constraints.tcl 

sed -i 's/if { \[get_clocks -quiet mcclk_ddr\] eq \"\" } {/if { [get_clocks -quiet mcclk_mcr] eq "" } {\n  set specPeriod 1248.0\n  create_clock -name mcclk_mcr -period $specPeriod\n  set_clock_latency -source 0.0 mcclk_mcr\n  set_clock_latency 0 mcclk_mcr\n}\n\n\nif { [get_clocks -quiet mcclk_ddr] eq "" } {/' *_io_constraints.tcl
sed -i 's/if { \[get_clocks -quiet dficlk_ddr\] eq \"\" } {/if { [get_clocks -quiet dficlk_mcr] eq "" } {\n  set specPeriod 1248.0\n  create_clock -name dficlk_mcr -period $specPeriod\n  set_clock_latency -source 0.0 dficlk_mcr\n  set_clock_latency 0 dficlk_mcr\n}\n\n\nif { [get_clocks -quiet dficlk_ddr] eq "" } {/' *_io_constraints.tcl 
sed -i 's/if { \[get_clocks -quiet mctrkrclk_ddr\] eq \"\" } {/if { [get_clocks -quiet mctrkrclk_mcr] eq "" } {\n  set specPeriod 1248.0\n  create_clock -name mctrkrclk_mcr -period $specPeriod\n  set_clock_latency -source 0.0 mctrkrclk_mcr\n  set_clock_latency 0 mctrkrclk_mcr\n}\n\n\nif { [get_clocks -quiet mctrkrclk_ddr] eq "" } {/' *_io_constraints.tcl


#6
sed -i 's/ g1i/ g1m/g' parhwrsfuse_io_constraints.tcl

