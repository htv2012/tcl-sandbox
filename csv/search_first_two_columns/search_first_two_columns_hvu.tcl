#!/usr/bin/env tclsh

# http://stackoverflow.com/a/40381937/459745

package require csv
package require Tclx
package require struct::set

set targets {0:1 12:16 1:2}

for_file line csv_file.csv {
    set row [::csv::split $line]
    set first_two_columns [lrange $row 0 1]
    if {[::struct::set intersect $first_two_columns $targets] != {}} {
        puts "Layer name is [lindex $row 6]"
    }
}
