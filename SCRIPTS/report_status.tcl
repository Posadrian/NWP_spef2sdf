set def_var [ get_app_var timing_report_unconstrained_paths]
set timing_report_unconstrained_paths false
echo "#TEMPLATE,INSTANCE,PORT,FTPort,SPEC_TIMING_SLACK,SPEC_CSV_DELAY,STATUS" > report_status.rpt

foreach_in_collection ffcell [get_cells -hier * -filter "base_name =~ ff_DE_REQ_*"] {

    set status "DE_REQ_UNCONSTRAINED"
    set slack "INFINITY"
    set delay 0

    #Input FLOP ports

    if {[sizeof_collection [all_connected [get_object_name [get_cells $ffcell]]/d ]]} {
        set pin [get_pins [get_object_name [get_cells $ffcell]]/d ]
        set ac [all_connected $pin ]
        set instance_cell [get_attr [get_nets $ac] parent_cell]
        set template_cell [get_attr [get_cells $instance_cell] ref_name]
        set port [get_attr [get_nets $ac] base_name]
        #set path [get_timing_paths -slack_less inf -thr $pin]
        #set delay [expr round([lindex [get_attr [sort_collection -descending [get_timing_arcs -to $pin] {delay_max}] delay_max] 0])]
        set delay [lindex [get_attr [sort_collection -descending [get_timing_arcs -to $pin] {delay_max}] delay_max] 0]
        set slack [get_attr [get_pins $pin] max_slack]
        if {$slack != INFINITY && $slack != ""} {
            if {$slack >= 0} {
                set status "DE_REQ_MET"
            } else {
                set status "DE_REQ_NOT_MET"
            }
        }
            
        #puts "$template_cell,[get_obj $instance_cell],$port,$slack,$delay,$status" >>  report_status.rpt
    } elseif {[sizeof_collection [all_connected [get_object_name [get_cells $ffcell]]/o ]]} {
        
        #Output FLOP ports
        set pin [get_pins [get_object_name [get_cells $ffcell]]/o ]
        set ac [all_connected $pin ]
        set instance_cell [get_attr [get_nets $ac] parent_cell]
        set template_cell [get_attr [get_cells $instance_cell] ref_name]
        set port [get_attr [get_nets $ac] base_name]
        #set path [get_timing_paths -slack_less inf -thr $pin]
        #set delay [expr round([lindex [get_attr [sort_collection -descending [get_timing_arcs -to $pin] {delay_max}] delay_max] 0])]
        set delay [lindex [get_attr [sort_collection -descending [get_timing_arcs -to $pin] {delay_max}] delay_max] 0]
        set slack [get_attr [get_pins $pin] max_slack]
        if {$slack != INFINITY && $slack != ""} {
            if {$slack >= 0} {
                set status "DE_REQ_MET"
            } else {
                set status "DE_REQ_NOT_MET"
            }
        }
            
            
        #puts "$template_cell,[get_obj $instance_cell],$port,$slack,$delay,$status"  >>  report_status.rpt
    }
   echo  "$template_cell,[get_obj $instance_cell],$port,NA,$slack,$delay,$status"  >>  report_status.rpt

}


foreach_in_collection ffcell [get_cells -hier * -filter "base_name =~ ff_CRIT_FRZ_*"] {

    set status "CRIT_FRZ_UNCONSTRAINED"
    set slack "INFINITY"
    set delay 0

    #Input FLOP ports

    if {[sizeof_collection [all_connected [get_object_name [get_cells $ffcell]]/d ]]} {
        set pin [get_pins [get_object_name [get_cells $ffcell]]/d ]
        set ac [all_connected $pin ]
        set instance_cell [get_attr [get_nets $ac] parent_cell]
        set template_cell [get_attr [get_cells $instance_cell] ref_name]
        set port [get_attr [get_nets $ac] base_name]
        #set path [get_timing_paths -slack_less inf -thr $pin]
        #set delay [expr round([lindex [get_attr [sort_collection -descending [get_timing_arcs -to $pin] {delay_max}] delay_max] 0])]
        set delay [lindex [get_attr [sort_collection -descending [get_timing_arcs -to $pin] {delay_max}] delay_max] 0]
        set slack [get_attr [get_pins $pin] max_slack]
        if {$slack != INFINITY && $slack != ""} {
            if {$slack >= 0} {
                set status "CRIT_FRZ_MET"
            } else {
                set status "CRIT_FRZ_NOT_MET"
                if {[sizeof_collection [get_pins -q [get_attr [get_timing_paths -thr $pin] startpoint] -filter "full_name =~ *ff_CRIT_FRZ*"]]} {
                    set status "CRIT_FRZ_NOT_MET_BOTH"
                }

            }
        }
            
        #puts "$template_cell,[get_obj $instance_cell],$port,$slack,$delay,$status" >>  report_status.rpt
    } elseif {[sizeof_collection [all_connected [get_object_name [get_cells $ffcell]]/o ]]} {
        
        #Output FLOP ports
        set pin [get_pins [get_object_name [get_cells $ffcell]]/o ]
        set ac [all_connected $pin ]
        set instance_cell [get_attr [get_nets $ac] parent_cell]
        set template_cell [get_attr [get_cells $instance_cell] ref_name]
        set port [get_attr [get_nets $ac] base_name]
        #set path [get_timing_paths -slack_less inf -thr $pin]
        #set delay [expr round([lindex [get_attr [sort_collection -descending [get_timing_arcs -to $pin] {delay_max}] delay_max] 0])]
        set delay [lindex [get_attr [sort_collection -descending [get_timing_arcs -to $pin] {delay_max}] delay_max] 0]
        set slack [get_attr [get_pins $pin] max_slack]
        if {$slack != INFINITY && $slack != ""} {
            if {$slack >= 0} {
                set status "CRIT_FRZ_MET"
            } else {
                set status "CRIT_FRZ_NOT_MET"
                if {[sizeof_collection [get_pins -q [get_attr [get_timing_paths -thr $pin] endpoint] -filter "full_name =~ *ff_CRIT_FRZ*"]]} {
                    set status "CRIT_FRZ_NOT_MET_BOTH"
                }
            }
        }
            
            
        #puts "$template_cell,[get_obj $instance_cell],$port,$slack,$delay,$status"  >>  report_status.rpt
    }
   echo  "$template_cell,[get_obj $instance_cell],$port,NA,$slack,$delay,$status"  >>  report_status.rpt

}

