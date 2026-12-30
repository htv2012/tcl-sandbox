# Find a missing items in a sequence
# Given: {1 3 5 7}
# Return missing items: {2 4 6}


proc missing {seq} {
	set seq [lsort $seq]
	set smallest [lindex $seq 0]
	set largest [lindex $seq end]

	array set found {}
	foreach item $seq { set found($item) 1 }
	set out {}
	for {set item $smallest} {$item < $largest} {incr item} {
		if {[array names found $item] == ""} {
			lappend out $item
		}
	}
	return $out
}

puts "[missing { 1 3 5 7}]"
