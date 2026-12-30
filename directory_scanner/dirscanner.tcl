#!/usr/bin/env tclsh

# Demo: scan directory for certain files

package require fileutil::traverse

# Returns 1 if file is a .CSV file
proc isCSV {fileName} {
	set extension [file extension $fileName]
	set extension [string tolower $extension]
	return [expr {$extension == ".csv"}]
}

# Only search the src/tcl sub tree
proc prefilter {dirName} {
	return 1
}

#
# Main
#

# Determine where to search: if there is no command line argument, then assume the current
# directory.
if {$argc == 0} {
	set searchDir .
} else {
	set searchDir [lindex $argv 0]
}


# Traverse
puts "Searching..."
fileutil::traverse t $searchDir -filter isCSV -prefilter prefilter

# Method 1: list of files:
puts "List of CSV in $searchDir:"
puts [join [t files] \n]

# Method 2: loop
puts "\nAgain, the list of CSV in $searchDir:"
t foreach fileName {
	puts $fileName
}
