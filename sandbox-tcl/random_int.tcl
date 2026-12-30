#!/bin/sh
# \
exec tclsh "$0" ${1+"$@"}

# ======================================================================
#
# randomint.tcl
# 
# Demonstrate how to create a random integer
#
# Author: Hai Vu
#
# ======================================================================


set min 0
set max 10
set iterations 100

# Random int [min .. max)
proc randomInteger {min max} {
    return [expr int(rand() * ($max - $min) + $min)]
}


set failCount 0
for {set i 0} {$i < $iterations} {incr i} {
    set r [randomInteger $min $max]
    puts -nonewline [format "%4d" $r]

    if {$r < $min || $r > $max} {
        puts "\nFailed: $r"
        incr failCount
    }
}

puts "\nNumber of failures: $failCount"

