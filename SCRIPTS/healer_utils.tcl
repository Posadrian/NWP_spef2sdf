
#kdgajab: CTH2 version of healer_utils.tcl (migrated from HDK sd_build2)
namespace eval ::healer {
    namespace export *
}

#-------------------------------------------------------------------
# __start
# __author: ksankar, kdgajab 
# __description: Check for impossible constraints on ports and fix them   
# __end
#-------------------------------------------------------------------
proc ::healer::fix_impossible_io_constraints {args} {

    parse_proc_arguments -arg $args arg   

    global ivar
    set del [get_app_option_value -name time.delay_calculation_style]
    set cap  [get_app_option_value -name time.high_fanout_net_pin_capacitance]
    set thresh [get_app_option_value -name time.high_fanout_net_threshold]
    set_app_options -list {time.delay_calculation_style zero_interconnect}
    set_app_options -list {time.high_fanout_net_pin_capacitance 0pF}
    set_app_options -list {time.high_fanout_net_threshold 50}

    set pass 0
    set healer_name "fix_impossible_io_constraints"
    #Set currents
    set block_name [get_attribute -quiet [current_block] name]
    set start_time [clock seconds]
    #PV 23WW19
    #set curr_scen [get_object_name [index_collection [get_scenarios -quiet] 0]]
    set curr_scen [get_object_name [current_scenario]]
    #populate fields for violations report

    set rptfields {Parent_block port_name}
    set errmsgs [list]
    set formatstring "20 100"

    set apply_healer 0
    if { [info exists ivar(healers,apply_healers)] && $ivar(healers,apply_healers) == 1} {
        set apply_healer 1
    }  
    #Start actual code
    set cmd ""
    set impossible_constraints 0
    
    #Performing explicit update_timing to enable querying the max_slack attribute on the port
    update_timing
    foreach_in_collection input_port [get_ports -quiet -filter "port_type==signal && worst_max_slack<0.00 && direction == in && is_net_driver==true && undefined(clocks)"] {
        set input_port_name [get_attribute -quiet $input_port name]
        set result [::healer::fix_impossible_constraint_on_port $input_port_name] 
        if {$result ne ""} {
            incr impossible_constraints
            append cmd $result
            set errmsg "{$block_name } {[get_attribute $input_port name]}"
            lappend errmsgs $errmsg
            incr pass 1
        }
    }    
    foreach_in_collection output_port [get_ports -quiet -filter "port_type==signal && worst_max_slack<0.00 && direction == out && is_net_load==true && undefined(clocks)"] {
        set output_port_name [get_attribute -quiet $output_port name]
        set result [::healer::fix_impossible_constraint_on_port $output_port_name] 
        if {$result ne ""} {
            incr impossible_constraints
            append cmd $result
            set errmsg "{$block_name } {[get_attribute $output_port name]}"
            lappend errmsgs $errmsg
            incr pass 1
        }
    }
    if {$cmd ne ""} { 
        echo "Number of ports with impossible constraints: $impossible_constraints"
        #print_info "Following fixes are being applied: \n$cmd"
        if {$apply_healer == 1} {
            if {[catch {eval $cmd}]} {
                echo "Error running command $cmd"
            }    
        }
    }

    set end_time [clock seconds]
    #End actual code
    if {$pass==0} {
        echo "$block_name: All clean: No issues to fix in $healer_name"
        set runtime [expr $end_time - $start_time]
	set runtime_converted [iproc_convert_seconds $runtime] 
        echo "Block (${block_name}) healer (${healer_name}) - RUNTIME: $runtime_converted"
    } else {
        #write violations report
        set dir $ivar(rpt_dir)/${block_name}/
        if {![file exists $dir]} {
            file mkdir $dir
        }    

        #report dump 
	set len [llength $rptfields]
	set input_format $formatstring
	set formatstr [list]
        for {set i 0} {$i<$len} {incr i} {
            append formatstr %[lindex $input_format $i]s
        }
        
	    set fcmd "format {$formatstr} [split $rptfields]"
        set rptfile $ivar(rpt_dir)/${block_name}/${block_name}.${healer_name}.${curr_scen}.rpt 
        set FP [open $rptfile "w"]
	    puts $FP "[eval $fcmd]"
        foreach errmsg $errmsgs {
		    set fcmd "format {$formatstr} [lsearch -inline -all $errmsg *] "
		puts $FP [eval $fcmd]
	}
	close $FP

        set out [open $ivar(rpt_dir)/${block_name}/${healer_name}.${curr_scen}.cmd "w"]
        puts $out "$cmd"
        close $out
        puts "Generating output command file: $ivar(rpt_dir)/${block_name}/${healer_name}.${curr_scen}.cmd"

        set runtime [expr $end_time - $start_time]
        set runtime_converted [iproc_convert_seconds $runtime]
        echo "Block (${block_name}) healer (${healer_name}) - RUNTIME: $runtime_converted"

    }

    set_app_options -list "time.delay_calculation_style $del"
    set_app_options -list "time.high_fanout_net_pin_capacitance $cap"
    set_app_options -list "time.high_fanout_net_threshold $thresh"

    return $pass
    
}
define_proc_attributes ::healer::fix_impossible_io_constraints \
    -info "fix impossible io constraints" \
    -define_args {
    }

