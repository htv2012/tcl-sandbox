#!/usr/bin/env tclsh

# helper

puts "\nHelper:"
puts "argv0       = $argv0"
puts "info script = [info script]"

# Execute this block only when this file is invoked by itself
if {[info script] == $argv0} {
    puts "\nHelper is invoked as a stand-alone script"
}

