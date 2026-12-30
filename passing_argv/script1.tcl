#!/bin/sh 
#\
exec tclsh "$0" ${1+"$@"}

puts "\n\nSCRIPT 1 starts"
puts "argc = $argc"
puts "argv = >>$argv<<"

foreach arg $argv {
    puts "  '$arg'"
}

puts "\nPassing argument to script2, method 1 (does not work)"
set result [exec tclsh script2.tcl $argv --flag1 100]
puts $result

puts "\nPassing argument to script2, method 2 (works)"
set cmdLine [list exec tclsh script2.tcl]
set cmdLine [concat $cmdLine $argv]
lappend cmdLine --flag1 100
if {[catch $cmdLine result]} {
    puts "exec failed: $result"
} else {
    puts $result
}

puts "\nSCRIPT1 ends"



