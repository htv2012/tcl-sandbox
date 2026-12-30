#!/bin/sh 
#\
exec tclsh "$0" ${1+"$@"}

puts "  SCRIPT2 starts"
puts "    argc = $argc"
puts "    argv = >>$argv<<"

foreach arg $argv {
    puts "      '$arg'"
}
puts "  SCRIPT2 ends"

