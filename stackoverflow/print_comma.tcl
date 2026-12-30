#!/bin/sh
# \
exec "$0" ${1+"$@"}

# print commas after each print statement except the last one
# http://stackoverflow.com/questions/10307105/print-commas-after-each-print-statement-except-the-last-one

set region {{east 101} {west 102} {north 103} {south 104}}
set regionList {}
foreach row $region {
    set name [lindex $row 0]
    set id [lindex $row 1]
    lappend regionList "{'name':'$name', 'val':'$id'}"
}
puts [join $regionList ",\n"]


