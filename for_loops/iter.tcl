#!/usr/bin/env tclsh


proc iter {theList {startValue 0}} {
	set i $startValue
	set indexItemList {}
	foreach item $theList {
		lappend indexItemList $i $item
		incr i
	}
	return $indexItemList
}


#
# Main
#

set li {a b c}
foreach {i item} [iter $li] {
	puts "$i - $item"
}