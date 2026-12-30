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

proc showArgv {argv} {
    foreach arg $argv {
        puts $arg
    }
}

puts "In main.tcl"
showArgv $argv
set argv {one two {number three}}

source child.tcl
