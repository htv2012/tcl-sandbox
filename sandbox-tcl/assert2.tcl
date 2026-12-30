#!/usr/bin/env tclsh
# ======================================================================
#
# File: assert2.tcl
#
# About:
#   From http://wiki.tcl.tk/526
#
# Author:
#   JCW
#
# Version:
#   1.0
#
# ======================================================================

proc assert {condition} {
    if {[catch {uplevel [list expr $condition]} n] || $n == "" || $n == 0} {
        puts "Assertion failed (result $n), in:"
        set prefix ""
        for {set i [info level]} {$i} {incr i -1} {
            append prefix "  "
            puts "$prefix'[info level $i]'"
        }
            # try to call a failure handler to collect more info
        if {![catch ::AssertionFailureHandler msg] && $msg != ""} {
            append condition " ($msg)"
        }
        #error "Assertion failed: $condition"
        puts "Assertion failed: $condition"
        exit 1
    }
 } ;# JCW
