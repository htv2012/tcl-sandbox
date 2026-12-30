#!/usr/bin/env tclsh

# ======================================================================
#
# File: xxx
#
# About:
#   xxx
#
# Author:
#   Hai Vu (haiv@cisco.com)
#
# Version:
#   1.0
#
# ======================================================================

# Must be first
package require profiler
profiler::init

namespace eval testns {
    proc test1 {} {
        puts "This is test1"
    }

    proc test2 {} {
        puts "This is test2"
    }
    
    proc call_all_tests {} {
        test1
        test2
    }
}


# Call functions
for {set i 0} {$i < 5} {incr i} { ::testns::test1 }
for {set i 0} {$i < 9} {incr i} { ::testns::test2 }
testns::call_all_tests


# Lastly, display profiler info
puts "----"
puts [::profiler::print ::testns::*]
