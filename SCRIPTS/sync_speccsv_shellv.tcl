#!/usr/intel/bin/tclsh
# Get the list of files matching *.shell.v and *_spec.csv in the current directory
#create lib first
if {[current_lib -quiet] == ""} {} else {close_lib top -force}
create_lib top

set shell_files [glob -nocomplain -directory . *.shell.v]
set spec_files [glob -nocomplain -directory . *_spec.csv]

# Create an associative array to store the base names of spec files
array set spec_map {}

# Populate the spec_map with base names as keys
foreach spec $spec_files {
    # Extract the filename without the path
    set spec_filename [file tail $spec]
    # Extract the base name by removing the _spec.csv suffix
    regsub {_spec\.csv$} $spec_filename "" base_name
    set spec_map($base_name) $spec
}

# Iterate over the shell files to find matching spec files
foreach shell $shell_files {
    # Extract the filename without the path
    set shell_filename [file tail $shell]
    # Extract the base name by removing the .shell.v suffix
    regsub {\.shell\.v$} $shell_filename "" base_name
    if {[info exists spec_map($base_name)]} {
        # If a matching spec file exists, store the file names in variables
        set var1 $shell
        set var2 $spec_map($base_name)
        # Print out the file names
        puts "$var1/$var2"
	set module $base_name
	puts "module is $module"
	#create lib and module block and read-in shell.v as golden reference 
	if [sizeof_collection [current_block -quiet]] { close_blocks * -force }
	create_block $module 
        read_verilog $shell
	foreach_in_collection port [get_ports] {

	}
        set both_existing_ports ""
        # Open the spec CSV file and iterate over each row
        set fp [open $var2 r]
	set fpo [open ${base_name}_spec.csv.sync_to_shellv w]
	set fpo2 [open ${base_name}_spec.csv.remove_basedon_shellv w]
	set fpo3 [open ${base_name}_spec.csv.only_in_shellv w]
	set fpo4 [open ${base_name}_spec.csv.all_in_shellv w]
	set header "Module,Port,PortType,Dir,Slack,Delay(ps),RefClock,RefClkEdge,RefClockPin,FeedthruPort,Status,Update,Comment"
	puts $fpo $header
	puts $fpo3 "shellv_only_port"
	puts $fpo4 "shellv_all_port"
	#puts $fpo2 $header
        # Read the first line (header) and ignore it
        gets $fp
        # Iterate over each subsequent line
        while {[gets $fp line] >= 0} {
            # Skip empty lines
            if {[string trim $line] eq ""} continue
            # Split the line into a list of fields
            set fields [split $line ","]
            # Extract the Module and Port values
            set module [lindex $fields 0]
            set port [lindex $fields 1]
            # Print the Module and Port values
	    set shellport [get_ports -quiet $port]
	    if [sizeof_collection $shellport] {
		    append_to_collection both_existing_ports $shellport 
		    puts $fpo $line
	    } else {
		    puts $fpo2 $line
	    }

        }
	set all_shell_ports [get_ports]
	foreach_in_collection port $all_shell_ports {
		puts $fpo4 [get_object_name $port]
	}
	foreach_in_collection port [remove_from_collection $all_shell_ports $both_existing_ports] {
		#ports only in shellv , 
		puts $fpo3 [get_object_name $port] 
	}
        close $fp
	close $fpo
	close $fpo2
	close $fpo3
	close $fpo4
    }
}

