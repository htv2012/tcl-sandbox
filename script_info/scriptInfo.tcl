#!/usr/bin/env tclsh
# Demonstrate: the use of [info script] to get the file name of this
# script. Also, the use of [file dirname] to extract the directory part
# of the file name
# haivu2004 on Google Mail

puts "Enter scriptInfo.tcl"

# Get the name and directory of the script
set mainName [info script]
set mainDirectory [file dirname $mainName]
puts "Main script = $mainName"
puts "From dir    = $mainDirectory"

# Source the other script
source $mainDirectory/included_file.tcl

puts "Exit scriptInfo.tcl"