#-------------------------------------------------------------------
# __start
# __author: ksankar, kdgajab
# __description: For a given port check if each io_constraint on the
#                port is greater than 90% of clock_period. If so adjust
#                the constraint to 50% of clock period
# __end
#-------------------------------------------------------------------
proc ::healer::fix_impossible_constraint_on_port {args} {
    parse_proc_arguments -args $args arg

    global ivar	
    
    if {[info exists arg(port_name)] } {
        set name $arg(port_name)
    } else {
        echo "Port name not specified to check impossible constraint. Exiting."
        return ""
    }

    #Setting default impossible constraint check threshold to 90% of clock cycle
    set impossible_constraint_threshold 0.9
    if { [info exists ivar(healers,impossible_constraint_threshold)] && $ivar(healers,impossible_constraint_threshold) ne ""} {
        set impossible_constraint_threshold $ivar(healers,impossible_constraint_threshold)
    }
    if {$impossible_constraint_threshold > 1 || $impossible_constraint_threshold < 0} {
        echo "$ivar(healers,impossible_constraint_threshold) value out of range 0-1. Setting it to default value of 0.9"
        set impossible_constraint_threshold 0.9
    }

    #Setting default impossible constraint fix value to 50% of clock cycle
    set impossible_constraint_fix_value 0.5
    if { [info exists ivar(healers,impossible_constraint_fix_value)] && $ivar(healers,impossible_constraint_fix_value) ne ""} {
        set impossible_constraint_fix_value $ivar(healers,impossible_constraint_fix_value)
    }
    if {$impossible_constraint_fix_value > 1 || $impossible_constraint_fix_value < 0} {
        echo "$ivar(healers,impossible_constraint_fix_value) value out of range 0-1. Setting it to default value of 0.9"
        set impossible_constraint_fix_value 0.5
    }
    set port [get_ports -quiet $name]
    set direction [get_attribute -quiet $port direction]
    set cmd ""
    
    set max_slack [get_attribute -quiet $port max_slack]    
    if {$max_slack eq "" || $max_slack > 0} {
        return ""
    }
set scenario [current_scenario]
        current_scenario $scenario
        set constraints ""
        if {$direction == "in"} {
            set constraints [get_input_delays -of_objects $port]     
        } elseif {$direction == "out"} {
            set constraints [get_output_delays -of_objects $port]     
        }
        if {[sizeof_collection $constraints]==0} {
            echo "This port [get_attribute -quiet $port name] is unconstrained"
            return ""
        }    
        foreach_in_collection constraint $constraints {
            set related_clock [get_attribute -quiet $constraint clock_name]
            set max_rise [get_attribute -quiet $constraint max_rise]
            set clock_edge ""
            if {[get_attribute -quiet $constraint is_clock_fall]} {
                set clock_edge "-clock_fall"
            }

            set ref_diff ""
            #echo "[get_object_name $port] $related_clock"
            if {$direction eq "out"} {
            	set timing_path [get_timing_paths -through $port -to [get_clocks $related_clock]]
            	#set timing_path [get_timing_paths -through $port -to  $related_clock]

            } else {
            	set timing_path [get_timing_paths -from [get_clocks $related_clock] -through $port]
            	#set timing_path [get_timing_paths -from $related_clock -through $port]
            }
            if {[sizeof_collection $timing_path] == 0 || [get_attribute $timing_path slack] == INFINITY} {
            	continue
            }
            if {[get_attribute $timing_path startpoint_clock_open_edge_value] != "" && [get_attribute $timing_path endpoint_clock_close_edge_value] != ""} {
            	set open_edge_value [get_attribute $timing_path startpoint_clock_open_edge_value]
            	set close_edge_value [get_attribute $timing_path endpoint_clock_close_edge_value]
            	set ref_diff [expr $close_edge_value - $open_edge_value]
            } else {
            	set ref_diff [get_attribute $timing_path required]
            }

            if {$ref_diff ne "" && [string is double $ref_diff]} {
            	set period $ref_diff
            } else {
            	continue
            }
            if {$max_rise > [expr $impossible_constraint_threshold*$period]} {
            	if {$direction eq "in"} {
                    echo "Impossible constraint (constraint: $max_rise, clock_period: $period) on port $name. Adjusting to [expr $impossible_constraint_fix_value *100]% of clock"
                    append cmd "remove_input_delay $name -clock $related_clock $clock_edge;\n"
                    append cmd "set_input_delay -add_delay [expr $impossible_constraint_fix_value*$period] -clock $related_clock $name  $clock_edge;\n"
            	}
            	if {$direction eq "out"} {
                    echo "Impossible constraint (constraint: $max_rise, clock_period: $period) on port $name. Adjusting to [expr $impossible_constraint_fix_value *100]% of clock"
                    append cmd "remove_output_delay $name -clock $related_clock $clock_edge;\n"
                    append cmd "set_output_delay -add_delay [expr $impossible_constraint_fix_value*$period] -clock $related_clock $name $clock_edge;\n"
                }
            }
        
    }
    return $cmd
}
define_proc_attributes ::healer::fix_impossible_constraint_on_port \
     -info "Generate commands to fix impossible constraint on port" \
     -define_args {
         {port_name "Port name to check for impossible constraint" "port_name" string required}
     }


