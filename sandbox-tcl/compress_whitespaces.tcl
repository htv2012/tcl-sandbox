#!/usr/bin/env tclsh

# whatis: Compress the list and time it

proc timeIt {listSize} {
	puts "\nList size = $listSize"
	set list [string repeat "x         " $listSize]
	set firstElement [lindex $list]
	set fmt "%20s: %8.2f ms"
	
	# Method 2: list {*}
	set timingMessage [time {
		set tempList $list
		set tempList [list {*}$tempList]
	}]
	set timing [scan $timingMessage %f]
	puts [format $fmt "list {*} method" $timing]
	
	# Method 3: eval list
	set timingMessage [time {
		set tempList $list
		set tempList [eval list $tempList]
	}]
	set timing [scan $timingMessage %f]
	puts [format $fmt "eval list method" $timing]
	
	# Method 4: concat {*}
	set timingMessage [time {
		set tempList $list
		set tempList [concat {*}$tempList]
	}]
	set timing [scan $timingMessage %f]
	puts [format $fmt "concat {*} method" $timing]
	
	# Method 1: lset
	set timingMessage [time {
		set tempList $list
		lset tempList 0 $firstElement
	}]
	set timing [scan $timingMessage %f]
	puts [format $fmt "lset method" $timing]
	
}

foreach listSize {10 100 1000 10000 100000} {
	timeIt $listSize
}
