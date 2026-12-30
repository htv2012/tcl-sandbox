#!/usr/bin/env tclsh

# ======================================================================
#
# File: csv2ini.tcl
#
# About:
#   This script converts a .csv file with header to an .ini file
#
# Author:
#   Hai Vu
#
# Version:
#   1.0
#
# ======================================================================

package require csvreader
package require Tclx

set csvFileName [lindex $argv 0]
# TODO: if omitted, assume file with .ini extension
set iniFileName [lindex $argv 1]
set csvLines [csvReader::getData $csvFileName]

# Open the ini file for output
set ini [open $iniFileName w]

set defaultWritten 0
foreach csvLine $csvLines {
    # Retrieve the section name (first column) and remove it from the
    # output
    set sectionName [lindex [lindex $csvLine 0] 1]
    if {$sectionName == ""} { continue }
    set csvLine [lrange $csvLine 1 end]

    # Write the default section once
    if {!$defaultWritten} {
        puts $ini {[default]}
        puts $ini "config = $sectionName"
        set defaultWritten 1
    }

    # Write the current section
    puts $ini "\n\[$sectionName\]"
    foreach k [keylkeys csvLine] {
        set v [keylget csvLine $k]
        puts $ini "$k = $v"
    }
}

# Done, clean up
close $ini


