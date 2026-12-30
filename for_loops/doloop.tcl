#!/usr/bin/env tclsh


# Do until
proc do {body untilOrWhile cond} {
	while 1 {
		uplevel 1 $body
		set conditionResult [uplevel 1 expr $cond]
		if {$conditionResult && $untilOrWhile == "until"} {
			break
		}
		if {!$conditionResult && $untilOrWhile == "while"} {
			break
		}
	}
}


#
# Test
#
puts "--- do until ---"
set i 0
do {
	puts "i = $i"
	incr i
} until {$i >= 3}

puts "--- do while ---"
set i 0
do {
	puts "i = $i"
	incr i
} while {$i < 3}
