#!/usr/bin/env tclsh

# Demo: scan directory for CSV files, skip dot dir

package require fileutil::traverse

# Returns True if file is a .CSV file
proc isCSV {fileName} {
	set extension [file extension $fileName]
	set extension [string tolower $extension]
	return [expr {$extension == ".csv"}]
}

# Ignore directories whose names start with dot
proc noDotDir {absPath} {
    set dirName [file tail $absPath]
    set isDotDir [expr {[string match .* $dirName] == 0}]
    return $isDotDir
    
}

# Main
set searchDir [file join $::env(HOME) src]
fileutil::traverse t $searchDir -filter isCSV -prefilter noDotDir

puts "List of CSV in $searchDir:"
t foreach fileName {
	puts $fileName
}
