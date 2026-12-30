#!/usr/bin/env tclsh
# Slave script: simulate some lengthy operations

puts "  slave #$argv starts"
after 10000
puts "  slave #$argv ends"
