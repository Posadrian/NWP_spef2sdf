#-------------------------------------------------------------------
# __start
# __author: kroy1
# __date: 07/12/2023
# __description:  reads parent (fullchip) spec PT session to guess default_clk fixes based on  
# __description:  timing paths.
# __description:  output can be appended to corresponding spec csv used as input to
# __description:  sdf generation (will be consumed in spec PT session)
# __prereq: 
# __prereq: 
# __end
#-------------------------------------------------------------------


proc fix_default_clk_for_sdf { } {

# Find real clocks
    set real_clocks [remove_from_collection [get_clocks] [get_clocks {default_clk pmtclk}]]

# get timing paths from default_clk to real clocks
echo "-I- [date] Collecting default_clk to real clock paths"
set TP [get_timing_paths -from default_clk -slack_lesser_than inf -to $real_clocks -include_hierarchical_pins -max_paths 2000000 -nworst 2]
array set newlines ""
# for default_clk to real clock
foreach_in_collection p $TP {
	set hpin_name [get_object_name [index_collection [filter_collection [get_attr $p points.object] is_hierarchical==true] 0]]
	set module     [get_attr [get_cells [file dir $hpin_name]] ref_name]
	set inst_name  [file tail [file dir $hpin_name]]
	set pin_name   [file tail $hpin_name]
	set clk_name   [get_attr $p endpoint_clock.full_name]
	#Module,Port,PortType,Dir,Slack,Delay(ps),RefClock,RefClkEdge,RefClockPin,FeedthruPort,Status,Update,Comment
	#Module,Ports,FeedthroughOut,Group,Dir,Clock,Edges,BudgetPct,Option,Latency,Status,RelatedPin,InputCap,OutputDriver,Comments <- SA format
	set line "$module,$pin_name,data,out,INFINITY,100,$clk_name,r,NA,NA,,,fix_default_drv_clk:$inst_name"
	if {![info exists newlines($module)] } {
	   set newlines($module) $line
        } else {
	   set newlines($module) "$newlines($module)\n$line"
        }
}
echo "-I- [date] Done collecting default_clk to real clock paths. Found [sizeof_collection $TP] paths."

# get timing paths from real clocks to default_clk 
echo "-I- [date] Collecting real clocks to default_clk to paths"
set TP [get_timing_paths -from $real_clocks -slack_lesser_than inf -to default_clk -include_hierarchical_pins -max_paths 2000000 -nworst 2]
array set newlines {}
# for real clocks to default_clk
foreach_in_collection p $TP {
	set hpin_name [get_object_name [index_collection [filter_collection [get_attr $p points.object] is_hierarchical==true] end]]
	set module    [get_attr [get_cells [file dir $hpin_name]] ref_name]
	set inst_name [file tail [file dir $hpin_name]]
	set pin_name  [file tail $hpin_name]
	set clk_name  [get_attr $p startpoint_clock.full_name]
	#Module,Port,PortType,Dir,Slack,Delay(ps),RefClock,RefClkEdge,RefClockPin,FeedthruPort,Status,Update,Comment
	set line "$module,$pin_name,data,in,INFINITY,100,$clk_name,r,NA,NA,,,fix_default_rcv_clk:$inst_name"
	if {![info exists newlines($module)] } {
	   set newlines($module) $line
        } else {
	   set newlines($module) "$newlines($module)\n$line"
        }
}
echo "-I- [date] Done collecting real clock to default_clk to paths. Found [sizeof_collection $TP] paths."

# write csv reports
foreach m [array names newlines] {
	echo "-I- [date] Writing csv: $m.fix.spec.csv"
	echo $newlines($m) > ./$m.fix.spec.csv
}

echo "-I- [date] Completed writing all fix.spec.csv files"
}

# Run proc
fix_default_clk_for_sdf 
