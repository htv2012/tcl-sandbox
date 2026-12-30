#!/usr/bin/env tclsh

# ======================================================================
#
# Header: load_array.tcl
#
# About:
#   Load an array from file (saved with save_array.tcl)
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

# Delete data file to start from scratch
set dataFile array.txt

# Create a "tie" between an array and a file
array set myArray {}
set myTie [tie::tie myArray -open file $dataFile]

puts "Array loaded from file:"
parray myArray