foreach_in_collection ffcell [get_cells -hier * -filter "base_name =~ ff_STO_UPD_*"] {

    set status "STO_UPD_UNCONSTRAINED"
    set slack "INFINITY"
    set delay 0


    if {[sizeof_collection [all_connected [get_object_name [get_cells $ffcell]]/d ]]} {
        #Input FLOP ports
        set pin [get_pins [get_object_name [get_cells $ffcell]]/d ]
        set ac [all_connected $pin ]
        set instance_cell [get_attr [get_nets $ac] parent_cell]
        set template_cell [get_attr [get_cells $instance_cell] ref_name]
        set port [get_attr [get_nets $ac] base_name]
        #set path [get_timing_paths -slack_less inf -thr $pin]
        #set delay [expr round([lindex [get_attr [sort_collection -descending [get_timing_arcs -to $pin] {delay_max}] delay_max] 0])]
        set delay [lindex [get_attr [sort_collection -descending [get_timing_arcs -to $pin] {delay_max}] delay_max] 0]
        set slack [get_attr [get_pins $pin] max_slack]
        if {$slack != INFINITY && $slack != ""} {
            if {$slack >= 0} {
                set status "STO_UPD_MET"
            } else {
                set status "STO_UPD_NOT_MET"
                if {[sizeof_collection [get_pins -q [get_attr [get_timing_paths -thr $pin] startpoint] -filter "full_name =~ *ff_STO_UPD*"]]} {
                    set status "STO_UPD_NOT_MET_BOTH"
                }
            }
        }
            
        #puts "$template_cell,[get_obj $instance_cell],$port,$slack,$delay,$status" >>  report_status.rpt
    } elseif {[sizeof_collection [all_connected [get_object_name [get_cells $ffcell]]/o ]]} {
        
        #Output FLOP ports
        set pin [get_pins [get_object_name [get_cells $ffcell]]/o ]
        set ac [all_connected $pin ]
        set instance_cell [get_attr [get_nets $ac] parent_cell]
        set template_cell [get_attr [get_cells $instance_cell] ref_name]
        set port [get_attr [get_nets $ac] base_name]
        #set path [get_timing_paths -slack_less inf -thr $pin]
        #set delay [expr round([lindex [get_attr [sort_collection -descending [get_timing_arcs -to $pin] {delay_max}] delay_max] 0])]
        set delay [lindex [get_attr [sort_collection -descending [get_timing_arcs -to $pin] {delay_max}] delay_max] 0]
        set slack [get_attr [get_pins $pin] max_slack]
        if {$slack != INFINITY && $slack != ""} {
            if {$slack >= 0} {
                set status "STO_UPD_MET"
            } else {
                set status "STO_UPD_NOT_MET"
                if {[sizeof_collection [get_pins -q [get_attr [get_timing_paths -thr $pin] endpoint] -filter "full_name =~ *ff_STO_UPD*"]]} {
                    set status "STO_UPD_NOT_MET_BOTH"
                }

            }
        }
            
        #puts "$template_cell,[get_obj $instance_cell],$port,$slack,$delay,$status"  >>  report_status.rpt
    }
   echo  "$template_cell,[get_obj $instance_cell],$port,NA,$slack,$delay,$status"  >>  report_status.rpt

}


