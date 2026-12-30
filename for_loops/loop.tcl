#!/usr/bin/env tclsh

package require Tclx

set li {a b c}
loop i 0 [llength $li] {
	puts "$i [lindex $li $i]"
}