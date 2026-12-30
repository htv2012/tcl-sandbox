#!/bin/sh
# \
exec tclsh "$0" ${1+"$@"}

# ======================================================================
#
# ctrlc.tcl
# 
# Trap Ctrl+C
#
# Author: Hai Vu
#
# ======================================================================

package require Tclx

proc abortTest {} {
    after cancel $::afterId
    set ::status "Ctrl+C detected"
}

#
# Main
#

puts "start"
set status "Ctrl+C not detected"

# when Ctrl+c detected, call abortTest
signal trap SIGINT abortTest

# Wait for N seconds
set WAIT_TIME 10000
set afterId [after $WAIT_TIME {set status "Exit normally"}]
puts "Wait for [expr {$WAIT_TIME / 1000}] seconds"
vwait status; # wait until status changed

puts $status
puts "end"

