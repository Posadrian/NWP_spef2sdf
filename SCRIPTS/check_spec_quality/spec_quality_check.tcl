##------------------------------------------------------------------------------------------------------------
##-- Procedure : spec_quality_check
##-- Description : Generate Arch Spec from DB
##------------------------------------------------------------------------------------------------------------
proc spec_quality_check { args } {
	set results(-in) ""
	set results(-block) temp
	set results(-shell) pt_shell
	set results(-delay_per_logic) 25
	set results(-delay_per_um) 0.45
	set results(-out) ""
    parse_proc_arguments -args $args results
	set ifile $results(-in)
	set bname $results(-block)
	set shell_type $results(-shell)
	set dpll $results(-delay_per_logic)
	set dpum $results(-delay_per_um)
	set ofile $results(-out)

	if { $ofile == "" } {
		set ofile ./$bname.spec_quality_check.csv
	}
	set ofile0 $ofile
	set ofile1 [string map { ".csv" ".Analyze.csv" } $ofile]
	set ofile4 [string map { ".csv" ".ClockPin.list" } $ofile]
	set ofile5 [string map { ".csv" ".EdgeBoth.list" } $ofile]
	set ofile6 [string map { ".csv" ".EdgeFall.list" } $ofile]
	set ofile7 [string map { ".csv" ".RawData.csv" } $ofile]
	set ofile10 [string map { ".csv" ".summary.csv" } $ofile]

	set db_pin_list ""
	set data_pin_list ""
	set clk_pin_list ""

	##-- Get data signal list & internal relevant clock list on each signal
	set num_total_pin [sizeof_collection [get_ports]]
	set out4 [open $ofile4 w]
	set out_ioc [open ./$bname.ioc.tcl w]
	if { [sizeof_collection [get_clocks -quiet ck_feedthru]] == 0 } {
		puts $out_ioc "create_clock -name ck_feedthru -add -period 1000 -waveform {0 500}"
	}
	foreach_in_collection p [get_ports] {
		set pname [get_attr -quiet $p full_name]
		lappend db_pin_list $pname
		set pdir [get_attr -quiet $p direction]
		if { [string match in $pdir] } {
			puts $out_ioc "set_input_delay 0 -add -clock ck_feedthru \[get_ports $pname\]"
		}
		if { [string match out $pdir] } {
			puts $out_ioc "set_output_delay 0 -add -clock ck_feedthru \[get_ports $pname\]"
		}
		set clk_on_port($pname) [get_attr -quiet [get_ports $pname] clocks]
		if { [sizeof_collection $clk_on_port($pname)] == 0 } {
			lappend data_pin_list $pname

			## Get internal related clock list.
			## Generated clock will be ignored when its master clock is in clock list.
			set pre_intck_list($pname) ""
			if { [regexp in $pdir] } {
				set msg_intck [sa_get_int_clk_on_port $pname in]
				set ick_list [lindex $msg_intck 0]
				foreach ick $ick_list {
					set intck [string map { _virtual "" _VIRTUAL "" } $ick]
					set mck $intck
					while { [get_attr -quiet [get_clocks -quiet $mck] is_generated] } {
						if { [sizeof_collection [get_attr -quiet [get_clocks $mck] master_clock]] > 0 } {
							set mck [get_attr -quiet [get_attr -quiet [get_clocks $mck] master_clock] full_name]
						} else {
							break;
						}
					}
					if { [lsearch $ick_list $mck] < 0 } {
						if { [lsearch -exact $pre_intck_list($pname) $intck] < 0 } {
							lappend pre_intck_list($pname) $intck
						}
					} else {
						if { [lsearch -exact $pre_intck_list($pname) $mck] < 0 } {
							lappend pre_intck_list($pname) $mck
						}
					}
				}
			}
			if { [regexp out $pdir] } {
				set msg_intck [sa_get_int_clk_on_port $pname out]
				set ick_list [lindex $msg_intck 0]
				foreach ick $ick_list {
					set intck [string map { _virtual "" _VIRTUAL "" } $ick]
					set mck $intck
					while { [get_attr -quiet [get_clocks -quiet $mck] is_generated] } {
						if { [sizeof_collection [get_attr -quiet [get_clocks $mck] master_clock]] > 0 } {
							set mck [get_attr -quiet [get_attr -quiet [get_clocks $mck] master_clock] full_name]
						} else {
							break;
						}
					}
					if { [lsearch $ick_list $mck] < 0 } {
						if { [lsearch -exact $pre_intck_list($pname) $intck] < 0 } {
							lappend pre_intck_list($pname) $intck
						}
					} else {
						if { [lsearch -exact $pre_intck_list($pname) $mck] < 0 } {
							lappend pre_intck_list($pname) $mck
						}
					}
				}
			}

			## Drop tclk_25 when tclk is in the clock list.
			## Drop ctfclk_slow when ctfclk is in the clock list.
			## Drop *_mcr clocks.
			## Drop visa_serstb_*_vdiv2 clocks.
			set pre2_intck_list($pname) ""
			foreach pre_intck $pre_intck_list($pname) {
				if { ![string match "*_mcr" $pre_intck] && ![string match "visa_serstb_*_vdiv2" $pre_intck] } {
					if { [regexp tclk_25 $pre_intck] } {
						set pre_intck_fast [string map { "tclk_25" "tclk" } $pre_intck]
						if { [lsearch -exact $pre_intck_list($pname) $pre_intck_fast] < 0 } {
							lappend pre2_intck_list($pname) $pre_intck
						}
					} elseif { [regexp ctfclk_slow $pre_intck] } {
						set pre_intck_fast [string map { "ctfclk_slow" "ctfclk" } $pre_intck]
						if { [lsearch -exact $pre_intck_list($pname) $pre_intck_fast] < 0 } {
							lappend pre2_intck_list($pname) $pre_intck
						}
					} else {
						lappend pre2_intck_list($pname) $pre_intck
					}
				}
			}

			## Remove fscan|fbscan clocks from clock list.
			## If there is no other function clock, keep fscan|fbscan clocks.
			set num_pre_intck_wo_fscan 0
			foreach pre_intck $pre2_intck_list($pname) {
				if { ![regexp (fscan|fbscan) $pre_intck] } {
					incr num_pre_intck_wo_fscan
				}
			}
			if { $num_pre_intck_wo_fscan > 0 } {
				set intck_list($pname) ""
				foreach pre_intck $pre2_intck_list($pname) {
					if { ![regexp (fscan|fbscan) $pre_intck] } {
						lappend intck_list($pname) $pre_intck
					}
				}
			} else {
				set intck_list($pname) $pre2_intck_list($pname)
			}
		} else {
			lappend clk_pin_list $pname
			puts $out4 "$pname : [get_object_name $clk_on_port($pname)]"
			set intck_list($pname) ""
		}
		set covered_clocks($pname) ""
		foreach ck $intck_list($pname) {
			if { [regexp in $pdir] } {
				puts $out_ioc "set_input_delay 10 -add -clock $ck \[get_ports $pname\]"
			}
			if { [regexp out $pdir] } {
				puts $out_ioc "set_output_delay 10 -add -clock $ck \[get_ports $pname\]"
			}
		}
	}
	close $out_ioc
	close $out4
	set num_clock_pin [llength $clk_pin_list]
	set num_data_pin [expr ($num_total_pin - $num_clock_pin)]

	##-- Get Reference Clock Pin
	foreach_in_collection ck [get_clocks] {
		set ckn [get_object_name $ck]
		set refckp($ckn) $ckn
		set cksrcplist($ckn) ""
		foreach_in_collection sp [get_attr -quiet $ck sources] {
			set spn [get_object_name $sp]
			if { [string first / $spn] < 0 } {
				lappend cksrcplist($ckn) $spn
			}
		}
		if { [llength $cksrcplist($ckn)] > 0 } {
			set refckp($ckn) [lindex $cksrcplist($ckn) 0]
		}
	}

	##-- Apply IOC for fc_shell
	if { [regexp fc $shell_type] } {
		source ./$bname.ioc.tcl
		update_timing
	}

	##-- Get Spec Hash
	set out5 [open $ofile5 w]
	set out6 [open $ofile6 w]
	set out7 [open $ofile7 w]
	puts $out7 "Module,Port,PortType,Dir,Slack,Delay(ps),RefClock,RefClkEdge,RefClockPin,FeedthruPort,Status,Update,Comment,LogicDepth,X_FTI,Y_FTI,X_FTO,Y_FTO,MD"
	foreach pn $data_pin_list {
		set DBSpecHash($pn) ""
		set CSVSpecHash($pn) ""
		set pdir [get_attr -quiet [get_ports $pn] direction]
		if { [regexp in $pdir] } {
			foreach ckn $intck_list($pn) {
				set is_tpr 0
				set is_tpf 0
				set tpr [get_timing_path -from [get_ports -quiet $pn] -rise_to [get_clocks -quiet $ckn] -slack_lesser_than INFINITY]
				if { [sizeof_collection $tpr] > 0 } {
					set eccet [get_attr -quiet $tpr endpoint_clock_close_edge_type]
					set ecii [get_attr -quiet $tpr endpoint_clock_is_inverted]
					if { $ecii == "" } { set ecii true }
					set ld [logic_depth $tpr]
					set new_pdly [expr (($ld+1)*$dpll)]
					if { [string match "fall" $eccet] || $ecii } {
						set is_tpf 1
						if { [lsearch -exact $DBSpecHash($pn) "in $ckn f"] < 0 } {
							lappend DBSpecHash($pn) "in $ckn f"
							puts $out7 "$bname,$pn,data,in,,$new_pdly,$ckn,f,$refckp($ckn),,DEF,UNACK,,$ld,"
						}
					} else {
						set is_tpr 1
						if { [lsearch -exact $DBSpecHash($pn) "in $ckn r"] < 0 } {
							lappend DBSpecHash($pn) "in $ckn r"
							puts $out7 "$bname,$pn,data,in,,$new_pdly,$ckn,r,$refckp($ckn),,DEF,UNACK,,$ld,"
						}
					}
				}
				set tpf [get_timing_path -from [get_ports -quiet $pn] -fall_to [get_clocks -quiet $ckn] -slack_lesser_than INFINITY]
				if { [sizeof_collection $tpf] > 0 } {
					set eccet [get_attr -quiet $tpf endpoint_clock_close_edge_type]
					set ecii [get_attr -quiet $tpf endpoint_clock_is_inverted]
					if { $ecii == "" } { set ecii true }
					set ld [logic_depth $tpf]
					set new_pdly [expr (($ld+1)*$dpll)]
					if { [string match "fall" $eccet] || $ecii } {
						set is_tpf 1
						if { [lsearch -exact $DBSpecHash($pn) "in $ckn f"] < 0 } {
							lappend DBSpecHash($pn) "in $ckn f"
							puts $out7 "$bname,$pn,data,in,,$new_pdly,$ckn,f,$refckp($ckn),,DEF,UNACK,,$ld,"
						}
					} else {
						set is_tpr 1
						if { [lsearch -exact $DBSpecHash($pn) "in $ckn r"] < 0 } {
							lappend DBSpecHash($pn) "in $ckn r"
							puts $out7 "$bname,$pn,data,in,,$new_pdly,$ckn,r,$refckp($ckn),,DEF,UNACK,,$ld,"
						}
					}
				}
				if { $is_tpf } {
					if { $is_tpr } {
						puts $out5 "-from $pn -to $ckn"
					} else {
						puts $out6 "-from $pn -to $ckn"
					}
				}
			}
		}
		if { [regexp out $pdir] } {
			foreach ckn $intck_list($pn) {
				set is_tpr 0
				set is_tpf 0
				set tpr [get_timing_path -to [get_ports -quiet $pn] -rise_from [get_clocks -quiet $ckn] -slack_lesser_than INFINITY]
				if { [sizeof_collection $tpr] > 0 } {
					set scoet [get_attr -quiet $tpr startpoint_clock_open_edge_type]
					set scii  [get_attr -quiet $tpr startpoint_clock_is_inverted]
					if { $scii == "" } { set scii true }
					set ld [logic_depth $tpr]
					set new_pdly [expr (($ld+1)*$dpll)]
					if { [string match "fall" $scoet] || $scii } {
						set is_tpf 1
						if { [lsearch -exact $DBSpecHash($pn) "out $ckn f"] < 0 } {
							lappend DBSpecHash($pn) "out $ckn f"
							puts $out7 "$bname,$pn,data,out,,$new_pdly,$ckn,f,$refckp($ckn),,DEF,UNACK,,$ld,"
						}
					} else {
						set is_tpr 1
						if { [lsearch -exact $DBSpecHash($pn) "out $ckn r"] < 0 } {
							lappend DBSpecHash($pn) "out $ckn r"
							puts $out7 "$bname,$pn,data,out,,$new_pdly,$ckn,r,$refckp($ckn),,DEF,UNACK,,$ld,"
						}
					}
				}
				set tpf [get_timing_path -to [get_ports -quiet $pn] -fall_from [get_clocks -quiet $ckn] -slack_lesser_than INFINITY]
				if { [sizeof_collection $tpf] > 0 } {
					set scoet [get_attr -quiet $tpf startpoint_clock_open_edge_type]
					set scii  [get_attr -quiet $tpf startpoint_clock_is_inverted]
					if { $scii == "" } { set scii true }
					set ld [logic_depth $tpf]
					set new_pdly [expr (($ld+1)*$dpll)]
					if { [string match "fall" $scoet] || $scii } {
						set is_tpf 1
						if { [lsearch -exact $DBSpecHash($pn) "out $ckn f"] < 0 } {
							lappend DBSpecHash($pn) "out $ckn f"
							puts $out7 "$bname,$pn,data,out,,$new_pdly,$ckn,f,$refckp($ckn),,DEF,UNACK,,$ld,"
						}
					} else {
						set is_tpr 1
						if { [lsearch -exact $DBSpecHash($pn) "out $ckn r"] < 0 } {
							lappend DBSpecHash($pn) "out $ckn r"
							puts $out7 "$bname,$pn,data,out,,$new_pdly,$ckn,r,$refckp($ckn),,DEF,UNACK,,$ld,"
						}
					}
				}
				if { $is_tpf } {
					if { $is_tpr } {
						puts $out5 "-to $pn -from $ckn"
					} else {
						puts $out6 "-to $pn -from $ckn"
					}
				}
			}
		}
	}
	close $out5
	close $out6

	set ft_path [get_feedthrough_ports]
	foreach ft $ft_path {
		set ftin [lindex $ft 0]
		set ftout [lindex $ft 1]
		set tp [get_timing_path -from [get_ports -quiet $ftin] -to [get_ports -quiet $ftout] -slack_lesser_than INFINITY]
		if { [sizeof_collection $tp] > 0 } {
			set ld [logic_depth $tp]
			set x_ftin [get_attr -quiet [get_ports -quiet $ftin] x_coordinate]
			set y_ftin [get_attr -quiet [get_ports -quiet $ftin] y_coordinate]
			set x_ftout [get_attr -quiet [get_ports -quiet $ftout] x_coordinate]
			set y_ftout [get_attr -quiet [get_ports -quiet $ftout] y_coordinate]
			if { $x_ftin != "" && $y_ftin != "" && $x_ftout != "" && $y_ftout != "" && $x_ftin < INFINITY && $y_ftin < INFINITY && $x_ftout < INFINITY && $y_ftout < INFINITY } {
				set MD [expr ( abs($x_ftout-$x_ftin) + abs($y_ftout-$y_ftin) )]
			} else {
				set MD 400
			}
			set new_pdly [expr (($MD*$dpum/1000)+($ld+1)*$dpll)]
			set dly_src by_logic_depth_n_md
			if { $new_pdly > 500 } {
				set new_pdly 500
				set dly_src by_max_dly_500
			} elseif { $new_pdly < 100 } {
				set new_pdly 100
				set dly_src by_min_dly_100
			}
			puts $out7 "$bname,$ftin,data,in,,$new_pdly,ck_feedthru,r,ck_feedthru,$ftout,DEF,UNACK,$dly_src,$ld,$x_ftin,$y_ftin,$x_ftout,$y_ftout,$MD"
		}
	}

	close $out7

	##-- Check spec
	set covered_port_list ""
	set covered_feedthru_path ""
	set covered_clock_port ""
	set num_covered_pin 0
	set num_edge_mismatch 0
	set num_empty_module 0
	set num_module_not_matched 0
	set num_pin_not_exist 0
	set num_is_not_clock_pin 0
	set num_is_clock_pin 0
	set num_inout_direction 0
	set num_wrong_direction 0
	set num_wrong_delay 0
	set num_wrong_clock 0
	set num_empty_clock 0
	set num_no_clock 0
	set num_dummy_clock 0
	set num_wrong_edge_name 0
	set num_fth_pin_not_exist 0
	set num_no_fth_path 0
	set num_no_path 0
	set num_removed_spec 0

	set in_csv [open $ifile r]
	set cmd0 ""
	set cmd1 ""
	while { [gets $in_csv line] >= 0 } {
		puts "Line : $line"
		set pline [string map { " " "" "	" "" } $line]
		set nline [split $pline ,]

		if { [llength $nline] > 0 } {
			set c0 [lindex $nline 0]
			if { [string match "Module" $c0] || [string match "Partition" $c0] || [string match "partition" $c0] } {
				set mname_ix  ""
				set pexpr_ix  ""
				set group_ix  ""
				set pdir_ix   ""
				set pslk_ix   ""
				set pdly_ix   ""
				set csvck_ix  ""
				set pedge_ix  ""
				set prpin_ix  ""
				set fthpin_ix ""
				set psts_ix   ""
				set pudt_ix   ""
				set pcmt_ix   ""
				set libsu_ix  ""

				set i 0
				foreach elmt $nline {
					if { [regexp (Module|Partition) $elmt] } {
						set mname_ix $i
					} elseif { [string match "Port" $elmt] || [string match "Port-Regex" $elmt] } {
						set pexpr_ix $i
					} elseif { [string match "PortType" $elmt] } {
						set group_ix $i
					} elseif { [string match "Dir" $elmt] } {
						set pdir_ix $i
					} elseif { [string match "Slack" $elmt] } {
						set pslk_ix $i
					} elseif { [string match "Delay(ps)" $elmt] } {
						set pdly_ix $i
					} elseif { [string match "RefClock" $elmt] } {
						set csvck_ix $i
					} elseif { [string match "RefClkEdge" $elmt] } {
						set pedge_ix $i
					} elseif { [string match "RefClockPin" $elmt] } {
						set prpin_ix $i
					} elseif { [string match "FeedthruPort" $elmt] } {
						set fthpin_ix $i
					} elseif { [string match "Status" $elmt] } {
						set psts_ix $i
					} elseif { [string match "Update" $elmt] } {
						set pudt_ix $i
					} elseif { [string match "Comment" $elmt] } {
						set pcmt_ix $i
					} elseif { [string match "LibSetupTime" $elmt] } {
						set libsu_ix $i
					}
					incr i
				}
			} elseif { ![string match "#*" $c0] && $c0 != "" } {

				if { $mname_ix  != "" } { set mname  [lindex $nline $mname_ix ] } else { set mname  "" }
				if { $pexpr_ix  != "" } { set pexpr  [lindex $nline $pexpr_ix ] } else { set pexpr  "" }
				if { $group_ix  != "" } { set group  [lindex $nline $group_ix ] } else { set group  "" }
				if { $pdir_ix   != "" } { set pdir   [lindex $nline $pdir_ix  ] } else { set pdir   "" }
				if { $pslk_ix   != "" } { set pslk   [lindex $nline $pslk_ix  ] } else { set pslk   "" }
				if { $pdly_ix   != "" } { set pdlyp  [lindex $nline $pdly_ix  ] } else { set pdlyp  "" }
				if { $csvck_ix  != "" } { set csvckp [lindex $nline $csvck_ix ] } else { set csvckp "" }
				if { $pedge_ix  != "" } { set pedge  [lindex $nline $pedge_ix ] } else { set pedge  "" }
				if { $prpin_ix  != "" } { set prpin  [lindex $nline $prpin_ix ] } else { set prpin  "" }
				if { $fthpin_ix != "" } { set fthpin [lindex $nline $fthpin_ix] } else { set fthpin "" }
				if { $psts_ix   != "" } { set psts   [lindex $nline $psts_ix  ] } else { set psts   "" }
				if { $pudt_ix   != "" } { set pudt   [lindex $nline $pudt_ix  ] } else { set pudt   "" }
				if { $pcmt_ix   != "" } { set pcmt   [lindex $nline $pcmt_ix  ] } else { set pcmt   "" }
				if { $libsu_ix  != "" } { set libsu  [lindex $nline $libsu_ix ] } else { set libsu  "" }

				if { $pdlyp < INFINITY && $pdlyp != "" } {
					if { $libsu != "" && $libsu < INFINITY && $pdir == "in" } {
						if { [regexp (NA|na) $libsu] } { set libsu 0 }
						#set pdly [format "%.3f" [expr ( $pdlyp + $libsu )]]
						set pdly [expr ( $pdlyp + $libsu )]
					} else {
						#set pdly [format "%.3f" [expr $pdlyp]]
						set pdly $pdlyp
					}
				} else {
					set pdly 0
				}

				set csvck [string map { "_ctmesh" "" } $csvckp]

				if { [string match "" $mname] } {
					incr num_empty_module
					#lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,EmptyModule"
					lappend cmd0 "#$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,EmptyModule"
					lappend cmd1 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,EmptyModule"
					incr num_removed_spec
				} elseif { ![string match $mname $bname] } {
					incr num_module_not_matched
					#lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,ModuleNotMatched"
					lappend cmd0 "#$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,ModuleNotMatched"
					lappend cmd1 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,ModuleNotMatched"
					incr num_removed_spec
				} elseif { [sizeof_collection [get_ports -quiet $pexpr]] == 0 } {
					incr num_pin_not_exist
					#lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,PortNotExist"
					lappend cmd0 "#$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,PortNotExist"
					lappend cmd1 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,PortNotExist"
				} elseif { [string match inout $pdir] } {
					incr num_inout_direction
					#lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,InoutDirection"
					lappend cmd0 "#$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,InoutDirection"
					lappend cmd1 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,InoutDirection"
					incr num_removed_spec
				} elseif { ![regexp (in|out) $pdir] } {
					incr num_wrong_direction
					#lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,WrongDirection"
					lappend cmd0 "#$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,WrongDirection"
					lappend cmd1 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,WrongDirection"
					incr num_removed_spec
				} elseif { $pdlyp > INFINITY || $pdlyp == "" } {
					incr num_wrong_delay
					#lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,WrongDelay"
					lappend cmd0 "#$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,WrongDelay"
					lappend cmd1 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,WrongDelay"
					incr num_removed_spec
				} elseif { $csvckp == "r" || $csvckp == "f" } {
					incr num_wrong_clock
					#lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,WrongClock"
					lappend cmd0 "#$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,WrongClock"
					lappend cmd1 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,WrongClock"
					incr num_removed_spec
				} elseif { ![string match "r" $pedge] && ![string match "f" $pedge] } {
					incr num_wrong_edge_name
					#lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,WrongEdgeName"
					lappend cmd0 "#$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,WrongEdgeName"
					lappend cmd1 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,WrongEdgeName"
					incr num_removed_spec
				} else {
					foreach_in_collection p [get_ports -quiet $pexpr] {
						set pn [get_object_name $p]
						if { ![info exist CSVSpecHash($pn)] } {
							set CSVSpecHash($pn) ""
						}
					}
					## Feedthrough
					if { $fthpin != "" && $fthpin != "NA" && $fthpin != "na" } {
						if { [sizeof_collection [get_ports -quiet $fthpin]] == 0 } {
							incr num_fth_pin_not_exist
							set new_pcmt [string map { "FeedthruPinNotExist" "" " " "" } $pcmt]
							#lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,FeedthruPinNotExist"
							lappend cmd0 "#$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,$new_pcmt FeedthruPinNotExist"
							lappend cmd1 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,FeedthruPinNotExist"
						} else {
							if { [regexp in $pdir] } {
								set ftin $pexpr
								set ftout $fthpin
							} else {
								set ftin $fthpin
								set ftout $pexpr
							}
							if { [lsearch -exact $covered_port_list $ftin] < 0 } {
								lappend covered_port_list $ftin
								incr num_covered_pin
							}
							if { [lsearch -exact $covered_port_list $ftout] < 0 } {
								lappend covered_port_list $ftout
								incr num_covered_pin
							}
							set tp [get_timing_path -from [get_ports -quiet $ftin] -to [get_ports -quiet $ftout] -slack_lesser_than INFINITY]
							if { [sizeof_collection $tp] > 0 } {
								set new_slk [get_attr -quiet $tp slack]
								set ld [logic_depth $tp]
								if { [sizeof_collection [get_attr -quiet [get_ports -quiet $ftin] clocks]] > 0 || [sizeof_collection [get_attr -quiet [get_ports -quiet $ftout] clocks]] > 0 } {
									lappend cmd0 "$mname,$ftin,clock,in,$pslk,$pdly,ck_feedthru,r,,$ftout,$psts,$pudt,$pcmt"
									#lappend cmd0 "$mname,$ftin,clock,in,$pslk,$pdly,ck_feedthru,r,,$ftout,$psts,$pudt,"
									lappend cmd1 "$mname,$ftin,clock,in,$new_slk,$pdly,ck_feedthru,r,,$ftout,$psts,$pudt,,$ld"
								} else {
									lappend cmd0 "$mname,$ftin,data,in,$pslk,$pdly,ck_feedthru,r,,$ftout,$psts,$pudt,$pcmt"
									#lappend cmd0 "$mname,$ftin,data,in,$pslk,$pdly,ck_feedthru,r,,$ftout,$psts,$pudt,"
									lappend cmd1 "$mname,$ftin,data,in,$new_slk,$pdly,ck_feedthru,r,,$ftout,$psts,$pudt,,$ld"
								}
								if { [lsearch -exact $covered_feedthru_path "$ftin $ftout"] < 0 } {
									lappend covered_feedthru_path "$ftin $ftout"
								}
							} else {
								incr num_no_fth_path
								set new_pcmt [string map { "NoFeedthroughPath" "" " " "" } $pcmt]
								lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,$new_pcmt NoFeedthroughPath"
								#lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,NoFeedthroughPath"
								lappend cmd1 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,NoFeedthroughPath"
							}
						}
					## NonFeedthrough
					} else {
						if { [regexp (clock|Clock) $group] } {
							if { [sizeof_collection [get_attr -quiet [get_ports -quiet $pexpr] clocks]] > 0 } {
								lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,$pcmt"
								#lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,"
								lappend cmd1 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,"
								lappend covered_clock_port $pexpr
							} else {
								incr num_is_not_clock_pin
								set new_pcmt [string map { "IsNotClockPin" "" " " "" } $pcmt]
								lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,$new_pcmt IsNotClockPin"
								#lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,IsNotClockPin"
								lappend cmd1 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,IsNotClockPin"
							}
						} elseif { $csvck == "" } {
							incr num_empty_clock
							set new_pcmt [string map { "EmptyClock" "" " " "" } $pcmt]
							lappend cmd0 "#$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,$new_pcmt EmptyClock"
							lappend cmd1 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,EmptyClock"
							incr num_removed_spec
						} elseif { ![regexp (clock|Clock) $group] && [sizeof_collection [get_attr -quiet [get_ports -quiet $pexpr] clocks]] > 0 } {
							incr num_is_clock_pin
							set new_pcmt [string map { "IsClockPin" "" " " "" } $pcmt]
							lappend cmd0 "#$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,$new_pcmt IsClockPin"
							lappend cmd1 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,IsClockPin"
							incr num_removed_spec
						} elseif { [regexp (default|pmtclk) $csvckp] } {
							incr num_dummy_clock
							#set new_pcmt [string map { "DummyClock" "" " " "" } $pcmt]
							#lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,$new_pcmt DummyClock"
							#lappend cmd1 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,DummyClock"
						} elseif { [sizeof_collection [get_clocks -quiet $csvck]] == 0 } {
							incr num_no_clock
							set new_pcmt [string map { "NoClock" "" " " "" } $pcmt]
							lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,$new_pcmt NoClock"
							#lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,NoClock"
							lappend cmd1 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,NoClock"
							foreach_in_collection p [get_ports -quiet $pexpr] {
								set pn [get_object_name $p]
								if { [lsearch -exact $covered_port_list $pn] < 0 } {
									lappend covered_port_list $pn
									incr num_covered_pin
								}
								if { [lsearch -exact $CSVSpecHash($pn) "in $csvck $pedge"] < 0 } {
									lappend CSVSpecHash($pn) "in $csvck $pedge"
								}
								if { [lsearch -exact $covered_clocks($pn) $csvck] < 0 } {
									lappend covered_clocks($pn) $csvck
								}
							}
						} else {
							if { [lsearch -exact $cksrcplist($csvck) $prpin] < 0 } {
								set new_prpin $refckp($csvck)
							} else {
								set new_prpin $prpin
							}
							if { [regexp in $pdir] } {
								set is_tpr 0
								set is_tpf 0
								set tpr [get_timing_path -from [get_ports -quiet $pexpr] -rise_to [get_clocks -quiet $csvck] -slack_lesser_than INFINITY]
								if { [sizeof_collection $tpr] > 0 } {
									set eccet [get_attr -quiet $tpr endpoint_clock_close_edge_type]
									set ecii [get_attr -quiet $tpr endpoint_clock_is_inverted]
									if { $ecii == "" } { set ecii true }
									if { [string match "fall" $eccet] || $ecii } {
										set is_tpf 1
										set slkf [get_attr -quiet $tpr slack]
										set ldf [logic_depth $tpr]
									} else {
										set is_tpr 1
										set slkr [get_attr -quiet $tpr slack]
										set ldr [logic_depth $tpr]
									}
								}
								set tpf [get_timing_path -from [get_ports -quiet $pexpr] -fall_to [get_clocks -quiet $csvck] -slack_lesser_than INFINITY]
								if { [sizeof_collection $tpf] > 0 } {
									set eccet [get_attr -quiet $tpf endpoint_clock_close_edge_type]
									set ecii [get_attr -quiet $tpf endpoint_clock_is_inverted]
									if { $ecii == "" } { set ecii true }
									if { [string match "fall" $eccet] || $ecii } {
										set is_tpf 1
										set slkf [get_attr -quiet $tpf slack]
										set ldf [logic_depth $tpf]
									} else {
										set is_tpr 1
										set slkr [get_attr -quiet $tpf slack]
										set ldr [logic_depth $tpf]
									}
								}

								if { [regexp r $pedge] } {
									if { $is_tpr } {
										lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,r,$new_prpin,$fthpin,$psts,$pudt,$pcmt"
										#lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,r,$new_prpin,$fthpin,$psts,$pudt,"
										lappend cmd1 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,r,$new_prpin,$fthpin,$psts,$pudt,,$ldr"
										foreach_in_collection p [get_ports -quiet $pexpr] {
											set pn [get_object_name $p]
											if { [lsearch -exact $CSVSpecHash($pn) "in $csvck r"] < 0 } {
												lappend CSVSpecHash($pn) "in $csvck r"
											}
											if { [lsearch -exact $covered_clocks($pn) $csvck] < 0 } {
												lappend covered_clocks($pn) $csvck
											}
										}
									} elseif { $is_tpf } {
										set new_pcmt [string map { "EdgeMismatch_r2f" "" "EdgeMismatch_f2r" "" " " "" } $pcmt]
										lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$new_prpin,$fthpin,$psts,$pudt,$new_pcmt EdgeMismatch_r2f"
										#lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$new_prpin,$fthpin,$psts,$pudt,EdgeMismatch_r2f"
										lappend cmd1 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$new_prpin,$fthpin,$psts,$pudt,EdgeMismatch,$ldf,r2f"
										incr num_edge_mismatch
										foreach_in_collection p [get_ports -quiet $pexpr] {
											set pn [get_object_name $p]
											if { [lsearch -exact $CSVSpecHash($pn) "in $csvck f"] < 0 } {
												lappend CSVSpecHash($pn) "in $csvck f"
											}
											if { [lsearch -exact $covered_clocks($pn) $csvck] < 0 } {
												lappend covered_clocks($pn) $csvck
											}
										}
									} else {
										set new_pcmt [string map { "NoTimingPath" "" " " "" } $pcmt]
										lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,$new_pcmt NoTimingPath"
										#lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,NoTimingPath"
										lappend cmd1 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,NoTimingPath"
										incr num_no_path
										foreach_in_collection p [get_ports -quiet $pexpr] {
											set pn [get_object_name $p]
											if { [lsearch -exact $CSVSpecHash($pn) "in $csvck $pedge"] < 0 } {
												lappend CSVSpecHash($pn) "in $csvck $pedge"
											}
											if { [lsearch -exact $covered_clocks($pn) $csvck] < 0 } {
												lappend covered_clocks($pn) $csvck
											}
										}
									}
								} else {
									if { $is_tpf } {
										lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,f,$new_prpin,$fthpin,$psts,$pudt,$pcmt"
										#lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,f,$new_prpin,$fthpin,$psts,$pudt,"
										lappend cmd1 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,f,$new_prpin,$fthpin,$psts,$pudt,,$ldf"
										foreach_in_collection p [get_ports -quiet $pexpr] {
											set pn [get_object_name $p]
											if { [lsearch -exact $CSVSpecHash($pn) "in $csvck f"] < 0 } {
												lappend CSVSpecHash($pn) "in $csvck f"
											}
											if { [lsearch -exact $covered_clocks($pn) $csvck] < 0 } {
												lappend covered_clocks($pn) $csvck
											}
										}
									} elseif { $is_tpr } {
										set new_pcmt [string map { "EdgeMismatch_r2f" "" "EdgeMismatch_f2r" "" " " "" } $pcmt]
										lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$new_prpin,$fthpin,$psts,$pudt,$new_pcmt EdgeMismatch_f2r"
										#lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$new_prpin,$fthpin,$psts,$pudt,EdgeMismatch_f2r"
										lappend cmd1 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$new_prpin,$fthpin,$psts,$pudt,EdgeMismatch,$ldr,f2r"
										incr num_edge_mismatch
										foreach_in_collection p [get_ports -quiet $pexpr] {
											set pn [get_object_name $p]
											if { [lsearch -exact $CSVSpecHash($pn) "in $csvck r"] < 0 } {
												lappend CSVSpecHash($pn) "in $csvck r"
											}
											if { [lsearch -exact $covered_clocks($pn) $csvck] < 0 } {
												lappend covered_clocks($pn) $csvck
											}
										}
									} else {
										set new_pcmt [string map { "NoTimingPath" "" " " "" } $pcmt]
										lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,$new_pcmt NoTimingPath"
										#lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,NoTimingPath"
										lappend cmd1 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,NoTimingPath"
										incr num_no_path
										foreach_in_collection p [get_ports -quiet $pexpr] {
											set pn [get_object_name $p]
											if { [lsearch -exact $CSVSpecHash($pn) "in $csvck $pedge"] < 0 } {
												lappend CSVSpecHash($pn) "in $csvck $pedge"
											}
											if { [lsearch -exact $covered_clocks($pn) $csvck] < 0 } {
												lappend covered_clocks($pn) $csvck
											}
										}
									}
								}
							} else { ; #out
								set is_tpr 0
								set is_tpf 0
								set tpr [get_timing_path -to [get_ports -quiet $pexpr] -rise_from [get_clocks -quiet $csvck] -slack_lesser_than INFINITY]
								if { [sizeof_collection $tpr] > 0 } {
									set scoet [get_attr -quiet $tpr startpoint_clock_open_edge_type]
									set scii  [get_attr -quiet $tpr startpoint_clock_is_inverted]
									if { $scii == "" } { set scii true }
									if { [string match "fall" $scoet] || $scii } {
										set is_tpf 1
										set slkf [get_attr -quiet $tpr slack]
										set ldf [logic_depth $tpr]
									} else {
										set is_tpr 1
										set slkr [get_attr -quiet $tpr slack]
										set ldr [logic_depth $tpr]
									}
								}
								set tpf [get_timing_path -to [get_ports -quiet $pexpr] -fall_from [get_clocks -quiet $csvck] -slack_lesser_than INFINITY]
								if { [sizeof_collection $tpf] > 0 } {
									set scoet [get_attr -quiet $tpf startpoint_clock_open_edge_type]
									set scii  [get_attr -quiet $tpf startpoint_clock_is_inverted]
									if { $scii == "" } { set scii true }
									if { [string match "fall" $scoet] || $scii } {
										set is_tpf 1
										set slkf [get_attr -quiet $tpf slack]
										set ldf [logic_depth $tpf]
									} else {
										set is_tpr 1
										set slkr [get_attr -quiet $tpf slack]
										set ldr [logic_depth $tpf]
									}
								}

								if { [regexp r $pedge] } {
									if { $is_tpr } {
										lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,r,$new_prpin,$fthpin,$psts,$pudt,$pcmt"
										#lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,r,$new_prpin,$fthpin,$psts,$pudt,"
										lappend cmd1 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,r,$new_prpin,$fthpin,$psts,$pudt,,$ldr"
										foreach_in_collection p [get_ports -quiet $pexpr] {
											set pn [get_object_name $p]
											if { [lsearch -exact $CSVSpecHash($pn) "out $csvck r"] < 0 } {
												lappend CSVSpecHash($pn) "out $csvck r"
											}
											if { [lsearch -exact $covered_clocks($pn) $csvck] < 0 } {
												lappend covered_clocks($pn) $csvck
											}
										}
									} elseif { $is_tpf } {
										set new_pcmt [string map { "EdgeMismatch_r2f" "" "EdgeMismatch_f2r" "" " " "" } $pcmt]
										lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$new_prpin,$fthpin,$psts,$pudt,$new_pcmt EdgeMismatch_r2f"
										#lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$new_prpin,$fthpin,$psts,$pudt,EdgeMismatch_r2f"
										lappend cmd1 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$new_prpin,$fthpin,$psts,$pudt,EdgeMismatch,$ldf,r2f"
										incr num_edge_mismatch
										foreach_in_collection p [get_ports -quiet $pexpr] {
											set pn [get_object_name $p]
											if { [lsearch -exact $CSVSpecHash($pn) "out $csvck f"] < 0 } {
												lappend CSVSpecHash($pn) "out $csvck f"
											}
											if { [lsearch -exact $covered_clocks($pn) $csvck] < 0 } {
												lappend covered_clocks($pn) $csvck
											}
										}
									} else {
										set new_pcmt [string map { "NoTimingPath" "" " " "" } $pcmt]
										lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,$new_pcmt NoTimingPath"
										#lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,NoTimingPath"
										lappend cmd1 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,NoTimingPath"
										incr num_no_path
										foreach_in_collection p [get_ports -quiet $pexpr] {
											set pn [get_object_name $p]
											if { [lsearch -exact $CSVSpecHash($pn) "out $csvck $pedge"] < 0 } {
												lappend CSVSpecHash($pn) "out $csvck $pedge"
											}
											if { [lsearch -exact $covered_clocks($pn) $csvck] < 0 } {
												lappend covered_clocks($pn) $csvck
											}
										}
									}
								} else {
									if { $is_tpf } {
										lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,f,$new_prpin,$fthpin,$psts,$pudt,$pcmt"
										#lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,f,$new_prpin,$fthpin,$psts,$pudt,"
										lappend cmd1 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,f,$new_prpin,$fthpin,$psts,$pudt,,$ldf"
										foreach_in_collection p [get_ports -quiet $pexpr] {
											set pn [get_object_name $p]
											if { [lsearch -exact $CSVSpecHash($pn) "out $csvck f"] < 0 } {
												lappend CSVSpecHash($pn) "out $csvck f"
											}
											if { [lsearch -exact $covered_clocks($pn) $csvck] < 0 } {
												lappend covered_clocks($pn) $csvck
											}
										}
									} elseif { $is_tpr } {
										set new_pcmt [string map { "EdgeMismatch_r2f" "" "EdgeMismatch_f2r" "" " " "" } $pcmt]
										lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$new_prpin,$fthpin,$psts,$pudt,$new_pcmt EdgeMismatch_f2r"
										#lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$new_prpin,$fthpin,$psts,$pudt,EdgeMismatch_f2r"
										lappend cmd1 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$new_prpin,$fthpin,$psts,$pudt,EdgeMismatch,$ldr,f2r"
										incr num_edge_mismatch
										foreach_in_collection p [get_ports -quiet $pexpr] {
											set pn [get_object_name $p]
											if { [lsearch -exact $CSVSpecHash($pn) "out $csvck r"] < 0 } {
												lappend CSVSpecHash($pn) "out $csvck r"
											}
											if { [lsearch -exact $covered_clocks($pn) $csvck] < 0 } {
												lappend covered_clocks($pn) $csvck
											}
										}
									} else {
										set new_pcmt [string map { "NoTimingPath" "" " " "" } $pcmt]
										lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,$new_pcmt NoTimingPath"
										#lappend cmd0 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,NoTimingPath"
										lappend cmd1 "$mname,$pexpr,$group,$pdir,$pslk,$pdly,$csvck,$pedge,$prpin,$fthpin,$psts,$pudt,NoTimingPath"
										incr num_no_path
										foreach_in_collection p [get_ports -quiet $pexpr] {
											set pn [get_object_name $p]
											if { [lsearch -exact $CSVSpecHash($pn) "in $csvck $pedge"] < 0 } {
												lappend CSVSpecHash($pn) "in $csvck $pedge"
											}
											if { [lsearch -exact $covered_clocks($pn) $csvck] < 0 } {
												lappend covered_clocks($pn) $csvck
											}
										}
									}
								}
							}
							foreach_in_collection p [get_ports -quiet $pexpr] {
								set pn [get_object_name $p]
								if { [lsearch -exact $covered_port_list $pn] < 0 } {
									lappend covered_port_list $pn
									incr num_covered_pin
								}
							}
						}
					}
				}
			} else {
				lappend cmd0 "$line"
				lappend cmd1 "$line"
			}
		}
	}
	close $in_csv

	## Uncovered Clock Ports
	set num_missing_clk_pin 0
	foreach ckp $clk_pin_list {
		if { [lsearch -exact $covered_clock_port $ckp] < 0 } {
			set pin_dir [get_attr -quiet [get_ports $ckp] direction]
			#set new_pcmt [string map { "MissingClkPin" "" " " "" } $pcmt]
			#lappend cmd0 "$bname,$ckp,clock,$pin_dir,,0,,r,,,DEF,UNACK,$new_pcmt MissingClkPin"
			lappend cmd1 "$bname,$ckp,clock,$pin_dir,,0,,r,,,DEF,UNACK,MissingClkPin"
			incr num_missing_clk_pin
		}
	}

	## Covered Ports : Add extra timing specs
	set num_add_timing_spec 0
	foreach pn $covered_port_list {
		set pdir [get_attr [get_ports $pn] direction]
		set real_clk_list ""
		foreach ckn $intck_list($pn) {
			if { ![regexp (fscan|fbscan|cdcclk|ctfclk_|ctfclk2tclk) $ckn] } {
				if { [regexp (_slow|_div2|_div4|_25) $ckn] } {
					set mckn [lindex [string map { "_slow" " " "_div2" " " "_div4" " " "_25" " " } $ckn] 0]
					if { [lsearch -exact $intck_list($pn) $mckn] < 0 } {
						if { [lsearch -exact $real_clk_list $ckn] < 0 } {
							lappend real_clk_list $ckn
						}
					} else {
						if { [lsearch -exact $real_clk_list $mckn] < 0 } {
							lappend real_clk_list $mckn
						}
					}
				} else {
					if { [lsearch -exact $real_clk_list $ckn] < 0 } {
						lappend real_clk_list $ckn
					}
				}
			}
		}
		foreach d { in out } {
			foreach ckn $real_clk_list {
				foreach e { r f } {
					if { [lsearch -exact $DBSpecHash($pn) "$d $ckn $e"] >= 0 } {
						if { [lsearch -exact $CSVSpecHash($pn) "$d $ckn $e"] < 0 } {
							set is_tpr 0
							set is_tpf 0
							if { [regexp in $d] } {
								set tpr [get_timing_path -from [get_ports -quiet $pn] -rise_to [get_clocks -quiet $ckn] -slack_lesser_than INFINITY]
								if { [sizeof_collection $tpr] > 0 } {
									set eccet [get_attr -quiet $tpr endpoint_clock_close_edge_type]
									set ecii [get_attr -quiet $tpr endpoint_clock_is_inverted]
									if { $ecii == "" } { set ecii true }
									if { [string match "fall" $eccet] || $ecii } {
										set is_tpf 1
										set slkf [get_attr -quiet $tpr slack]
										set ldf [logic_depth $tpr]
									} else {
										set is_tpr 1
										set slkr [get_attr -quiet $tpr slack]
										set ldr [logic_depth $tpr]
									}
								}
								set tpf [get_timing_path -from [get_ports -quiet $pn] -fall_to [get_clocks -quiet $ckn] -slack_lesser_than INFINITY]
								if { [sizeof_collection $tpf] > 0 } {
									set eccet [get_attr -quiet $tpf endpoint_clock_close_edge_type]
									set ecii [get_attr -quiet $tpf endpoint_clock_is_inverted]
									if { $ecii == "" } { set ecii true }
									if { [string match "fall" $eccet] || $ecii } {
										set is_tpf 1
										set slkf [get_attr -quiet $tpf slack]
										set ldf [logic_depth $tpf]
									} else {
										set is_tpr 1
										set slkr [get_attr -quiet $tpf slack]
										set ldr [logic_depth $tpf]
									}
								}
							} else {
								set tpr [get_timing_path -to [get_ports -quiet $pn] -rise_from [get_clocks -quiet $ckn] -slack_lesser_than INFINITY]
								if { [sizeof_collection $tpr] > 0 } {
									set scoet [get_attr -quiet $tpr startpoint_clock_open_edge_type]
									set scii  [get_attr -quiet $tpr startpoint_clock_is_inverted]
									if { $scii == "" } { set scii true }
									if { [string match "fall" $scoet] || $scii } {
										set is_tpf 1
										set slkf [get_attr -quiet $tpr slack]
										set ldf [logic_depth $tpr]
									} else {
										set is_tpr 1
										set slkr [get_attr -quiet $tpr slack]
										set ldr [logic_depth $tpr]
									}
								}
								set tpf [get_timing_path -to [get_ports -quiet $pn] -fall_from [get_clocks -quiet $ckn] -slack_lesser_than INFINITY]
								if { [sizeof_collection $tpf] > 0 } {
									set scoet [get_attr -quiet $tpf startpoint_clock_open_edge_type]
									set scii  [get_attr -quiet $tpf startpoint_clock_is_inverted]
									if { $scii == "" } { set scii true }
									if { [string match "fall" $scoet] || $scii } {
										set is_tpf 1
										set slkf [get_attr -quiet $tpf slack]
										set ldf [logic_depth $tpf]
									} else {
										set is_tpr 1
										set slkr [get_attr -quiet $tpf slack]
										set ldr [logic_depth $tpf]
									}
								}
							}

							if { ( [regexp r $e] && $is_tpr ) || ( [regexp f $e] && $is_tpf ) } {
								if { [regexp r $e] } {
									set ld $ldr
									set new_slk $slkr
								} else {
									set ld $ldf
									set new_slk $slkf
								}
								set new_pdly [expr (($ld+1)*$dpll)]
								set dly_src by_logic_depth
								set min_bgt [expr ( [get_attr -quiet [get_clocks $ckn] period] * 0.1 )]
								if { $new_pdly < $min_bgt } {
									set new_pdly $min_bgt
									set dly_src by_min_budget_10p
								}
								lappend cmd0 "$bname,$pn,data,$d,$new_slk,$new_pdly,$ckn,$e,$refckp($ckn),,DEF,UNACK,AddTimingSpec"
								lappend cmd1 "$bname,$pn,data,$d,$new_slk,$new_pdly,$ckn,$e,$refckp($ckn),,DEF,UNACK,AddTimingSpec,$ld,$dly_src"
								incr num_add_timing_spec
							}
						}
					}
				}
			}
		}
	}

	## Uncovered Ports
	set num_new_spec 0
	foreach pn $data_pin_list {
		set is_covered 0
		set pdir [get_attr -quiet [get_ports $pn] direction]
		if { [lsearch -exact $covered_port_list $pn] < 0 } {
			set real_clk_list ""
			foreach ckn $intck_list($pn) {
				if { ![regexp (fscan|fbscan|cdcclk|ctfclk_|ctfclk2tclk) $ckn] } {
					if { [regexp (_slow|_div2|_div4|_25) $ckn] } {
						set mckn [lindex [string map { "_slow" " " "_div2" " " "_div4" " " "_25" " " } $ckn] 0]
						if { [lsearch -exact $intck_list($pn) $mckn] < 0 } {
							if { [lsearch -exact $real_clk_list $ckn] < 0 } {
								lappend real_clk_list $ckn
							}
						} else {
							if { [lsearch -exact $real_clk_list $mckn] < 0 } {
								lappend real_clk_list $mckn
							}
						}
					} else {
						lappend real_clk_list $ckn
					}
				}
			}
			foreach d { in out } {
				foreach ckn $real_clk_list {
					foreach e { r f } {
						if { [lsearch -exact $DBSpecHash($pn) "$d $ckn $e"] >= 0 } {
							set is_tpr 0
							set is_tpf 0
							if { [regexp in $d] } {
								set tpr [get_timing_path -from [get_ports -quiet $pn] -rise_to [get_clocks -quiet $ckn] -slack_lesser_than INFINITY]
								if { [sizeof_collection $tpr] > 0 } {
									set eccet [get_attr -quiet $tpr endpoint_clock_close_edge_type]
									set ecii [get_attr -quiet $tpr endpoint_clock_is_inverted]
									if { $ecii == "" } { set ecii true }
									if { [string match "fall" $eccet] || $ecii } {
										set is_tpf 1
										set slkf [get_attr -quiet $tpr slack]
										set ldf [logic_depth $tpr]
									} else {
										set is_tpr 1
										set slkr [get_attr -quiet $tpr slack]
										set ldr [logic_depth $tpr]
									}
								}
								set tpf [get_timing_path -from [get_ports -quiet $pn] -fall_to [get_clocks -quiet $ckn] -slack_lesser_than INFINITY]
								if { [sizeof_collection $tpf] > 0 } {
									set eccet [get_attr -quiet $tpf endpoint_clock_close_edge_type]
									set ecii [get_attr -quiet $tpf endpoint_clock_is_inverted]
									if { $ecii == "" } { set ecii true }
									if { [string match "fall" $eccet] || $ecii } {
										set is_tpf 1
										set slkf [get_attr -quiet $tpf slack]
										set ldf [logic_depth $tpf]
									} else {
										set is_tpr 1
										set slkr [get_attr -quiet $tpf slack]
										set ldr [logic_depth $tpf]
									}
								}
							} else {
								set tpr [get_timing_path -to [get_ports -quiet $pn] -rise_from [get_clocks -quiet $ckn] -slack_lesser_than INFINITY]
								if { [sizeof_collection $tpr] > 0 } {
									set scoet [get_attr -quiet $tpr startpoint_clock_open_edge_type]
									set scii  [get_attr -quiet $tpr startpoint_clock_is_inverted]
									if { $scii == "" } { set scii true }
									if { [string match "fall" $scoet] || $scii } {
										set is_tpf 1
										set slkf [get_attr -quiet $tpr slack]
										set ldf [logic_depth $tpr]
									} else {
										set is_tpr 1
										set slkr [get_attr -quiet $tpr slack]
										set ldr [logic_depth $tpr]
									}
								}
								set tpf [get_timing_path -to [get_ports -quiet $pn] -fall_from [get_clocks -quiet $ckn] -slack_lesser_than INFINITY]
								if { [sizeof_collection $tpf] > 0 } {
									set scoet [get_attr -quiet $tpf startpoint_clock_open_edge_type]
									set scii  [get_attr -quiet $tpf startpoint_clock_is_inverted]
									if { $scii == "" } { set scii true }
									if { [string match "fall" $scoet] || $scii } {
										set is_tpf 1
										set slkf [get_attr -quiet $tpf slack]
										set ldf [logic_depth $tpf]
									} else {
										set is_tpr 1
										set slkr [get_attr -quiet $tpf slack]
										set ldr [logic_depth $tpf]
									}
								}
							}

							if { ( [regexp r $e] && $is_tpr ) || ( [regexp f $e] && $is_tpf ) } {
								if { [regexp r $e] } {
									set ld $ldr
									set new_slk $slkr
								} else {
									set ld $ldf
									set new_slk $slkf
								}
								set new_pdly [expr (($ld+1)*$dpll)]
								set dly_src by_logic_depth
								set min_bgt [expr ( [get_attr -quiet [get_clocks $ckn] period] * 0.1 )]
								if { $new_pdly < $min_bgt } {
									set new_pdly $min_bgt
									set dly_src by_min_budget_10p
								}
								lappend cmd0 "$bname,$pn,data,$d,$new_slk,$new_pdly,$ckn,$e,$refckp($ckn),,DEF,UNACK,UncoveredPin"
								lappend cmd1 "$bname,$pn,data,$d,$new_slk,$new_pdly,$ckn,$e,$refckp($ckn),,DEF,UNACK,UncoveredPin,$ld,$dly_src"
								set is_covered 1
								incr num_new_spec
							}
						}
					}
				}
			}
		} else {
			set is_covered 1
		}
		if { !$is_covered } {
			if { [regexp in $pdir] } {
				lappend cmd0 "$bname,$pn,data,in,,200,default_clk,r,default_clk,,DEF,UNACK,UncoveredPinDummy"
				lappend cmd1 "$bname,$pn,data,in,,200,default_clk,r,default_clk,,DEF,UNACK,UncoveredPinDummy,,NoPath"
			} else {
				lappend cmd0 "$bname,$pn,data,out,,200,default_clk,r,default_clk,,DEF,UNACK,UncoveredPinDummy"
				lappend cmd1 "$bname,$pn,data,out,,200,default_clk,r,default_clk,,DEF,UNACK,UncoveredPinDummy,,NoPath"
			}
		}
	}

	## Uncovered Feedthrough Paths
	set num_new_feedthru 0
	##-- Get Feedthrough timing paths
	set ft_path [get_feedthrough_ports]
	set num_total_feedthru [llength $ft_path]

	set num_clock_feedthru 0
	set num_data_feedthru 0
	foreach ft $ft_path {
		set ftin [lindex $ft 0]
		set ftout [lindex $ft 1]
		if { [lsearch -exact $clk_pin_list $ftin] < 0 && [lsearch -exact $clk_pin_list $ftout] < 0 } {
			incr num_data_feedthru
		} else {
			incr num_clock_feedthru
		}
	}
	set num_covered_feedthru 0
	foreach ft $ft_path {
		if { [lsearch -exact $covered_feedthru_path $ft] < 0 } {
			set ftin [lindex $ft 0]
			set ftout [lindex $ft 1]
			set tp [get_timing_path -from [get_ports -quiet $ftin] -to [get_ports -quiet $ftout] -slack_lesser_than INFINITY]
			if { [sizeof_collection $tp] > 0 } {
				set new_slk [get_attr -quiet $tp slack]
				set ld [logic_depth $tp]
				#set x_ftin [format "%.0f" [get_attr -quiet [get_ports -quiet $ftin] x_coordinate]]
				set x_ftin [get_attr -quiet [get_ports -quiet $ftin] x_coordinate]
				#set y_ftin [format "%.0f" [get_attr -quiet [get_ports -quiet $ftin] y_coordinate]]
				set y_ftin [get_attr -quiet [get_ports -quiet $ftin] y_coordinate]
				#set x_ftout [format "%.0f" [get_attr -quiet [get_ports -quiet $ftout] x_coordinate]]
				set x_ftout [get_attr -quiet [get_ports -quiet $ftout] x_coordinate]
				#set y_ftout [format "%.0f" [get_attr -quiet [get_ports -quiet $ftout] y_coordinate]]
				set y_ftout [get_attr -quiet [get_ports -quiet $ftout] y_coordinate]
				if { $x_ftin != "" && $y_ftin != "" && $x_ftout != "" && $y_ftout != "" && $x_ftin < INFINITY && $y_ftin < INFINITY && $x_ftout < INFINITY && $y_ftout < INFINITY } {
					set MD [expr ( abs($x_ftout-$x_ftin) + abs($y_ftout-$y_ftin) )]
				} else {
					set MD 400
				}
				#set new_pdly [format "%.0f" [expr (($MD*$dpum/1000)+($ld+1)*$dpll)]]
				set new_pdly [expr (($MD*$dpum/1000)+($ld+1)*$dpll)]
				set dly_src by_logic_depth_n_md
				## Priya asked max feedthrough delay is 500ps for new feedthrough paths.
				if { $new_pdly > 500 } {
					set new_pdly 500
					set dly_src by_max_dly_500
				} elseif { $new_pdly < 100 } {
					set new_pdly 100
					set dly_src by_min_dly_100
				}
				if { [sizeof_collection [get_attr -quiet [get_ports -quiet $ftin] clocks]] > 0 || [sizeof_collection [get_attr -quiet [get_ports -quiet $ftout] clocks]] > 0 } {
					lappend cmd0 "$bname,$ftin,clock,in,$new_slk,$new_pdly,ck_feedthru,r,,$ftout,DEF,UNACK,UncoveredFeedthroughPath"
					lappend cmd1 "$bname,$ftin,clock,in,$new_slk,$new_pdly,ck_feedthru,r,,$ftout,DEF,UNACK,UncoveredFeedthroughPath,$ld,$dly_src"
				} else {
					lappend cmd0 "$bname,$ftin,data,in,$new_slk,$new_pdly,ck_feedthru,r,,$ftout,DEF,UNACK,UncoveredFeedthroughPath"
					lappend cmd1 "$bname,$ftin,data,in,$new_slk,$new_pdly,ck_feedthru,r,,$ftout,DEF,UNACK,UncoveredFeedthroughPath,$ld,$dly_src"
				}
				incr num_new_feedthru
			}
		} else {
			incr num_covered_feedthru
		}
	}
	#set num_uncovered_feedthru [expr ( $num_data_feedthru - $num_covered_feedthru )]
	if { $num_covered_feedthru > $num_total_feedthru } { set num_covered_feedthru $num_total_feedthru }
	set num_uncovered_feedthru [expr ( $num_total_feedthru - $num_covered_feedthru )]
	if { $num_uncovered_feedthru < 0 } { set num_uncovered_feedthru 0 }

	set out0 [open $ofile0 w]
	puts $out0 "Module,Port,PortType,Dir,Slack,Delay(ps),RefClock,RefClkEdge,RefClockPin,FeedthruPort,Status,Update,Comment"
	foreach c $cmd0 {
		puts $out0 "$c"
	}
	close $out0

	set out1 [open $ofile1 w]
	puts $out1 "Module,Port,PortType,Dir,Slack,Delay(ps),RefClock,RefClkEdge,RefClockPin,FeedthruPort,Status,Update,Comment,LogicDepth,ETC"
	foreach c $cmd1 {
		puts $out1 "$c"
	}
	close $out1

	set out10 [open $ofile10 w]
	puts $out10 "Block,TotalPin,ClockPin,DataPin,CoveredPin,UncoveredPin,PinCoverage(%),TotalFth,ClockFth,DataFth,CoveredFth,UncoveredFth,FthCoverage(%),EdgeMismatch,MissingClkPin,EmptyModule,ModuleNotMatched,PinNotExist,IsNotClkPin,IsClkPin,InoutDir,WrongDir,WrongDelay,WrongClock,EmptyClk,NoClk,DummyClk,WrongEdge,FthPinNotExist,NoFthPath,NoTimPath,AddTimingSpec,NewSpec,NewFeedthru,RemovedSpec"
	if { $num_covered_pin > $num_data_pin } { set num_covered_pin $num_data_pin }
	set num_uncovered_pin [expr ( $num_data_pin - $num_covered_pin )]
	if { $num_uncovered_pin < 0 } { set num_uncovered_pin 0 }
	if { $num_data_pin > 0 } {
		set pin_coverage [expr ( 100 * $num_covered_pin / $num_data_pin )]
	} else {
		set pin_coverage 100
	}
	if { $num_total_feedthru > 0 } {
		set feedthru_coverage [expr ( 100 * $num_covered_feedthru / $num_total_feedthru )]
	} else {
		set feedthru_coverage 100
	}
	puts $out10 "$bname,$num_total_pin,$num_clock_pin,$num_data_pin,$num_covered_pin,$num_uncovered_pin,$pin_coverage,$num_total_feedthru,$num_clock_feedthru,$num_data_feedthru,$num_covered_feedthru,$num_uncovered_feedthru,$feedthru_coverage,$num_edge_mismatch,$num_missing_clk_pin,$num_empty_module,$num_module_not_matched,$num_pin_not_exist,$num_is_not_clock_pin,$num_is_clock_pin,$num_inout_direction,$num_wrong_direction,$num_wrong_delay,$num_wrong_clock,$num_empty_clock,$num_no_clock,$num_dummy_clock,$num_wrong_edge_name,$num_fth_pin_not_exist,$num_no_fth_path,$num_no_path,$num_add_timing_spec,$num_new_spec,$num_new_feedthru,$num_removed_spec"
	close $out10
}
define_proc_attributes spec_quality_check -info "Generate Arch Spec from DB for each signal." \
    -define_args \
    {
		{-in "Input file" "file" string optional}
		{-block "Block name" "module" string optional}
		{-shell "Shell type" "pt|fc|dc|icc" string optional}
		{-delay_per_logic "Delay per logic level" "ps" string optional}
		{-delay_per_um "Delay per um" "ps" string optional}
		{-out "Output file" "file" string optional}
	}

