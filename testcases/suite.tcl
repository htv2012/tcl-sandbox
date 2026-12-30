#!/usr/bin/env tclsh

puts "Suite starts"
foreach tc {1 2 3} {
    puts [exec /usr/bin/tclsh testcase.tcl $tc]
}
puts "Suite ends"
