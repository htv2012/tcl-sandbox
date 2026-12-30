#!/usr/bin/env tclsh

# http://stackoverflow.com/questions/20086150/searching-from-list-in-tcl
# Filter a list based on a condition. In this case: item is non zero

set list1 {a b c d e f g h i}
set list2 {0 1 2 0 3 0 0 5 0}
set result {}
foreach item $list1 selector $list2 {
    if {$selector != 0} {
        lappend result $item
    }
}

puts "result = $result"
