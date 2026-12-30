#!/bin/sh
# \
exec tclsh "$0" ${1+"$@"}

# Try out namespace in Tcl
# multiple export: we can have multiple "namespace export" statements--no
# need to have them all in one place

namespace eval  ns1 {
    namespace export double
    proc double {x} { puts "2x = [expr 2 * $x]" }

    namespace export tripple
    proc tripple {x} { puts "3x = [expr 3 * $x]" }
}

#
# main program
#
namespace import ns1::*

double 5
tripple 5

