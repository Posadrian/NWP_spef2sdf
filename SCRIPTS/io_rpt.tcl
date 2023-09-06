proc write_io_rpt {} {
    suppress_message UIC-058
    suppress_message TIM-010 
    suppress_message TIM-011 
    suppress_message ATTR-3 
        
    set top [get_object_name [current_design ]]
    if {![info exists ivar(rpt_dir)]} {
        set directory [pwd]
        puts "PV: curr directory : $directory"

    } else {
        set directory $ivar(rpt_dir)
        puts "PV: ivar directory : $directory"

    }
    puts "PV: Final output : $directory"
    if {![file exists $directory]} {
        file mkdir $directory
    }    

    if {$::synopsys_program_name == "fc_shell"} {   
        #healerconapplied:miscp_sc.design
        regexp {.*:(\w+).design$} $top -> top     
        set current_report_uncon_value [get_app_option_value -name time.report_unconstrained_paths]    
        set_app_options -name time.report_unconstrained_paths -value true    
        write_verilog -hierarchy top -shell_only ${directory}/${top}.shell.v
    }
    if {$::synopsys_program_name == "pt_shell"} {   
        set clkports [get_ports -filter "is_clock_network"] 
        set dataports [get_ports -filter "!is_clock_network"] 
    } else {
        puts "current_shell $::synopsys_program_name"
    }
    set allports [get_ports]
    set file_name ${directory}/${top}_spec.csv
    
    #set file_name "${top}_spec.csv"    
    if { [catch {open "$file_name" w} fh] } {    
        puts stderr "-E-Could not open file $file_name for writting"
        return -1  
    }
    puts "1"
    puts $fh "Module,Port,PortType,Dir,Slack,Delay(ps),RefClock,RefClkEdge,RefClockPin,FeedthruPort,Status,Update,Comment"
    puts "2"
    foreach_in_collection port $allports {
        set portname [get_object_name $port]
        #get port type is data or clock 
        if {$::synopsys_program_name == "pt_shell"} {   
            if {[get_attr $port is_clock_network -qui]} {
            }
        }
        if {[get_attr $port is_clock_used_as_clock -qui] == "true"} {
            set type "clock"
            puts "clock port [get_object_name $port]"
        } else {
            set type "data" 
        }
        #clock port reused as data 
        if {[get_attr $port is_clock_used_as_data]} {
            set type "data" 
        }
        set dir [get_attr $port direction]
        set clk default_clk 
        set clksrc NA
        set clkedge r 
        set feedthruport NA
        set total_delay 100 
        set slack -9999 
        if {$dir == "in"} {
            #if input ports, get timing path of feedthrough  
            #set path [get_timing_path -from $port -slack_less inf]
            set path [get_timing_path -from $port -to [get_clocks * -filter "full_name !~ fscan*" -quiet]]
        } else {
            #set path [get_timing_path -to $port -slack_less inf]
            set path [get_timing_path -to $port -from  [get_clocks * -filter "full_name !~ fscan*" -quiet]]
        }
        if {[sizeof_collection $path]} {
            #if there is timing path 
            set clk_arrival [get_attr [index_collection [get_attribute $path points] 0] arrival] 
            set data_arrival [get_attr [index_collection [get_attribute $path points] end] arrival] 
            set clk2out_delay [expr $data_arrival - $clk_arrival]  
            #set total_delay [get_attr $path arrival]
            set endpt [get_attr $path endpoint]
            set stpt [get_attr $path startpoint]
            set slack [get_attr $path slack]
            #ignore clock delay, which will use clock source latency stamping to control clock delay target
            set total_delay $clk2out_delay    
            if {$dir == "in"} {
                set clk [get_attr $path endpoint_clock_name] 
                set clkedge [get_attr $path endpoint_clock_close_edge_type]
                set clkinverted [get_attr $path endpoint_clock_is_inverted]
                if {[get_attr $endpt object_class] == "port"} {
                    set feedthruport [get_object_name $endpt]
                } else {
                    set feedthruport NA 
                }
            } else {
                set clk [get_attr $path startpoint_clock_name] 
                set clkedge [get_attr $path startpoint_clock_arrival_open_edge_type]
                set clkinverted [get_attr $path startpoint_clock_is_inverted]
                if {[get_attr $stpt object_class] == "port"} {
                    set feedthruport [get_object_name $stpt]
                } elseif {[string match {g1[m|i]ti*} [get_attr [get_cell -of $stpt] ref_name]] } {
                    set clk default_clk 
                } else {
                    set feedthruport NA 
                    set startpoint_clock_latency [get_attr $path startpoint_clock_latency]
                }
            }
            #inverted clock, namely tclk' rise  = tclk fall 
            if {$clkinverted != "false"} {
                if {$clkedge == "rise"} {
                    set clkedge "f"
                } else {
                    set clkedge "r"
                }
            } else {
                if {$clkedge == "rise"} {
                    set clkedge "r"
                } else {
                    set clkedge "f"
                }
            }
            if {[get_attribute [get_attribute [get_clocks $clk] sources -quiet] object_class -quiet] == "port"} {
                #if this is clk stamp at ifc 
                  set clksrc [get_object_name [get_attribute [get_clocks $clk] sources -quiet]]
            } else {
                #if not a ifc or is a virtual clk, spec lib put a clk port named as $clk 
                  set clksrc $clk
            }
        }
        puts $fh "$top,$portname,$type,$dir,$slack,$total_delay,$clk,$clkedge,$clksrc,$feedthruport,,,"
    }
    close $fh
#recover changed value
    unsuppress_message UIC-058    
    unsuppress_message TIM-010 
    unsuppress_message TIM-011 
    unsuppress_message ATTR-3 
    set_app_options -name time.report_unconstrained_paths -value $current_report_uncon_value
}
