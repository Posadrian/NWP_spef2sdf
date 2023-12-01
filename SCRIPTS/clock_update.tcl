#!/usr/intel/bin/wish

proc clock_update { in_file_name out_file_name pattern clock_name } {

    puts "\n-I- Pins matching pattern $pattern will be assigned $clock_name"
    if { [catch {set in_file [open $in_file_name "r"]}] } {
        puts "-E- Unable to open output file $in_file_name"
    	return 0
    }
    if { [catch {set out_file [open $out_file_name "w"]}] } {
        puts "-E- Unable to open output file $out_file_name"
    	return 0
    }

    set line_cnt 0
    set bad_clk_cnt 0

    while { [gets $in_file line] >= 0 } {

        set clk_in_spec [lindex [split $line ","] 6]
        if { $clk_in_spec eq "default_clk" || $clk_in_spec eq ""} {
            if { [regexp $pattern $line] } {
                set fields [split $line ","]
                set new_line [join [lset fields 6 $clock_name] ","]
                puts $out_file "$new_line"
            } else {
                puts $out_file "$line"
                incr bad_clk_cnt
            }
        } else {
            puts $out_file "$line"
        }
    
        incr line_cnt
        #if {$line_cnt > 5} {break}
    }

    puts "-I- There are $bad_clk_cnt default_clk or no clock entries remain"
    close $in_file
    close $out_file
}

#set cur_dir [pwd]
#set rpt_dir $cur_dir/reports/compile_final_opto
#set bname $ivar(design_name)
set bname [get_object_name [current_design ]]
regexp {.*:(\w+).design$} $bname -> bname
set csvfile $rpt_dir/${bname}_spec.csv
if { [file exists $csvfile] } {
    exec cp -f $csvfile $rpt_dir/RAW_${bname}_spec.csv


	set ifile $csvfile
	set ofile $rpt_dir/${bname}_spec.clock_updated.csv
	set spec_hash ""

	##--------------------------------------------------------------------------------------------
	##-- Add signal patterns and corresponding clock here!!
	set pattern ".*_ufi_a2f_.*|.*_ufi_f2a_.*|.*_ufi_.*_a2f_.*|.*ufi_.*_f2a_.*|.*_ufi_A2F_.*|.*ufi_F2A_.*|.*ufi_.*_A2F_.*|.*ufi_.*_F2A_.*"
	set ckl [get_clocks -quiet {uclk_mem uclk_io}]
	if { [sizeof_collection $ckl] > 0 } {
		set ckn [lindex [get_object_name $ckl] 0]
		lappend spec_hash "$pattern $ckn"
	}

	set pattern ".*hptp.*stf_ring_pkt.*"
	set ckl [get_clocks -quiet hptpclk]
	if { [sizeof_collection $ckl] > 0 } {
		set ckn [lindex [get_object_name $ckl] 0]
		lappend spec_hash "$pattern $ckn"
	}
	set pattern ".*_dtf_.*stream_.*"
	set ckl [get_clocks -quiet dtfclk]
	if { [sizeof_collection $ckl] > 0 } {
		set ckn [lindex [get_object_name $ckl] 0]
		lappend spec_hash "$pattern $ckn"
	}

        set pattern ".*debug_capabilities_enabling.*"
	set ckl [get_clocks -quiet debug_capabilities_enabling]
	if { [sizeof_collection $ckl] > 0 } {
		set ckn [lindex [get_object_name $ckl] 0]
		lappend spec_hash "$pattern $ckn"
	}

        set pattern ".*secure_buffer.*security_policy.*"
	set ckl [get_clocks -quiet policy_update]
	if { [sizeof_collection $ckl] > 0 } {
		set ckn [lindex [get_object_name $ckl] 0]
		lappend spec_hash "$pattern $ckn"
	}

    set pattern ".*trx_pcie_txn_sfi_.*|.*trx_tr2tt_.*|.*txn_tr2tt_.*|.*txn_tt2tr_.*"
    set ckl [get_clocks -quiet {lfclk_1g_pclk lfclk_1g_mio}]
	if { [sizeof_collection $ckl] > 0 } {
		set ckn [lindex [get_object_name $ckl] 0]
		lappend spec_hash "$pattern $ckn"
	}
#        set pattern ".*_CTF_.*_trig_.*|.*_ctf_.*_trig_.*|.*_tfg_.*_trig_.*|.*_tfb_.*_trig_"
#        set ckl [get_clocks -quiet {pmtclk}]
#	if { [sizeof_collection $ckl] > 0 } {
#		set ckn [lindex [get_object_name $ckl] 0]
#		lappend spec_hash "$pattern $ckn"
#	}

    ##--------------------------------------------------------------------------------------------

	foreach shash $spec_hash {
		set pattern [lindex $shash 0]
		set ckn [lindex $shash 1]
		clock_update $ifile $ofile $pattern $ckn
		exec mv -f $ofile $ifile
	}
	puts "HEALER SPEC: Clock update has been done. Updated CSV : $csvfile"
} else {
	puts "-E- No spec CSV file. $csvfile"
}


