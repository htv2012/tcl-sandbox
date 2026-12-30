#!/bin/sh
# \
exec tclsh "$0" "$@"

# reference:
# http://aspn.activestate.com/ASPN/Cookbook/Tcl/Recipe/146220
# 
# Submitter: andreas kupries (other recipes)
# Last Updated: 2002/08/22
# Version no: 1.0
# Category: Mathematics and Graphics, Text Processing 


#   puts commas into a decimal number
# Arguments:
#   num     number in acceptable decimal format
#   sep     separator char (defaults to English format ",")
# Returns:
#   number with commas in the appropriate place
#
proc commify {num {sep ,}} {
    while {[regsub {^([-+]?\d+)(\d\d\d)} $num "\\1$sep\\2" num]} {
    }
    return $num
}
