#!/usr/bin/env tclsh
# Does the return statement within a sourced file work correctly?
# How to verify: Run this script and there should not be any output
# between steps 2 and 3

puts "1. Before sourcing"
source globals.tcl
puts "2. Before sourcing again"
source globals.tcl
puts "3. End"
