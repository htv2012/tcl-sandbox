#!/usr/bin/env tclsh

package require struct::set

# Read two lists from files, assume they are sorted
set list1 [split [read [open list1.txt r]] \n]
puts "List1: [join $list1 {, }]"
set list2 [split [read [open list2.txt r]] \n]
puts "List2: [join $list2 {, }]"

# Process files that are in list1, but not in list2
puts "Files that are in list1, but not list2:"
foreach item [struct::set difference $list1 $list2] {
	puts "- $item"
}

# Process files that are in list2, but not in list1
puts "Files that are in list2, but not in list1:"
foreach item [struct::set difference $list2 $list1] {
	puts "- $item"
}
