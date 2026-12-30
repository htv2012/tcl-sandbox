#!/usr/bin/env tclsh

proc reversechars {buffer} {
	set length [string length $buffer]
	set newbuffer {} 
	for {set i [expr $length - 1]} {$i >= 0} {incr i -1} {
		append newbuffer [string range $buffer $i $i]
	}
	return $newbuffer
}

puts [reversechars "abc"]
puts [reversechars "Normal Operation"]
puts [reversechars "X"]

#proc reversewords {buffer} {
#	set list [split $buffer " "]
#	set tokencount [llength $list]
#	set reversedlist [list]
#	for {set i [expr $tokencount - 1]} {$i >= 0} {incr i -1} {
#		lappend reversedlist [lindex $list $i]
#	}
#	set result [join $reversedlist " "]
#	return $result
#}

proc reversewords {buffer} {
	set list [split $buffer " "]
	set length [llength $list]
	set reversedlist [list]
	for {set i [expr $length - 1]} {$i >= 0} {incr i -1} {
		lappend reversedlist [lindex $list $i]
	}
	set result [join $reversedlist " "]
	return $result
}
puts [reversewords "one  two three"]
puts [reversewords "Anna Karenina.  Tolstoy, Leo."]
