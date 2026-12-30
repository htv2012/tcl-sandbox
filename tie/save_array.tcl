#!/usr/bin/env tclsh

# ======================================================================
#
# Header: tie_tryout.tcl
#
# About:
#   See what's the fuss about the tie package.
#
# Author:
#   Hai Vu
#
# Version:
#   1.0
#
# ======================================================================

package require Tclx
package require tie

puts "Delete data file to start from scratch"
set dataFile array.txt
file delete -force $dataFile

puts "Tie between the array and file"
array set myArray {id 501 name haiv shell bash}
array set myArray {su 1}
set myTie [tie::tie myArray -save file $dataFile]

puts "Modify the array after the tie"
set myArray(workspace) /ws/haiv
set myArray(extension) 5510

tie::untie $myTie

set myArray(foo) 1
