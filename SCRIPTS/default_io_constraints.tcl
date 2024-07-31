set nonclockports_in [all_inputs]
set nonclockports_out [all_outputs]
set clockports [get_ports * -filter is_clock_used_as_clock==true]
set clockinports [get_ports * -filter "is_clock_used_as_clock==true&&direction==in"]
set clockoutports [get_ports * -filter "is_clock_used_as_clock==true&&direction==out"]

# Remove clock ports from the collections
foreach_in_collection i [get_ports $clockports] {
  set nonclockports_in [remove_from_collection $nonclockports_in [get_ports -quiet [get_object_name $i]]]
  set nonclockports_out [remove_from_collection $nonclockports_out [get_ports -quiet [get_object_name $i]]]
}
set nonclockports_in2 [remove_from_collection $nonclockports_in [get_ports -quiet *spine* -filter "direction==in"]]
set nonclockports_out2 [remove_from_collection $nonclockports_out [get_ports -quiet *spine* -filter "direction==out"]]

# Set default input configs
if { [sizeof_collection $nonclockports_in2] > 0 } {
  set_driving_cell  -lib_cell g1ibfnb00ab3n12x5 -input_transition_rise 50.0 -input_transition_fall 50.0 [get_ports $nonclockports_in2]

}
if { [sizeof_collection $clockinports] > 0 } {
  set_driving_cell -max  -lib_cell g1icbf000ab3n12x5 -input_transition_rise 35.0 -input_transition_fall 35.0 [get_ports $clockinports]
  set_driving_cell -min  -lib_cell g1icbf000ab3n12x5 -input_transition_rise 30.0 -input_transition_fall 30.0 [get_ports $clockinports]

}

# SPEC for all ports
if { [get_clocks -quiet pmtclk] eq "" } {
   create_clock -name pmtclk -period 10000.0 -wave {0 5000.0}
   set_clock_latency -source 0 pmtclk
   set_clock_latency 0 pmtclk
}

#if { [sizeof_collection $nonclockports_in2] > 0 } {
#    set_input_delay -source_latency_included -network_latency_included -max -rise -clock pmtclk 1000 [get_ports $nonclockports_in2 -quiet ]
#    set_input_delay -source_latency_included -network_latency_included -max -fall -clock pmtclk 1000 [get_ports $nonclockports_in2 -quiet ]
#
#}
#if { [sizeof_collection $clockinports] > 0 } {
#    set_output_delay -source_latency_included -network_latency_included -max -rise -clock pmtclk 1000.0 [get_ports $nonclockports_out2 -quiet ]
#    set_output_delay -source_latency_included -network_latency_included -max -fall -clock pmtclk 1000.0 [get_ports $nonclockports_out2 -quiet ]
#
#}


# Create the feedthrough clock if it doesn't exist and set_false_path to all other clocks since the feedthrough clock may not be configured in the global_cross_clk_group file
if { [get_clocks -quiet ck_feedthru] eq "" } {
   create_clock -name ck_feedthru -period 10000.0 -wave {0 5000.0}
   set_clock_latency -source 0 ck_feedthru
   set_clock_latency 0 ck_feedthru
   set_clock_uncertainty -from [get_clocks ck_feedthru] -to [get_clocks ck_feedthru] 0
   set_false_path -from [get_clocks ck_feedthru] -to [get_clocks * -filter "full_name!=ck_feedthru"]
   set_false_path -from [get_clocks * -filter "full_name!=ck_feedthru"] -to [get_clocks ck_feedthru] 
}

puts "Setting ck_feedthru clock async to all other clocks\n"
set_clock_groups -name ck_feedthru -comment "set ck_feedthru clock async to everything else" -asynchronous -group [get_clocks ck_feedthru]

# Setting 100ps internal delay to TD FT signals
if { [sizeof_collection [get_ports $nonclockports_in2 -quiet -filter "full_name=~*FEEDTHRU*"]] > 0 } {
    set_input_delay -source_latency_included -network_latency_included -max -rise -clock ck_feedthru 0 [get_ports $nonclockports_in2 -quiet -filter "full_name=~*FEEDTHRU*"]
    set_input_delay -source_latency_included -network_latency_included -max -fall -clock ck_feedthru 0 [get_ports $nonclockports_in2 -quiet -filter "full_name=~*FEEDTHRU*"]
}

if { [sizeof_collection [get_ports $nonclockports_out2 -quiet -filter "full_name=~*FEEDTHRU*"]] > 0 } {
    set_output_delay -source_latency_included -network_latency_included -max -rise -clock ck_feedthru 9900.0 [get_ports $nonclockports_out2 -quiet -filter "full_name=~*FEEDTHRU*" ]
    set_output_delay -source_latency_included -network_latency_included -max -fall -clock ck_feedthru 9900.0 [get_ports $nonclockports_out2 -quiet -filter "full_name=~*FEEDTHRU*" ]
}


# Set default output configs
if { [sizeof_collection $nonclockports_out2] > 0 } {
  set_load -pin_load -max 20.0 [get_ports $nonclockports_out2]
  set_load -pin_load -min 0.1 [get_ports $nonclockports_out2]
}
if { [sizeof_collection $clockoutports] > 0 } {
  set_load -pin_load -max 30.0 [get_ports $clockoutports]
  set_load -pin_load -min 0.1 [get_ports $clockoutports]
}

# Set max transition and max cap to guide construction, but dont set in primetime so caliber doesnt use these settings as overrides
if { $::synopsys_program_name == "pt_shell" } {
   puts "Not overriding the output max transition in primetime"
   puts "Not overriding the output max capacitance in primetime"
} else {
   if { [sizeof_collection $nonclockports_out2] > 0 } {
     set_max_transition 25.0 [get_ports $nonclockports_out2]
   }
   if { [sizeof_collection $nonclockports_in2] > 0 } {
     set_max_capacitance 20.0 [get_ports $nonclockports_in2]
   }
}


