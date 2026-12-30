#!/usr/bin/env tclsh
# This file is sourced by scriptInfo.tcl
# Demonstrate: the [info script] returns the this file's name instead of
# the name of the main script.

puts "\nEnter included_file.tcl"

set includeName [info script]
puts "Include script = $includeName"

set includeDirectory [file dirname $includeName]
puts "Include dir    = $includeDirectory"

puts "Exit included_file.tcl"
