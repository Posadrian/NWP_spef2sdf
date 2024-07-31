source /nfs/site/disks/home_user/sangsooy/.proc.syun

set startTime [clock seconds]

proc findOwner {inputStr} {
    # Define a list of owner keywords
    set owners {"northcap0" "northcap1" "northcap2" "northcap3" "northcap4" "center0" "center1" "center2" "southcap0" "southcap1" "memtop" "membotleft" "membotright"}
    # Split the input string by comma and get the second column
    set columns [split $inputStr ","]
    if {[llength $columns] < 2} {
        puts "Error: Input string does not have a second column."
        return "error"
    }
    set secondColumn [lindex $columns 1]

    # Iterate through each owner keyword
    foreach owner $owners {
        # Check if the input string matches the owner keyword
        if {[regexp "/memtopleft/|/memtopright/" $secondColumn]} {
            return "memtop"
        } elseif {[regexp "/$owner/" $secondColumn]} {
            # Record the match in the dictionary
            return $owner
        }
    }
    puts "No owner found for the string '$inputStr'."
    return "unknown"
}




#set block_list [list \
#	parscfllcsftype3 \
#	parscfscatop \
#	parscfubrsca \
#	parscfllcsftype1 \
#	parscfllcsftype2 \
#	mparsoccenter0bot \
#	mparsoccenter0top \
#	parscfsasfrx2x \
#	parscfsasfrx2xtx1x \
#	paraccdsa1 \
#	paraccdsa2 \
#	paracccpc \
#	paraccitc \
#	paraccotc \
#	paracciaa1 \
#	paracciaa2 \
#	paracciaa3 \
#	paracciommupwt \
#	paracciommutlb \
#	paraccasf \
#	paraccchassis \
#	paracchap \
#	paraccqatcast \
#	paraccqathi \
#	paraccqatssma \
#	paraccqatssmb \
#	paraccqatssmc1 \
#	paraccqatssmc2 \
#	paraccqatssmd \
#	paraccqatssme \
#	paraccqatssmf \
#	paraccqatssmg \
#	mparsoccenter1 \
#	parpla \
#	parpsf1 \
#	parscfubruiodata_c4r2 \
#	parscfubruiodata_c5r1 \
#	parscfubruiodatatype1 \
#	parsoccenter1acc \
#	paruboxspk \
#	mparsoccenter2bot \
#	mparsoccenter2top \
#	parscfhaasf \
#	parscfmvf \
#	parscfhsftype1 \
#	parscfscmsmem \
#	parscfscmsmemd2d \
#	parmccmitrk \
#	parmccom \
#	parmcdp \
#	parmcmse \
#	parmcsched \
#	parmcmisc \
#	pardfd \
#	parmmc \
#	parsochamvfinfra \
#	parsochmcbotleft \
#	parsocmcinfra \
#	parsocvmcdfiinfbot \
#	parsocvmchsfbot \
#	parscfscmsdummy \
#	parscfhsftype2 \
#	parsochmctop \
#	parsocvmcdfiinftop \
#	parsocvmchsftop \
#	parsochmcbotright \
#	pargpiod2d \
#	parscfubrd2dcbbtop \
#	parsocnorthcap0 \
#	parsocvhsftop_left \
#	parsocmisc1 \
#	parmiocxlrx \
#	parmiocxltx \
#	parmioavphy \
#	parmioavphy_1 \
#	parmiofblp_rx \
#	parmiofblpl_txfcr \
#	parmiofblpvnr \
#	parmioAxdieufi_uio_0 \
#	parmioasfcxl \
#	parmioasfhiop \
#	parmioasfiommu \
#	parmiocpc \
#	parmioitc \
#	parmiomisc0 \
#	parmiootc \
#	parmiopcie6trcore \
#	parmiopcie6tridelldp \
#	parmiopcie6ttcore \
#	parmiopcie6ttidecee \
#	parmiostaticmux \
#	parmioufiflop \
#	parmioula \
#	parpciegen4top \
#	parpsf2 \
#	parsocmisc2 \
#	parsocvpsfnorthcap \
#	parmiofblpvnr_1 \
#	parmioDxdieufi_uio_1 \
#	parmiomisc1 \
#	parsocnorthcap3 \
#	parsocvhsftop_right \
#	parsocmisc4 \
#	parmioCxdieufi_uio_2 \
#	parmiomisc2 \
#	parcgu \
#	pard2dtq \
#	pargpio1p8 \
#	pargpioimhd2d \
#	pargpios5 \
#	parhwrsfuse \
#	paridfttop \
#	parnpkoobtam \
#	parocs \
#	parpsf0 \
#	parrclk \
#	pars3m \
#	parscfubrd2dcbbbot \
#	parscfubrd2dimh \
#	parsocsouthcap0 \
#	parsocsouthcap0glob \
#	parsocvhsfbot \
#	parfws \
#	pargpios0 \
#	paroobmsmram \
#	parpunit \
#	parsocsouthcap1 \
#]

