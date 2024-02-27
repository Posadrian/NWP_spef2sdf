#!/usr/intel/bin/tclsh8.6 
# Assume golden_spec is passed as an argument to this script
proc convert_specsv2specnetlistandsdf {golden_spec} {
#set golden_spec [lindex $argv 0]

# Convert golden_spec to an absolute path if it is relative
if {[string first "/" $golden_spec] != 0} {
    set golden_spec [file normalize [file join [pwd] $golden_spec]]
}
#puts "$golden_spec"
#return 
# Check if the directory exists
if {![file exists $golden_spec] || ![file isdirectory $golden_spec]} {
    puts "Error: Directory $golden_spec does not exist or is not a directory."
    exit 1
}

# Iterate over files in the directory
foreach file [glob -directory $golden_spec *] {
    # Extract the filename from the full path
    set filename [file tail $file]
    #puts "file name is $filename"
    # Check if the filename matches the pattern <block>_spec.csv
    if {[regexp {^(.*)_spec\.csv$} $filename -> block]} {
        # Construct the full path
        set full_path $golden_spec/$filename
	# Count the number of lines in the file
        set line_count [exec wc -l < $full_path]

        # Skip this file if it only has 2 lines
        if {$line_count == 2} {
            puts "Skipping $filename as it only contains 2 lines."
            continue
        }

        # Call the external command
        set command "/nfs/site/disks/xpg_dmrhub_0156/git/spec2sdf_public/SCRIPTS/speccsv2sdfandnetlist.py $full_path --buf_template g1ibfrf30ab1d72x5 --default_na_delay 100.11 --no_exit_line --support_empty_speccsv"
        puts "Executing: $command"
        eval exec $command

        # Create a symbolic link named block.shell.v pointing to the same file
        set link_name "${block}.shell.v"
	set fc_tcl_name "${block}.fc.tcl"
        set link_path $golden_spec/$link_name
        file copy -force $link_path $link_name 
        puts "Copy file: $link_path -> $link_name"
    }
}
foreach file [glob *.fc.tcl] {
    puts "Processing source $file"
    source $file
}
}