foreach_in_collection ftcell [get_cells -hier * -filter "base_name =~ buf_STO_UPD_*"] {

    set status "STO_UPD_UNCONSTRAINED"
    set slack "INFINITY"
    set delay 0
    set inpin [get_pins -of $ftcell -filter "direction==in"]
    set outpin [get_pins -of $ftcell -filter "direction==out"]

    #Input FLOP ports

    if {[sizeof_collection [all_connected [get_pins $inpin]]] && [sizeof_collection [all_connected [get_pins $outpin]]] } {

        set inac [all_connected $inpin ]
        set outac [all_connected $outpin ]
        set instance_cell [get_attr [get_nets $inac] parent_cell]
        set template_cell [get_attr [get_cells $instance_cell] ref_name]
        set inport [get_attr [get_nets $inac] base_name]
        set outport [get_attr [get_nets $outac] base_name]
        #set path [get_timing_paths -slack_less inf -thr $inpin]
        #set delay [expr round([lindex [get_attr [sort_collection -descending [get_timing_arcs -from $inpin -to $outpin] {delay_max}] delay_max] 0])]
        set delay [lindex [get_attr [sort_collection -descending [get_timing_arcs -from $inpin -to $outpin] {delay_max}] delay_max] 0]
        set slack [get_attr [get_pins $inpin] max_slack]
        if {$slack != INFINITY && $slack != ""} {
            if {$slack >= 0} {
                set status "STO_UPD_MET_FT"
            } else {
                set status "STO_UPD_NOT_MET_FT"
            }
        }

        #puts "$template_cell,[get_obj $instance_cell],$port,$slack,$delay,$status" >>  report_status.rpt
    }
   echo  "$template_cell,[get_obj $instance_cell],$inport,$outport,$slack,$delay,$status" >>  report_status.rpt
}


foreach_in_collection ftcell [get_cells -hier * -filter "base_name =~ buf_DE_REQ_*"] {

    set status "DE_REQ_UNCONSTRAINED"
    set slack "INFINITY"
    set delay 0
    set inpin [get_pins -of $ftcell -filter "direction==in"]
    set outpin [get_pins -of $ftcell -filter "direction==out"]

    #Input FLOP ports

    if {[sizeof_collection [all_connected [get_pins $inpin]]] && [sizeof_collection [all_connected [get_pins $outpin]]] } {

        set inac [all_connected $inpin ]
        set outac [all_connected $outpin ]
        set instance_cell [get_attr [get_nets $inac] parent_cell]
        set template_cell [get_attr [get_cells $instance_cell] ref_name]
        set inport [get_attr [get_nets $inac] base_name]
        set outport [get_attr [get_nets $outac] base_name]
        #set path [get_timing_paths -slack_less inf -thr $inpin]
        #set delay [expr round([lindex [get_attr [sort_collection -descending [get_timing_arcs -from $inpin -to $outpin] {delay_max}] delay_max] 0])]
        set delay [lindex [get_attr [sort_collection -descending [get_timing_arcs -from $inpin -to $outpin] {delay_max}] delay_max] 0]
        set slack [get_attr [get_pins $inpin] max_slack]
        if {$slack != INFINITY && $slack != ""} {
            if {$slack >= 0} {
                set status "DE_REQ_MET_FT"
            } else {
                set status "DE_REQ_NOT_MET_FT"
            }
        }

        #puts "$template_cell,[get_obj $instance_cell],$port,$slack,$delay,$status" >>  report_status.rpt
     }
   echo  "$template_cell,[get_obj $instance_cell],$inport,$outport,$slack,$delay,$status" >>  report_status.rpt


}


foreach_in_collection ftcell [get_cells -hier * -filter "base_name =~ buf_CRIT_FRZ_*"] {

    set status "CRIT_FRZ_UNCONSTRAINED"
    set slack "INFINITY"
    set delay 0
    set inpin [get_pins -of $ftcell -filter "direction==in"]
    set outpin [get_pins -of $ftcell -filter "direction==out"]

    #Input FLOP ports

    if {[sizeof_collection [all_connected [get_pins $inpin]]] && [sizeof_collection [all_connected [get_pins $outpin]]] } {

        set inac [all_connected $inpin ]
        set outac [all_connected $outpin ]
        set instance_cell [get_attr [get_nets $inac] parent_cell]
        set template_cell [get_attr [get_cells $instance_cell] ref_name]
        set inport [get_attr [get_nets $inac] base_name]
        set outport [get_attr [get_nets $outac] base_name]
        #set path [get_timing_paths -slack_less inf -thr $inpin]
        #set delay [expr round([lindex [get_attr [sort_collection -descending [get_timing_arcs -from $inpin -to $outpin] {delay_max}] delay_max] 0])]
        set delay [lindex [get_attr [sort_collection -descending [get_timing_arcs -from $inpin -to $outpin] {delay_max}] delay_max] 0]
        set slack [get_attr [get_pins $inpin] max_slack]
        if {$slack != INFINITY && $slack != ""} {
            if {$slack >= 0} {
                set status "CRIT_FRZ_MET_FT"
            } else {
                set status "CRIT_FRZ_NOT_MET_FT"
            }
        }

        #puts "$template_cell,[get_obj $instance_cell],$port,$slack,$delay,$status" >>  report_status.rpt
     }
   echo  "$template_cell,[get_obj $instance_cell],$inport,$outport,$slack,$delay,$status" >>  report_status.rpt


}




set timing_report_unconstrained_paths $def_var