#set block_list [lsort -u [get_attr [get_cells * -hier -filter "ref_name =~ par* || ref_name =~ mpar* || ref_name =~ d2d* || ref_name =~ *physonly* || ref_name =~ *phys_only*  || ref_name =~ *fill*" -quiet] ref_name]]
set block_list [lsort -u [get_attr [get_cells * -hier -filter "ref_name =~ par* || ref_name =~ mpar* || ref_name =~ d2d* " -quiet] ref_name]]

set out [open ./summary.csv w]
puts $out "Block,TotalPins,NoPath,IsPath,ConstrainedPath ( WithDummyClk ),UnconstrainedPath,NoClock,DummyClock,ClockCross,Others"
set out1 [open ./detail.csv w]
set out1head "Block,Pin,Direction,IsPath,IsConstrained,UnconsReason,Slack,StartClock,EndClock,StartPoint,EndPoint,Comment,AR"
puts $out1 $out1head 
# Check if the array myArray exists
if { [info exists myArray] } {
    # If it exists, unset the array
    unset myArray
}
# Reinitialize as an empty array
array set myArray {}


foreach bname $block_list {
	puts "Block : $bname"
	set clist [get_cells -quiet -hier * -filter "ref_name == $bname"]
	if { [sizeof_collection $clist] > 0 } {
		set cell_list [get_object_name $clist]
		set cname [lindex $cell_list 0]
		set pin_list [get_object_name [get_pins -quiet $cname/*]]
		set num_pins [llength $pin_list]
		set num_no_path 0
		set num_is_path 0
		set num_path_cons 0
		set num_path_cons_dummyclk 0
		set num_path_uncons 0
		set num_path_uncons_noclk 0
		set num_path_uncons_dummyclk 0
		set num_path_uncons_async 0
		set num_path_uncons_other 0
		foreach pname $pin_list {
			set cmt NA
			set ar NA
			set pdir [get_attr -quiet [get_pins $pname] direction]
			set tp [get_timing_path -through [get_pins -quiet $pname] -max 1 -nworst 1 -slack_lesser_than INFINITY]
			if { [sizeof_collection $tp] > 0 } {
				set is_path yes
				set sttpt [get_object_name [get_attr -quiet $tp startpoint]]
				set endpt [get_object_name [get_attr -quiet $tp endpoint]]
				set sttck [get_object_name [get_attr -quiet $tp startpoint_clock]]
				set endck [get_object_name [get_attr -quiet $tp endpoint_clock]]
				set slk   [get_attr -quiet $tp slack]
				if { [regexp (INF|inf) $slk] } {
					set is_cons Unconstrained
					if { $sttck == "" || $endck == "" } {
						set uncons_reason NoClock
						incr num_path_uncons_noclk
						if { [regexp out $pdir] } {
							if { $sttck == "" } {
								if { [get_attr [get_cells -of $sttpt] is_sequential] } {
									set ar Check_NoStartClock
								} else {
									set ar Check_DriverDangling
								}
							} elseif { [regexp (default_clk|pmtclk) $sttck] } {
								set ar Check_StartDummyClk
							}
						} elseif { [regexp in $pdir] } {
							if { $endck == "" } {
								if { [get_attr [get_cells -of $endpt] is_sequential] } {
									set ar Check_NoEndClock
								} else {
									set ar Check_ReceiverDangling
								}
							} elseif { [regexp (default_clk|pmtclk) $endck] } {
								set ar Check_EndDummyClk
							}
						}
					} elseif { [regexp (default_clk|pmtclk) $sttck] || [regexp (default_clk|pmtclk) $endck] } {
						set uncons_reason DummyClock
						incr num_path_uncons_dummyclk
						if { [regexp (default_clk|pmtclk) $sttck] && [regexp out $pdir] } {
							set ar Check_StartDummyClk
						} elseif { [regexp (default_clk|pmtclk) $endck] && [regexp in $pdir] } {
							set ar Check_EndDummyClk
						}
					} elseif { ![string match $sttck $endck] } {
						set uncons_reason AsyncClkCross
						incr num_path_uncons_async
						set ar Check_ClockCrossing
					} else {
						set uncons_reason Other
						incr num_path_uncons_other
					}
					incr num_path_uncons
				} else {
					set is_cons Constrained
					set uncons_reason ""
					incr num_path_cons

					if { [regexp (default_clk|pmtclk) $sttck] || [regexp (default_clk|pmtclk) $endck] } {
						incr num_path_cons_dummyclk
					}

					if { [regexp out $pdir] } {
						if { [regexp (default_clk|pmtclk) $sttck] } {
							set ar Check_StartDummyClk
						}
					} elseif { [regexp in $pdir] } {
						if { [regexp (default_clk|pmtclk) $endck] } {
							set ar Check_EndDummyClk
						}
					}
				}
				incr num_is_path
			} else {
				set is_path no
				incr num_no_path
				set is_cons ""
				set uncons_reason ""
				set sttck ""
				set endck ""
				set slk   ""
				set sttpt_list [get_sttpt $pname]
				set endpt_list [get_endpt $pname]
				set cmt "NoPath"
				if { [llength $sttpt_list] == 0 } {
					append cmt "_NoStartpoint"
					set sttpt NA
					if { [regexp out $pdir] } {
						set ar Check_DriverDangling
					}
				} else {
					set sttpt $sttpt_list
					if { [sizeof_collection [get_cells -quiet -of $sttpt_list -filter "is_sequential"]] == 0 && [regexp out $pdir] } {
						set ar Check_DriverBroken
					}
				}
				if { [llength $endpt_list] == 0 } {
					append cmt "_NoEndpoint"
					set endpt NA
					if { [regexp in $pdir] } {
						set ar Check_ReceiverDangling
					}
				} else {
					set endpt $endpt_list
					if { [sizeof_collection [get_cells -quiet -of $endpt_list -filter "is_sequential"]] == 0 && [regexp in $pdir] } {
						set ar Check_ReceiverBroken
					}
				}
			}
			set line "$bname,$pname,$pdir,$is_path,$is_cons,$uncons_reason,$slk,$sttck,$endck,$sttpt,$endpt,$cmt,$ar"
			puts $out1 $line  
			set owner [findOwner $line] 
                        # Check if key 'A' exists in the array
			if { ![info exists myArray($owner)] } {
    				# Open the file and store the file handler
                                set filehandler [open "detail_$owner.csv" w] 
    				set myArray($owner) $filehandler 
                                puts $filehandler "Owner,$out1head" 
			}
                        set filehandler $myArray($owner)
			puts $filehandler "$owner,$line"
		}
	}
	puts $out "$bname,$num_pins,$num_no_path,$num_is_path,$num_path_cons ( $num_path_cons_dummyclk ),$num_path_uncons,$num_path_uncons_noclk,$num_path_uncons_dummyclk,$num_path_uncons_async,$num_path_uncons_other"
}
close $out1
close $out
set endTime [clock seconds]

# Calculate duration
set duration [expr {$endTime - $startTime}]
# Output the duration
redirect -file time_check_new.1.log {puts "Time taken: $duration seconds"}

foreach key [array names myArray] {
    set value $myArray($key)
    close $value
}
