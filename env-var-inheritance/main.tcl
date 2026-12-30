#!/usr/bin/env tclsh

#
# Demo: Child process inherit the environment variable of the parent
#

set env(SPELL) Abracadabra
puts "Parent, SPELL=$env(SPELL)"
puts [exec tclsh child.tcl]
puts "---"

set env(SPELL) bound
puts "Parent, SPELL=$env(SPELL)"
puts [exec tclsh child.tcl]

puts "Back to parent"
