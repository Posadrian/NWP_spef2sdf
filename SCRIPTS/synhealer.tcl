# Setting essential ivars
#Set functional clocks
if {![info exists ivar(healers,functional_clocks)]} {
set ivar(healers,functional_clocks) [get_object_name [get_clocks -filter "name!~*scan*&&name!~*VISA*&&name!~*/*&&name!~xx*&&name!~sbclk*_*&&name!~phy0*&&name!~*stf*&&name!~*dfx_*&&name!~*view*&&name!~clk*&&name!~m*&&name!~*npkclk "]]
}


##cotraint 60% of tcycle (input/output delay 60% tcycle)
## giving 40% of CT  to the block
#if {![info exists ivar(healers,default_constraint_value)]} {
#    set ivar(healers,default_constraint_value) 0.6
#}

if {![ info exists ivar(healers,default_ip_constraint_value)] || $ivar(healers,default_ip_constraint_value) > 1  || $ivar(healers,default_ip_constraint_value) < 0} {
    set ivar(healers,default_ip_constraint_value) 0.6
}
if {! [info exists ivar(healers,default_op_constraint_value)] || $ivar(healers,default_op_constraint_value) > 1  || $ivar(healers,default_op_constraint_value) < 0} {
    set ivar(healers,default_op_constraint_value) 0.4
}

##cotraint for protection
### if IOC value > 70% CT constraint it to 70%
if {![info exists ivar(healers,impossible_constraint_threshold)] || $ivar(healers,impossible_constraint_threshold) > 1 || $ivar(healers,impossible_constraint_threshold) < 0 } {
    set ivar(healers,impossible_constraint_threshold) 0.7
}
if {![info exists ivar(healers,impossible_constraint_fix_value)] || $ivar(healers,impossible_constraint_fix_value) > 1 || $ivar(healers,impossible_constraint_fix_value) < 0 } {
    set ivar(healers,impossible_constraint_fix_value) 0.7
}

#Exclude Ports
if {![info exists ivar(healers,exclude_ports)] } {
set ivar(healers,exclude_ports) ""
}
append_to_collection ivar(healers,exclude_ports) [get_ports vss* -quiet]
append_to_collection ivar(healers,exclude_ports) [get_ports vcc* -quiet]
append_to_collection ivar(healers,exclude_ports) [get_ports * -quiet -filter "is_clock_used_as_clock==true"]


#Healers to run
# Can be impossible_cstr, feedthrough_cstr, unconstrained_ports and all
#default is all 
if {![info exists ivar(healers,include_healers)] || $ivar(healers,include_healers) eq ""} {
set ivar(healers,include_healers) {all}
}

set block [get_attribute -quiet [current_block] name]


if {[info exists ivar(rpt_dir)]} {
    set dir "$ivar(rpt_dir)/${block}/"
    if {![file exists $dir]} {
        file mkdir $dir
    }    
} else {
    set cdir [pwd]
    set dir "$cdir/budget_analysis/${block}/"
    if {![file exists $dir]} {
        file mkdir $dir
    }    
    
}

if { [get_clocks -quiet default_clk] eq "" } {
  set specPeriod 420.0
  create_clock -name uclk -period $specPeriod
  set_clock_latency -source 0 uclk
  set_clock_latency 0 uclk
}


######################################################################
#setting app options based on ivars above

set_app_options -name plan.budget.default_port_constraint_percent -value " $ivar(healers,default_ip_constraint_value) $ivar(healers,default_op_constraint_value) "
set_app_option -name plan.budget.impossible_constraint_threshold  -value $ivar(healers,impossible_constraint_threshold) -as_user_default
set_app_option -name plan.budget.impossible_constraint_fix_percent  -value $ivar(healers,impossible_constraint_fix_value) -as_user_default
set_app_option -name plan.budget.include_healers -value $ivar(healers,include_healers) -as_user_default
set_app_options -name plan.budget.use_recon_info_for_heal -value false
    
set all_scen [get_scenarios -quiet]

foreach_in_collection scenario [get_scenarios -filter "active==true && setup==true" -quiet] {
    current_scenario [get_attr [get_scenarios $scenario] full_name]
    set mode [current_mode]
    analyze_block_budgets -config {heal apply_heal} -default_clock "[get_attr $mode name] default_clk" -exclude_ports [get_ports $ivar(healers,exclude_ports)] -functional_clock "[get_attr $mode name] [get_object_name [get_clocks $ivar(healers,functional_clocks)]]" -output_dir $dir
}

current_scenario [get_object_name $all_scen]