##------------------------------------------------------------------------------------------------------------
##-- Procedure : gen_raw_spec
##-- Description : Generate RAW Spec from DB
##------------------------------------------------------------------------------------------------------------
proc gen_raw_spec { args } {
	set results(-block) temp
	set results(-shell) pt_shell
	set results(-delay_per_logic) 25
	set results(-delay_per_um) 0.45
	set results(-out) ""
    parse_proc_arguments -args $args results
	set bname $results(-block)
	set shell_type $results(-shell)
	set dpll $results(-delay_per_logic)
	set dpum $results(-delay_per_um)
	set ofile $results(-out)

	if { $ofile == "" } {
		set ofile ./$bname.gen_raw_spec.csv
	}
	set ofile0 $ofile
	set ofile4 [string map { ".csv" ".ClockPin.list" } $ofile]
	set ofile5 [string map { ".csv" ".EdgeBoth.list" } $ofile]
	set ofile6 [string map { ".csv" ".EdgeFall.list" } $ofile]

	set db_pin_list ""
	set data_pin_list ""
	set clk_pin_list ""

	##-- Get data signal list & internal relevant clock list on each signal
	set num_total_pin [sizeof_collection [get_ports]]
	set out4 [open $ofile4 w]
	set out_ioc [open ./$bname.ioc.tcl w]
	if { [sizeof_collection [get_clocks -quiet ck_feedthru]] == 0 } {
		puts $out_ioc "create_clock -name ck_feedthru -add -period 1000 -waveform {0 500}"
	}
	foreach_in_collection p [get_ports] {
		set pname [get_attr -quiet $p full_name]
		lappend db_pin_list $pname
		set pdir [get_attr -quiet $p direction]
		if { [string match in $pdir] } {
			puts $out_ioc "set_input_delay 0 -add -clock ck_feedthru \[get_ports $pname\]"
		}
		if { [string match out $pdir] } {
			puts $out_ioc "set_output_delay 0 -add -clock ck_feedthru \[get_ports $pname\]"
		}
		set clk_on_port($pname) [get_attr -quiet [get_ports $pname] clocks]
		if { [sizeof_collection $clk_on_port($pname)] == 0 } {
			lappend data_pin_list $pname

			## Get internal related clock list.
			## Generated clock will be ignored when its master clock is in clock list.
			set pre_intck_list($pname) ""
			if { [regexp in $pdir] } {
				set msg_intck [sa_get_int_clk_on_port $pname in]
				set ick_list [lindex $msg_intck 0]
				foreach ick $ick_list {
					set intck [string map { _virtual "" _VIRTUAL "" } $ick]
					set mck $intck
					while { [get_attr -quiet [get_clocks -quiet $mck] is_generated] } {
						if { [sizeof_collection [get_attr -quiet [get_clocks $mck] master_clock]] > 0 } {
							set mck [get_attr -quiet [get_attr -quiet [get_clocks $mck] master_clock] full_name]
						} else {
							break;
						}
					}
					if { [lsearch $ick_list $mck] < 0 } {
						if { [lsearch -exact $pre_intck_list($pname) $intck] < 0 } {
							lappend pre_intck_list($pname) $intck
						}
					} else {
						if { [lsearch -exact $pre_intck_list($pname) $mck] < 0 } {
							lappend pre_intck_list($pname) $mck
						}
					}
				}
			}
			if { [regexp out $pdir] } {
				set msg_intck [sa_get_int_clk_on_port $pname out]
				set ick_list [lindex $msg_intck 0]
				foreach ick $ick_list {
					set intck [string map { _virtual "" _VIRTUAL "" } $ick]
					set mck $intck
					while { [get_attr -quiet [get_clocks -quiet $mck] is_generated] } {
						if { [sizeof_collection [get_attr -quiet [get_clocks $mck] master_clock]] > 0 } {
							set mck [get_attr -quiet [get_attr -quiet [get_clocks $mck] master_clock] full_name]
						} else {
							break;
						}
					}
					if { [lsearch $ick_list $mck] < 0 } {
						if { [lsearch -exact $pre_intck_list($pname) $intck] < 0 } {
							lappend pre_intck_list($pname) $intck
						}
					} else {
						if { [lsearch -exact $pre_intck_list($pname) $mck] < 0 } {
							lappend pre_intck_list($pname) $mck
						}
					}
				}
			}

			## Drop tclk_25 when tclk is in the clock list.
			## Drop ctfclk_slow when ctfclk is in the clock list.
			## Drop *_mcr clocks.
			## Drop visa_serstb_*_vdiv2 clocks.
			set pre2_intck_list($pname) ""
			foreach pre_intck $pre_intck_list($pname) {
				if { ![string match "*_mcr" $pre_intck] && ![string match "visa_serstb_*_vdiv2" $pre_intck] } {
					if { [regexp tclk_25 $pre_intck] } {
						set pre_intck_fast [string map { "tclk_25" "tclk" } $pre_intck]
						if { [lsearch -exact $pre_intck_list($pname) $pre_intck_fast] < 0 } {
							lappend pre2_intck_list($pname) $pre_intck
						}
					} elseif { [regexp ctfclk_slow $pre_intck] } {
						set pre_intck_fast [string map { "ctfclk_slow" "ctfclk" } $pre_intck]
						if { [lsearch -exact $pre_intck_list($pname) $pre_intck_fast] < 0 } {
							lappend pre2_intck_list($pname) $pre_intck
						}
					} else {
						lappend pre2_intck_list($pname) $pre_intck
					}
				}
			}

			## Remove fscan|fbscan clocks from clock list.
			## If there is no other function clock, keep fscan|fbscan clocks.
			set num_pre_intck_wo_fscan 0
			foreach pre_intck $pre2_intck_list($pname) {
				if { ![regexp (fscan|fbscan) $pre_intck] } {
					incr num_pre_intck_wo_fscan
				}
			}
			if { $num_pre_intck_wo_fscan > 0 } {
				set intck_list($pname) ""
				foreach pre_intck $pre2_intck_list($pname) {
					if { ![regexp (fscan|fbscan) $pre_intck] } {
						lappend intck_list($pname) $pre_intck
					}
				}
			} else {
				set intck_list($pname) $pre2_intck_list($pname)
			}
		} else {
			lappend clk_pin_list $pname
			puts $out4 "$pname : [get_object_name $clk_on_port($pname)]"
			set intck_list($pname) ""
		}
		set covered_clocks($pname) ""
		foreach ck $intck_list($pname) {
			if { [regexp in $pdir] } {
				puts $out_ioc "set_input_delay 10 -add -clock $ck \[get_ports $pname\]"
			}
			if { [regexp out $pdir] } {
				puts $out_ioc "set_output_delay 10 -add -clock $ck \[get_ports $pname\]"
			}
		}
	}
	close $out_ioc
	close $out4
	set num_clock_pin [llength $clk_pin_list]
	set num_data_pin [expr ($num_total_pin - $num_clock_pin)]

	##-- Get Reference Clock Pin
	foreach_in_collection ck [get_clocks] {
		set ckn [get_object_name $ck]
		set refckp($ckn) $ckn
		set cksrcplist($ckn) ""
		foreach_in_collection sp [get_attr -quiet $ck sources] {
			set spn [get_object_name $sp]
			if { [string first / $spn] < 0 } {
				lappend cksrcplist($ckn) $spn
			}
		}
		if { [llength $cksrcplist($ckn)] > 0 } {
			set refckp($ckn) [lindex $cksrcplist($ckn) 0]
		}
		set prd($ckn) [get_attr $ck period]
	}

	##-- Apply IOC for fc_shell
	if { [regexp fc $shell_type] } {
		source ./$bname.ioc.tcl
		update_timing
	}

	##-- Get Spec Hash
	set out5 [open $ofile5 w]
	set out6 [open $ofile6 w]
	set out [open $ofile w]
	puts $out "Module,Port,PortType,Dir,Slack,Delay(ps),RefClock,RefClkEdge,RefClockPin,FeedthruPort,Status,Update,Comment,LogicDepth,X_FTI,Y_FTI,X_FTO,Y_FTO,MD"
	foreach pn $data_pin_list {
		set DBSpecHash($pn) ""
		set CSVSpecHash($pn) ""
		set pdir [get_attr -quiet [get_ports $pn] direction]
		if { [regexp in $pdir] } {
			foreach ckn $intck_list($pn) {
				set is_tpr 0
				set is_tpf 0
				set tpr [get_timing_path -from [get_ports -quiet $pn] -rise_to [get_clocks -quiet $ckn] -slack_lesser_than INFINITY]
				if { [sizeof_collection $tpr] > 0 } {
					set eccet [get_attr -quiet $tpr endpoint_clock_close_edge_type]
					set ecii [get_attr -quiet $tpr endpoint_clock_is_inverted]
					if { $ecii == "" } { set ecii true }
					set ld [logic_depth $tpr]
					set new_pdly [expr (($ld+1)*$dpll+$prd($ckn)*0.01)]
					if { [string match "fall" $eccet] || $ecii } {
						set is_tpf 1
						if { [lsearch -exact $DBSpecHash($pn) "in $ckn f"] < 0 } {
							lappend DBSpecHash($pn) "in $ckn f"
							puts $out "$bname,$pn,data,in,,$new_pdly,$ckn,f,$refckp($ckn),,DEF,UNACK,,$ld,"
						}
					} else {
						set is_tpr 1
						if { [lsearch -exact $DBSpecHash($pn) "in $ckn r"] < 0 } {
							lappend DBSpecHash($pn) "in $ckn r"
							puts $out "$bname,$pn,data,in,,$new_pdly,$ckn,r,$refckp($ckn),,DEF,UNACK,,$ld,"
						}
					}
				}
				set tpf [get_timing_path -from [get_ports -quiet $pn] -fall_to [get_clocks -quiet $ckn] -slack_lesser_than INFINITY]
				if { [sizeof_collection $tpf] > 0 } {
					set eccet [get_attr -quiet $tpf endpoint_clock_close_edge_type]
					set ecii [get_attr -quiet $tpf endpoint_clock_is_inverted]
					if { $ecii == "" } { set ecii true }
					set ld [logic_depth $tpf]
					set new_pdly [expr (($ld+1)*$dpll+$prd($ckn)*0.01)]
					if { [string match "fall" $eccet] || $ecii } {
						set is_tpf 1
						if { [lsearch -exact $DBSpecHash($pn) "in $ckn f"] < 0 } {
							lappend DBSpecHash($pn) "in $ckn f"
							puts $out "$bname,$pn,data,in,,$new_pdly,$ckn,f,$refckp($ckn),,DEF,UNACK,,$ld,"
						}
					} else {
						set is_tpr 1
						if { [lsearch -exact $DBSpecHash($pn) "in $ckn r"] < 0 } {
							lappend DBSpecHash($pn) "in $ckn r"
							puts $out "$bname,$pn,data,in,,$new_pdly,$ckn,r,$refckp($ckn),,DEF,UNACK,,$ld,"
						}
					}
				}
				if { $is_tpf } {
					if { $is_tpr } {
						puts $out5 "-from $pn -to $ckn"
					} else {
						puts $out6 "-from $pn -to $ckn"
					}
				}
			}
		}
		if { [regexp out $pdir] } {
			foreach ckn $intck_list($pn) {
				set is_tpr 0
				set is_tpf 0
				set tpr [get_timing_path -to [get_ports -quiet $pn] -rise_from [get_clocks -quiet $ckn] -slack_lesser_than INFINITY]
				if { [sizeof_collection $tpr] > 0 } {
					set scoet [get_attr -quiet $tpr startpoint_clock_open_edge_type]
					set scii  [get_attr -quiet $tpr startpoint_clock_is_inverted]
					if { $scii == "" } { set scii true }
					set ld [logic_depth $tpr]
					set new_pdly [expr (($ld+1)*$dpll+$prd($ckn)*0.01)]
					if { [string match "fall" $scoet] || $scii } {
						set is_tpf 1
						if { [lsearch -exact $DBSpecHash($pn) "out $ckn f"] < 0 } {
							lappend DBSpecHash($pn) "out $ckn f"
							puts $out "$bname,$pn,data,out,,$new_pdly,$ckn,f,$refckp($ckn),,DEF,UNACK,,$ld,"
						}
					} else {
						set is_tpr 1
						if { [lsearch -exact $DBSpecHash($pn) "out $ckn r"] < 0 } {
							lappend DBSpecHash($pn) "out $ckn r"
							puts $out "$bname,$pn,data,out,,$new_pdly,$ckn,r,$refckp($ckn),,DEF,UNACK,,$ld,"
						}
					}
				}
				set tpf [get_timing_path -to [get_ports -quiet $pn] -fall_from [get_clocks -quiet $ckn] -slack_lesser_than INFINITY]
				if { [sizeof_collection $tpf] > 0 } {
					set scoet [get_attr -quiet $tpf startpoint_clock_open_edge_type]
					set scii  [get_attr -quiet $tpf startpoint_clock_is_inverted]
					if { $scii == "" } { set scii true }
					set ld [logic_depth $tpf]
					set new_pdly [expr (($ld+1)*$dpll+$prd($ckn)*0.01)]
					if { [string match "fall" $scoet] || $scii } {
						set is_tpf 1
						if { [lsearch -exact $DBSpecHash($pn) "out $ckn f"] < 0 } {
							lappend DBSpecHash($pn) "out $ckn f"
							puts $out "$bname,$pn,data,out,,$new_pdly,$ckn,f,$refckp($ckn),,DEF,UNACK,,$ld,"
						}
					} else {
						set is_tpr 1
						if { [lsearch -exact $DBSpecHash($pn) "out $ckn r"] < 0 } {
							lappend DBSpecHash($pn) "out $ckn r"
							puts $out "$bname,$pn,data,out,,$new_pdly,$ckn,r,$refckp($ckn),,DEF,UNACK,,$ld,"
						}
					}
				}
				if { $is_tpf } {
					if { $is_tpr } {
						puts $out5 "-to $pn -from $ckn"
					} else {
						puts $out6 "-to $pn -from $ckn"
					}
				}
			}
		}
	}
	close $out5
	close $out6

	set ft_path [get_feedthrough_ports]
	foreach ft $ft_path {
		set ftin [lindex $ft 0]
		set ftout [lindex $ft 1]
		set tp [get_timing_path -from [get_ports -quiet $ftin] -to [get_ports -quiet $ftout] -slack_lesser_than INFINITY]
		if { [sizeof_collection $tp] > 0 } {
			set ld [logic_depth $tp]
			set x_ftin [get_attr -quiet [get_ports -quiet $ftin] x_coordinate]
			set y_ftin [get_attr -quiet [get_ports -quiet $ftin] y_coordinate]
			set x_ftout [get_attr -quiet [get_ports -quiet $ftout] x_coordinate]
			set y_ftout [get_attr -quiet [get_ports -quiet $ftout] y_coordinate]
			if { $x_ftin != "" && $y_ftin != "" && $x_ftout != "" && $y_ftout != "" && $x_ftin < INFINITY && $y_ftin < INFINITY && $x_ftout < INFINITY && $y_ftout < INFINITY } {
				set MD [expr ( abs($x_ftout-$x_ftin) + abs($y_ftout-$y_ftin) )]
			} else {
				set MD 400
			}
			set new_pdly [expr (($MD*$dpum/1000)+($ld+1)*$dpll)]
			set dly_src by_logic_depth_n_md
			if { $new_pdly > 500 } {
				set new_pdly 500
				set dly_src by_max_dly_500
			} elseif { $new_pdly < 100 } {
				set new_pdly 100
				set dly_src by_min_dly_100
			}
			puts $out "$bname,$ftin,data,in,,$new_pdly,ck_feedthru,r,ck_feedthru,$ftout,DEF,UNACK,$dly_src,$ld,$x_ftin,$y_ftin,$x_ftout,$y_ftout,$MD"
		}
	}
	close $out
}
define_proc_attributes gen_raw_spec -info "Generate RAW Spec from DB for each signal." \
    -define_args \
    {
		{-block "Block name" "module" string optional}
		{-shell "Shell type" "pt|fc|dc|icc" string optional}
		{-delay_per_logic "Delay per logic level" "ps" string optional}
		{-delay_per_um "Delay per um" "ps" string optional}
		{-out "Output file" "file" string optional}
	}

