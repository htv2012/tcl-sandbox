#!/usr/bin/env tclsh

package require struct::list

#
# Demo: use struct::list filter to remove comment lines
#

set lines [split {Line one
Line 2
# This is a comment
Line 3
# More comment
# Another one
Line 4} \n]

set noComment [::struct::list filterfor line $lines {![string match #* $line]}]
foreach line $noComment { puts $line }
