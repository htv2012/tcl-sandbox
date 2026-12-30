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

package require tie

puts "Delete data file to start from scratch"
set dataFile array.txt
file delete -force $dataFile

puts "Tie between the array and file"
array set ar {roses red violet blue}
set myTie [tie::tie ar -save file $dataFile]

puts "Modify the array after the tie"
set ar(workspace) /ws/haiv
set ar(extension) 5510

puts "Modify the array after untie"
tie::untie $myTie
set ar(foo) 1

array unset ar
array set ar {}
set myTie [tie::tie ar -open file $dataFile]

puts "Array loaded from file:"
parray ar