#-------------------------------------------------------------------
# __start
# __author: ksankar, kdgajab 
# __description: On the top FEED_THROUGH  port check if each io_constraint on the 
#                port is greater than 90% of clock_period. If so adjust
#                the constraint to 50% of clock period    
# __end
#-------------------------------------------------------------------
proc ::healer::fix_bad_feedthru_constraints {args} {
    parse_proc_arguments -args $args arg

    global ivar
    
    set pass 0
    set healer_name "fix_bad_feedthru_constraints"
    #Set currents
    set block_name [get_attribute -quiet [current_block] name]
    set start_time [clock seconds]   
    #set curr_scen [get_object_name [index_collection [get_scenarios -quiet] 0]]
    set curr_scen [get_object_name [current_scenario]]

    #populate fields for violations report
    set rptfields {Parent_block port_name}
    set errmsgs [list]
    set formatstring "20 100"   
    
    set apply_healer 0
    if { [info exists ivar(healers,apply_healers)] && $ivar(healers,apply_healers) == 1} {
        set apply_healer 1
    }    

    #Start actual code
    unset -nocomplain cmd
    unset -nocomplain paths
    unset -nocomplain delay_list
    
    #Setting default feedthru constraint margin to 20% of clock cycle
    set feedthru_constraint_margin 0.2
    if { [info exists ivar(healers,feedthru_constraint_margin)] && $ivar(healers,feedthru_constraint_margin) ne ""} {
        echo "Setting impossible constraint threshold to $ivar(healers,feedthru_constraint_margin)"
        set feedthru_constraint_margin $ivar(healers,feedthru_constraint_margin)
    }
    if {$feedthru_constraint_margin > 1 || $feedthru_constraint_margin < 0} {
        echo "$ivar(healers,feedthru_constraint_margin) value out of range 0-1. Setting it to default value of 0.2"
        set feedthru_constraint_margin 0.2
    }    
    
    #Setting default max_paths to 200000
    set max_paths 200000
    if { [info exists ivar(healers,max_paths)] && $ivar(healers,max_paths) ne ""} {
        echo "Setting max paths to $ivar(max_paths)"
        set max_paths $ivar(healers,max_paths)
    }
    if {$max_paths > 1000000 || $max_paths < 1} {
        echo "$ivar(healers,max_paths) value out of range 1-1000000. Setting it to default value of 200000"
        set max_paths 200000
    }    
    
    #Setting default nworst to 20
    set nworst 20
    if { [info exists ivar(healers,nworst)] && $ivar(healers,nworst) ne ""} {
        echo "Setting impossible constraint threshold to $ivar(healers,nworst)"
        set nworst $ivar(healers,nworst)
    }
    if {$nworst > 100 || $nworst < 1} {
        echo "$ivar(healers,nworst) value out of range 1-100. Setting it to default value of 20"
        set nworst 20
    }    
    set feedthru_path_group [get_attribute -quiet [get_path_groups *FEED*] name]
    if {$feedthru_path_group eq ""} {
        echo "FEEDTHRU path group does not exist. Exiting"
        return
    }    
    foreach_in_collection scenario [get_scenarios -quiet] {
        set paths [get_timing_paths -groups $feedthru_path_group -max_paths $max_paths -nworst $nworst -slack_lesser_than 0]
    }    
    set number_of_paths [sizeof_collection $paths]
    echo "-NUMBER OF BAD FEEDTHROUGH PATHS: $number_of_paths"
    foreach_in_collection path $paths {
        #Skip iteration if path is unconstrained. Happens only when report_unconstrained_paths app_option is turned-on
        if {[get_attribute $path slack] eq "INFINITY"} {
            continue
        }
        #Get delays
        set input_delay [lindex [lsort -decreasing [get_attribute -quiet $path input_delay]] 0]
        set output_delay [lindex [lsort -decreasing [get_attribute -quiet $path check_value]] 0]
        if {$input_delay eq ""} {
            echo "Input port [get_attribute -quiet [get_ports -quiet [get_attribute -quiet $path startpoint]] name] is unconstrained. Skipping."
            continue
        } elseif {$output_delay eq ""} {
            echo "Output port [get_attribute -quiet [get_ports -quiet [get_attribute -quiet $path endpoint]] name] is unconstrained. Skipping."
            continue
        }
        set total_delay [expr $input_delay + $output_delay]
        set input_clock_edge_type [get_attribute $path startpoint_clock_open_edge_type]
        set output_clock_edge_type [get_attribute $path endpoint_clock_open_edge_type]        

        #Set target width as difference between clock edge values
        set startpoint_clock_open_edge_value [get_attribute $path startpoint_clock_open_edge_value]
        set endpoint_clock_open_edge_value [get_attribute $path endpoint_clock_open_edge_value]
        set clock_width [expr (1-$feedthru_constraint_margin) * (${endpoint_clock_open_edge_value} - ${startpoint_clock_open_edge_value})]
        set diff [expr $total_delay - $clock_width]
        set startpoint [get_object_name [get_attribute $path startpoint]]
        set endpoint [get_object_name [get_attribute $path endpoint]]
        #Skip for paths with margin
        if {$diff < 0} {
            echo "No bad FEEDTHRU constraints for path from $startpoint to $endpoint. Skipping." 
            continue
        }
        #Check which delay is higher and adjust for delays based on that
        set input_flag 0
        echo "Trying to adjust external delays for path from $startpoint to $endpoint"
        #Check for input delay first and then output delay. This allows us to handle situations where the input delay has already been assigned and maybe lower.
        if {$input_delay > $output_delay} {
            set type input
            set port_name $startpoint
            set clk [get_object_name [get_attribute $path startpoint_clock]]
            set delay [expr $input_delay -$diff]
            set input_flag 1
            if {[info exists delay_list(${startpoint},${clk})] && ($delay > $delay_list(${startpoint},${clk})) } {
                set existing_delay $delay_list(${startpoint},${clk})
                iproc_msg -warning_ "Calculated delay for $startpoint $delay larger than delay already assigned against $clk $existing_delay in a previous iteration.Will try and adjust delay for $endpoint."
                set input_flag 0
            }
            #Keep track of delays assigned to port
            if {$input_flag==1} {
                set delay_list(${startpoint},${clk}) $delay
            }
            if {$delay < 0} {
                echo "Target margin assigned for input port $port_name is negative against output port $endpoint. Will try and adjust delay for $endpoint"
                set input_flag 0
            }
        }
        if {$input_flag==0} {
            set type output
            set port_name $endpoint
            set clk [get_object_name [get_attribute $path endpoint_clock]]
            set delay [expr $output_delay -$diff]
            #Check if delay already exists for endpoint against this clock
            if {[info exists delay_list(${endpoint},${clk})] && ($delay > $delay_list(${endpoint},${clk})) } {
                set existing_delay $delay_list(${endpoint},${clk})
                echo "Calculated delay for $endpoint $delay larger than delay already assigned against $clk $existing_delay in a previous iteration. Not possible to adjust delays for start-end pair ${startpoint}  -  ${endpoint}"
                continue
            }
            #Keep track of delays assigned to port
            set delay_list(${endpoint},${clk}) $delay
            if {$delay < 0.0} {
                echo "Target margin assigned for output port $port_name is negative against input port $startpoint. Not possible to adjust delays for start-end pair ${startpoint}-${endpoint}"
                continue
            }
            
        }
        echo "New $type delay for $port_name will be $delay"
        #Adjust delays based on calculations above
        if {($input_clock_edge_type eq "fall")||($output_clock_edge_type eq "fall")} {
            append cmd "remove_${type}_delay -clock \[get_clocks {$clk}\] \[get_ports {${port_name}} \] -clock_fall;\n"
            append cmd "set_${type}_delay -clock \[get_clocks {$clk}\]  -add_delay -max $delay \[get_ports {${port_name}}\] -clock_fall;\n"
        } else {
            append cmd "remove_${type}_delay -clock \[get_clocks {$clk}\] \[get_ports {${port_name}}\];\n"
            append cmd "set_${type}_delay -clock \[get_clocks {$clk}\]  -add_delay -max $delay \[get_ports {${port_name}}\];\n"
        }
        set errmsg "{$block_name } {$port_name}"
        lappend errmsgs $errmsg
        incr pass 1
    }    
    if {[info exists cmd]} {
        if {$apply_healer == 1} {
            if {[catch {eval $cmd}]} {
                echo "Error running command $cmd"
            }    
        }    
    }
    
    set end_time [clock seconds]	
    #End actual code
    if {$pass==0} {
        echo "$block_name: All clean: No issues to fix in $healer_name"
        set runtime [expr $end_time - $start_time]
        set runtime_converted [iproc_convert_seconds $runtime]
        echo "Block (${block_name}) healer (${healer_name}) - RUNTIME: $runtime_converted"
    } else {
        #write violations report
        set dir "$ivar(rpt_dir)/${block_name}/"
        if {![file exists $dir]} {
            file mkdir $dir
        }    

        #report dump
        set len [llength $rptfields]
        set input_format $formatstring
        set formatstr [list]
        for {set i 0} {$i<$len} {incr i} {
            append formatstr %[lindex $input_format $i]s
        }

        set fcmd "format {$formatstr} [split $rptfields]"
        set rptfile $ivar(rpt_dir)/${block_name}.${healer_name}.${curr_scen}.rpt
        set FP [open $rptfile "w"]
        puts $FP "#[eval $fcmd]"
        foreach errmsg $errmsgs {
                set fcmd "format {$formatstr} [lsearch -inline -all $errmsg *] "
                puts $FP [eval $fcmd]
        }
        close $FP

        set out [open $dir/${healer_name}.${curr_scen}.cmd "w"]
        puts $out "$cmd"
        close $out
        puts "Generating output command file: $dir/${healer_name}.${curr_scen}.cmd"

        set runtime [expr $end_time - $start_time]
        set runtime_converted [iproc_convert_seconds $runtime]
        echo "Block (${block_name}) healer (${healer_name}) - RUNTIME: $runtime_converted"
    }
    return $pass
}
define_proc_attributes ::healer::fix_bad_feedthru_constraints \
    -info "Fix bad feedthrough constraints" \
    -define_args {
        {-stage "Stage name" string string optional}
    }

