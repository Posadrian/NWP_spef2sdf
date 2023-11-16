
#Set functional clocks
if {![info exists ivar(healers,functional_clocks)] || $ivar(healers,functional_clocks) eq ""} {
    set ivar(healers,functional_clocks) [get_object_name [get_clocks -filter "name!~*scan*&&name!~*VISA*&&name!~*/*&&name!~xx*&&name!~sbclk*_*&&name!~phy0*&&name!~*ctfclk_*&&name!~*dfx_*&&name!~*view*&&name!~clk*&&name!~*npkclk "]]
}
##set to enable apply on the fly (works only on same block)
set ivar(healers,enable_healers) 1
set ivar(healers,apply_healers) 1

##cotraint 60% of tcycle (input/output delay 60% tcycle)
## giving 40% of CT  to the block
if {![info exists ivar(healers,default_constraint_value)]} {
    set ivar(healers,default_constraint_value) 0.45
}
if {![ info exists ivar(healers,default_ip_constraint_value)]} {
    set ivar(healers,default_ip_constraint_value) 0.45
}
if {! [info exists ivar(healers,default_op_constraint_value)]} {
    set ivar(healers,default_op_constraint_value) 0.45
}

##cotraint for protection
### if IOC value > 70% CT constraint it to 70%
if {![info exists ivar(healers,impossible_constraint_threshold)] } {
    set ivar(healers,impossible_constraint_threshold) 0.7
}
if {![info exists ivar(healers,impossible_constraint_fix_value)]} {
    set ivar(healers,impossible_constraint_fix_value) 0.7
}

if {![info exists ivar(healers,exclude_ports)] } {
    set ivar(healers,exclude_ports) ""
}

# Running in all max scenario
set scen [current_scenario]
foreach_in_collection scenario1 [get_scenarios -filter "active==true && setup==true" -quiet] {
    echo "[get_object_name $scenario1]"
    current_scenario [get_object_name $scenario1]
    ::healer::fix_unconstrained_ports
    #PV [23WW46] : Removing auto impossible constraint fix , please talk to STO or Priya.V if spec needs to be updated

    #::healer::fix_impossible_io_constraints
    #::healer::fix_bad_feedthru_constraints

}
current_scenario $scen

