#!/usr/bin/env tclsh

# Demonstrate do loop from control and 'loop' from Tclx

package require control
package require Tclx

puts "\nPrints 0 .. 9"
puts "\nUsing Tclx's loop"
loop i 0 10 {
    puts -nonewline "  $i"
}

puts "\nUsing do..until"
set i 0
control::do {
    puts -nonewline "  $i"
    incr i
} until {$i >= 10}

puts "\nUsing do..while"
set i 0
control::do {
    puts -nonewline "  $i"
    incr i
} while {$i < 10}

puts "\nUsing for loop"
for {set i 0} {$i < 10} {incr i} {
    puts -nonewline "  $i"
}

