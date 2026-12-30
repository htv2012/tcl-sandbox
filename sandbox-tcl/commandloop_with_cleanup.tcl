#!/usr/bin/env tclsh

package require Tclx

# Arrange for cleanup 
rename exit oldExit
proc exit {} {
    puts "Goodbye"
    oldExit
}

puts "Starts command loop"
commandloop
