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

proc myProc {} {
    # Get the current proc's name
    set procName [lindex [info level 0] 0]
    puts "Entering $procName"
}

myProc

