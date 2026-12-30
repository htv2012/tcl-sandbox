#!/usr/bin/env tclsh

package require csv

set glob_file "csv_file.csv"
set f [open $glob_file]
while {[gets $f line]>=0} {
    set fields [split $line ","]
    set a "[lindex $fields 0] [lindex $fields 1]"
    set b {0:1 12:16 1:2}
    foreach i $fields j $b {
        if {$j eq $a} {
            puts "Layer name is [lindex $fields 6]\n"
        }
    }
}
close $f

