#!/bin/sh
# \
exec tclsh "$0" ${1+"$@"}

# ======================================================================
#
# Header: error_tryout.tcl
#
# About:
#   How to throw/catch exception
#
# Author:
#   Hai Vu
#
# Version:
#   1.0
#
# ======================================================================

proc double {x} {
    if {![string is integer $x]} {
        return -code error "double expects an int, not '$x'"
    }

    return [expr {$x * 2}]
}

set x 5
puts "x = $x"
puts "2x = [double $x]"

set x "Hello"
puts "x = $x"
if {[catch {puts "2x = [double $x]"} errmsg]} {
    puts "Error: $errmsg"
}


