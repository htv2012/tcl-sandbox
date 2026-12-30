#!/usr/bin/env tclsh

# Problem: how do we sort an array by keys? By values?

package require Tclx

array set ar {a 5 b 3 c 9 d 1}

# First step: turn the array into a keyed list (See Tclx)
set klist {}
foreach {k v} [array get ar] {
	keylset klist $k $v
}

# Second step: sort the keyed list by key
set klist [lsort -index 0 $klist]

puts "\nArray, sorted by key"
foreach k [keylkeys klist] {
	puts "  $k = [keylget klist $k]"
}

# Third step: sort by value, as integer
set klist [lsort -integer -index 1 $klist]

puts "\nArray, sorted by values"
foreach k [keylkeys klist] {
	puts "  $k = [keylget klist $k]"
}