#-------------------------------------------------------------------
# __start
# __author: ksankar, kdgajab 
# __description: Healer to fix unconstrained ports at top-level 
# __end
#------------------------------------------------------------------- 
proc ::healer::fix_unconstrained_ports { args } {
    parse_proc_arguments -args $args arg

    global ivar
    
    set pass 0
    set healer_name "fix_unconstrained_ports"
    #set curr_scen [get_object_name [index_collection [get_scenarios -quiet] 0]]
    set curr_scen [get_object_name [current_scenario]]

    set start_time [clock seconds]

    #Set currents
    set block_name [get_attribute -quiet [current_design] name]
    #populate fields for violations report
    set rptfields {Parent_block port_name}
    set errmsgs [list]
    set formatstring "20 100"
    
    #Start actual code
    unset -nocomplain cmd
    
#    #Setting default constraint value to 30% of clock cycle
#    set default_constraint_value 0.3
#    if { [info exists ivar(healers,default_constraint_value)] && $ivar(healers,default_constraint_value) ne ""} {
#        echo "Setting default constraint value to $ivar(healers,default_constraint_value)"
#        set default_constraint_value $ivar(healers,default_constraint_value)
#    }
#    if {$default_constraint_value > 1 || $default_constraint_value < 0} {
#        echo "$ivar(healers,default_constraint_value) value out of range 0-1. Setting it to default value of 0.3"
#        set default_constraint_value 0.3
#    }    

    #Setting default input constraint value to 30% of clock cycle
    set default_ip_constraint_value 0.3

    #Setting default constraint value to 30% of clock cycle
    set default_op_constraint_value 0.3


    if { [info exists ivar(healers,default_constraint_value)] && $ivar(healers,default_constraint_value) ne ""} {
        if { ![info exists ivar(healers,default_ip_constraint_value)] } {
            echo "Setting default input constraint value to $ivar(healers,default_constraint_value)"
            set default_ip_constraint_value $ivar(healers,default_constraint_value)
        }
        if { ![info exists ivar(healers,default_op_constraint_value)] } {
            echo "Setting default output constraint value to $ivar(healers,default_constraint_value)"
            set default_op_constraint_value $ivar(healers,default_constraint_value)
        }

    }    



    if { [info exists ivar(healers,default_ip_constraint_value)] && $ivar(healers,default_ip_constraint_value) ne ""} {
        echo "Setting default input constraint value to $ivar(healers,default_ip_constraint_value)"
        set default_ip_constraint_value $ivar(healers,default_ip_constraint_value)
    }
    if {$default_ip_constraint_value > 1 || $default_ip_constraint_value < 0} {
        echo "$ivar(healers,default_ip_constraint_value) value out of range 0-1. Setting it to default value of 0.3"
        set default_ip_constraint_value 0.3
    }    

    
    if { [info exists ivar(healers,default_op_constraint_value)] && $ivar(healers,default_op_constraint_value) ne ""} {
        echo "Setting default output constraint value to $ivar(healers,default_op_constraint_value)"
        set default_op_constraint_value $ivar(healers,default_op_constraint_value)
    }
    if {$default_op_constraint_value > 1 || $default_op_constraint_value < 0} {
        echo "$ivar(healers,default_op_constraint_value) value out of range 0-1. Setting it to default value of 0.3"
        set default_op_constraint_value 0.3
    }    

    #Fetching the ports that user would like to exclude from running healer
    set exclude_ports ""
    if {[sizeof_collection [get_ports -quiet $ivar(healers,exclude_ports)]] > 0} {
        echo "Fetching the ports that user would like to exclude from running healer"
        set exclude_ports [get_ports -quiet $ivar(healers,exclude_ports)]
    }

    #Setting functional clocks to default set of functional clocks
    set functional_clocks "uclk* x*clk qclk* d*clk* hclk* policy_update tclk stfclk"
    if { [info exists ivar(healers,functional_clocks)] && $ivar(healers,functional_clocks) ne ""} {
        echo "Setting functional clocks to $ivar(healers,functional_clocks)"
        set functional_clocks $ivar(healers,functional_clocks)
    }
    if {[sizeof_collection [get_clocks -quiet $functional_clocks]] == 0} {
        echo "$ivar(healers,functional_clocks) does not have any valid clocks. Setting it to default value of list of clocks: uclk* x*clk qclk* d*clk* hclk* policy_update"
        set functional_clocks "uclk* x*clk qclk* d*clk* hclk* policy_update tclk stfclk"
    }    
    
    set apply_healer 0
    if { [info exists ivar(healers,apply_healers)] && $ivar(healers,apply_healers) == 1} {
        set apply_healer 1
    }

    # Find unconstrained ports
    set unconstrained_ports ""
    set unc_ports ""
    set other_ports ""
    foreach_in_collection port [get_ports -quiet -filter "(direction==in || direction==out) && port_type==signal"] {
        set clocks_on_port [get_attribute -quiet $port clocks]
        #Making sure no port with clocks stamped on them gets a default constraint
        if {[sizeof_collection [get_clocks -quiet $clocks_on_port]]==0} {
            # Find the direction of the ports
            if {([get_attribute $port direction] eq "in" &&[sizeof_collection [get_input_delays -of_objects [get_ports $port]]] == 0) || \
                     ([get_attribute $port direction] eq "out" &&[sizeof_collection [get_output_delays -of_objects [get_ports $port]]] == 0)} {
                append_to_collection unc_ports $port
            } else {
                append_to_collection other_ports $port
            }
        }
    }
    
    # If no unconstrained ports found, do nothing
    if {[sizeof_collection $unc_ports] == 0} {
        echo "No unconstrained ports in design"
        set end_time [clock seconds]
        set runtime [expr $end_time - $start_time]
        set runtime_converted [iproc_convert_seconds $runtime]
        echo "Block (${block_name}) healer (${healer_name}) - RUNTIME: $runtime_converted"        
        return 1
    }
    
    set unconstrained_ports [remove_from_collection $unc_ports $exclude_ports]
    
    echo "Number of unconstrained ports ([sizeof_collection $unconstrained_ports])"
    foreach_in_collection port $unconstrained_ports {
        echo "Port ([get_attribute -quiet $port name]) is unconstrained"
    }
    # Build a map for clock pin -> clock 
    array unset clock_map
    foreach_in_collection clock_pin [filter_collection [get_pins -of_objects [all_registers ]] defined(clocks)] {
        set clock_pin_name [get_object_name $clock_pin]
        set found_clock [get_object_name [get_attribute [get_pins $clock_pin_name] clocks]]
        append clock_map($clock_pin_name) "$found_clock"
    }
    set cmd ""
    foreach_in_collection port [get_ports $unconstrained_ports -filter "direction==out"] {
      	set port_name [get_attribute -quiet $port name]
        set pins [get_pins -quiet -of_objects [all_fanin -to $port -startpoints_only -flat -only_cells -quiet]]
        set flag 1
        set clocks_to_use ""
        foreach_in_collection pin $pins {
            set pin_name [get_attribute $pin full_name]
            if {[info exists clock_map($pin_name)]} {
                foreach_in_collection clock [get_clocks -quiet $clock_map($pin_name)] {
                    if {[sizeof_collection [get_clocks -quiet [remove_from_collection $clocks_to_use [get_attribute -quiet $clock master_clock] -intersect]]]!=0} {
                        echo "Fanin/fanout clocks have both master and generated clocks. Excluding the generated clock for constraint creation to avoid impossible constraints"
                        continue
                    }    
                    set func_clocks [get_clocks -quiet $functional_clocks]
                    if {[sizeof_collection $func_clocks]>0} {
                        append_to_collection clocks_to_use [remove_from_collection $func_clocks $clock -intersect]
                    } else {
                        append_to_collection clocks_to_use $clock
                    }    
                }
            }
        }    
        if {[sizeof_collection [get_clocks -quiet $clocks_to_use]]>0} {
            set clocks_to_use_list [lsort -unique [get_attribute -quiet $clocks_to_use name]]
            foreach clock_to_use $clocks_to_use_list {
                set default_delay [expr [get_attribute -quiet [get_clocks -quiet $clock_to_use] period]*$default_op_constraint_value]
                echo "Setting default constraint of ($default_delay) for Output port ($port_name) with clock ($clock_to_use)"	
                append cmd "if { \[sizeof_collection \[get_ports -quiet $port_name\]\] > 0 } {\n"
                append cmd "    set_output_delay $default_delay -add_delay -clock $clock_to_use $port_name;\n"
                append cmd "}\n"
                set errmsg "{$port_name}"
                lappend errmsgs $errmsg
                incr pass 1
                set flag 0
            }
        }   
        #if {$flag} {
	    #    set default_clock $ivar(healers,default_constraint_clock)
	    #    #set default_clock [lindex [get_attribute [get_clocks -filter "period==[lindex [lsort [get_attribute [get_clocks ] period]] end]"] full_name] 0]
        #    echo "No valid clock found to attach default constraint for output port ($port_name). Using $default_clock."
        #    set default_delay [expr [get_attribute -quiet [get_clocks -quiet $default_clock] period]*$default_constraint_value]
	    #    #set default_delay [expr [lindex [get_attribute -quiet [get_clocks -quiet $default_clock] period] 0]*$default_constraint_value]
        #    append cmd "if { \[sizeof_collection \[get_ports -quiet $port_name\]\] > 0 } {\n"
        #    append cmd "    set_output_delay $default_delay -add_delay -clock $default_clock $port_name;\n"
        #    append cmd "}\n"
        #    set errmsg "{$port_name}"
        #    lappend errmsgs $errmsg
        #    incr pass 1
        #    set flag 0
        #}
    }
    foreach_in_collection port [get_ports $unconstrained_ports -filter "direction==in"] {
      	set port_name [get_attribute -quiet $port name]
        set pins [get_pins -quiet -of_objects [all_fanout -from $port_name -endpoints_only -flat -only_cells -quiet]]
        set flag 1
        set clocks_to_use ""
        foreach_in_collection pin $pins {
            set pin_name [get_attribute $pin full_name]
            if {[info exists clock_map($pin_name)]} {
                foreach_in_collection clock [get_clocks -quiet $clock_map($pin_name)] {
                    if {[sizeof_collection [get_clocks -quiet [remove_from_collection $clocks_to_use [get_attribute -quiet $clock master_clock] -intersect]]]!=0} {
                        echo "Fanin/fanout clocks have both master and generated clocks. Excluding the generated clock for constraint creation to avoid impossible constraints"
                        continue
                    }    
                    set func_clocks [get_clocks -quiet $functional_clocks]
                    if {[sizeof_collection $func_clocks]>0} {
                        append_to_collection clocks_to_use [remove_from_collection $func_clocks $clock -intersect]
                    } else {
                        append_to_collection clocks_to_use $clock
                    }    
                }
            }
        }    
        if {[sizeof_collection [get_clocks -quiet $clocks_to_use]]>0} {
            set clocks_to_use_list [lsort -unique [get_attribute -quiet $clocks_to_use name]]
            foreach clock_to_use $clocks_to_use_list {
                set default_delay [expr [get_attribute -quiet [get_clocks -quiet $clock_to_use] period]*$default_ip_constraint_value]
                echo "Setting default constraint of ($default_delay) for Input port ($port_name) with clock ($clock_to_use)"	
                append cmd "if { \[sizeof_collection \[get_ports -quiet $port_name\]\] > 0 } {\n"
                append cmd "    set_input_delay $default_delay -add_delay -clock $clock_to_use $port_name;\n"
                append cmd "}\n"
                set errmsg "{$port_name}"
                lappend errmsgs $errmsg
                incr pass 1
                set flag 0
            }
        }
        
        #if {$flag} {
	    #set default_clock $ivar(healers,default_constraint_clock)
	    ##set default_clock [lindex [get_attribute [get_clocks -filter "period==[lindex [lsort [get_attribute [get_clocks ] period]] end]"] full_name] 0]
        #    echo "No valid clock found to attach default constraint for Input port ($port_name). Using $default_clock."
        #    set default_delay [expr [get_attribute -quiet [get_clocks -quiet $default_clock] period]*$default_constraint_value]
        #    #set default_delay [expr [lindex [get_attribute -quiet [get_clocks -quiet $default_clock] period] 0]*$default_constraint_value]
	    #
        #    append cmd "if { \[sizeof_collection \[get_ports -quiet $port_name\]\] > 0 } {\n"
        #    append cmd "    set_input_delay $default_delay -add_delay -clock $default_clock $port_name;\n"
        #    append cmd "}\n"
        #    set errmsg "{$port_name}"
        #    lappend errmsgs $errmsg
        #    incr pass 1
        #    set flag 0
        #}
    }
    if {[info exists cmd]} {
        if {$apply_healer == 1} {
            if {[catch {eval $cmd}]} {
                echo "Error while evaluating command: $cmd"
            }    
        } 
    }

    set end_time [clock seconds]
    #End actual code
    if {$pass==0} {
        echo "$block_name: All clean: No issues to fix in $healer_name"
        set runtime [expr $end_time - $start_time]
        set runtime_converted [iproc_convert_seconds $runtime]
        echo "Block (${block_name}) healer (${healer_name}) - RUNTIME: $runtime_converted"
    } else {
        #write violations report
        set dir "$ivar(rpt_dir)/${block_name}/"
        if {![file exists $dir]} {
            file mkdir $dir
        }

        set rpt [open $ivar(rpt_dir)/${block_name}/$healer_name.${curr_scen}.rpt "w"]
        puts $rpt "Fixed unconstrained ports on the following ports\n$errmsgs"
        close $rpt

        set out [open $ivar(rpt_dir)/${block_name}/$healer_name.${curr_scen}.cmd "w"]
        puts $out "$cmd"
        close $out
        
        # Generate per-block based report
        set report [open $ivar(rpt_dir)/${block_name}/$healer_name.${curr_scen}.summary.rpt "w"]

        set fixed_ports ""
        foreach en $errmsgs {
            append_to_collection -unique fixed_ports [get_ports -quiet [lindex $en 0]]
        }
        set num_unfixed_ports [sizeof_collection [remove_from_collection $unconstrained_ports $fixed_ports]]
        set num_extra_fixes [sizeof_collection [remove_from_collection $fixed_ports $unconstrained_ports]]
        set num_other_ports [sizeof_collection [remove_from_collection $other_ports $exclude_ports]]
        set num_unconstrained_ports [sizeof_collection $unconstrained_ports]
        puts $report "Total number of signal ports: [expr $num_other_ports + $num_unconstrained_ports]"
        puts $report "Number of unconstrained ports: $num_unconstrained_ports"
        puts $report "Number of healed ports: [sizeof_collection $fixed_ports]"
        puts $report "Number of un-healed ports: $num_unfixed_ports"
        if { $num_unfixed_ports > 0 } {
            puts $report "\nUn-healed unconstrained ports on the following ports:"
            foreach_in_collection p [remove_from_collection $unconstrained_ports $fixed_ports] { 
                puts $report [get_attribute $p name]
            }
        }
        if { $num_extra_fixes > 0 } {
            puts $report "\nHealed extra ports on the following ports:"
            foreach_in_collection p [remove_from_collection $fixed_ports $unconstrained_ports] { 
                puts $report [get_attribute $p name]
            }
        }
        puts $report "\nHealed unconstrained ports on the following ports:"
        foreach_in_collection p [remove_from_collection -intersect $unconstrained_ports $fixed_ports] { 
            puts $report [get_attribute $p name]
        }
        close $report
   
        echo "Generating output command file: $ivar(rpt_dir)/${block_name}/${healer_name}.${curr_scen}.cmd"
        set runtime [expr $end_time - $start_time]
        set runtime_converted [iproc_convert_seconds $runtime]
        echo "Block (${block_name}) healer (${healer_name}) - RUNTIME: $runtime_converted"
    }
    return $pass
}
define_proc_attributes ::healer::fix_unconstrained_ports \
     -info "Generate commands to fix unconstrained ports" \
     -define_args {
         {-stage "Stage name" "stage" string optional}
     }


####################SUPPORTING UTILS##############################

proc iproc_convert_seconds {secs} {

    set h [expr {$secs/3600}]
    incr secs [expr {$h*-3600}]
    set m [expr {$secs/60}]
    set s [expr {$secs%60}]
    format "%02.2d:%02.2d:%02.2d" $h $m $s

}