##------------------------------------------------------------------------------------------------------------
##-- Procedure : logic_depth
##-- Description : Get logic depth excluding buffer and inverter.
##------------------------------------------------------------------------------------------------------------
proc logic_depth { tp } {
	set sttpt [get_object_name [get_attr -quiet $tp startpoint]]
	set endpt [get_object_name [get_attr -quiet $tp endpoint]]
	set pts [get_attr -quiet $tp points]
	set ld 0
	set sig_trace 0
	set cell_list ""
	foreach_in_collection pt $pts {
		set ptn [get_attr [get_attr $pt object] full_name]
		if { ![string compare $ptn $endpt] } {
			set sig_trace 0
		}
		if { $sig_trace } {
			set c [get_cells -quiet -of [get_pins -quiet $ptn]]
			set cn [get_object_name $c]
			if { [lsearch -exact $cell_list $cn] < 0 } {
				if { [sizeof_collection [get_pins -quiet $cn/*]] > 2 } {
					incr ld
				}
				lappend cell_list $cn
			}
		}
		if { ![string compare $ptn $sttpt] } {
			set sig_trace 1
		}
		#echo "$ptn , $ld"
	}
	return $ld
}

##-- Procedure : sa_get_int_clk_on_port
##-- Description : Get internal clocks
##------------------------------------------------------------------------------------------------------------
proc sa_get_int_clk_on_port { pname pdir } {
	set msg ""
	if { [regexp in $pdir] } {
		set int_seq_cells [get_cells -quiet -of_objects [all_fanout -quiet -from [get_ports $pname] -flat -endpoints_only] -filter "is_sequential"]
	} else {
		set int_seq_cells [get_cells -quiet -of_objects [all_fanin -quiet -to [get_ports $pname] -flat -startpoints_only] -filter "is_sequential"]
	}
	set num_seq_cells [sizeof_collection $int_seq_cells]
	if { $num_seq_cells > 0 } {
		set tar_ck_pins [filter_collection [get_pins -of_objects $int_seq_cells] is_clock_pin]
		if { [sizeof_collection $tar_ck_pins] > 0 } {
			set intck_pre [get_attr -quiet [get_attr -quiet $tar_ck_pins clocks] full_name]
		} else {
			puts "-W- There are sequntial cells but no internal clocks. : $pname"
			set intck_pre ""
		}
	} else {
		puts "-I- No internal sequential cell. No internal clocks. : $pname"
		set intck_pre ""
	}

	set intck_pre2 [string map { _virtual "" _VIRTUAL "" } $intck_pre]
	set intck ""
	set intck_fscan ""
	foreach ck $intck_pre2 {
		#if { [string match "VISA_*" $ck] } { set ck visaclk }
		if { [string first / $ck] < 0 && [lsearch -exact $intck $ck] < 0 } {
			if { [regexp (fscan|fbscan) $ck] } {
				lappend intck_fscan $ck
			} else {
				lappend intck $ck
			}
		}
	}
	if { [llength $intck] > 0 } {
		lappend msg $intck
	} else {
		lappend msg $intck_fscan
	}
	lappend msg $num_seq_cells
	return $msg
}

##------------------------------------------------------------------------------------------------------------
##-- Procedure : get_feedthrough_ports
##-- Description : Find feedthrough paths
##------------------------------------------------------------------------------------------------------------
proc get_feedthrough_ports { } {
	set ft_path ""
	foreach_in_collection p [all_outputs] {
		set OutPort [get_object_name $p]
		foreach_in_collection q [all_fanin -quiet -to $OutPort -flat -startpoints_only] {
			set InPort [get_object_name $q]
			if { [string first / $InPort] < 0 } {
				if { [string compare $OutPort $InPort] != 0 } {
					lappend ft_path "$InPort $OutPort"
				}
			}
		}
	}
	return $ft_path
}

############################################################################################################
##-- Generate port list
############################################################################################################
proc gen_port_list { args } {
	set results(-out) ""
    parse_proc_arguments -args $args results
	set ofile $results(-out)

	if { $ofile == "" } {
		set ofile ./$::ivar(design_name).port.list
	}

	set out [open $ofile w]
	set port_hash ""
	foreach_in_collection p [get_ports] {
		set pn [get_attr $p full_name]
		set pdir [get_attr $p direction]
		lappend port_hash "$pn $pdir"
	}
	set port_hash_sort [lsort -dictionary -index 0 $port_hash]
	foreach ph $port_hash_sort {
		puts $out "$ph"
	}
	close $out
}
define_proc_attributes gen_port_list -info "Generate port list" \
    -define_args \
    {
        {-out "Output file" "file" string optional}
	}

