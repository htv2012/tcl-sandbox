#!/usr/bin/env tclsh

package require Tclx

# Get the current process' PID
set pid [id process]
puts "This process' PID: $pid"
set parent_pid 0
while {$pid != $parent_pid} {
	set parent_pid [id process parent]
	puts "  Parent PID: $parent_pid"
	set pid $parent_pid
}

puts -nonewline "Press Enter: "
gets stdin line
