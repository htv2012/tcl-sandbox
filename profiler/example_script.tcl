#!/usr/bin/env tclsh

proc test1 {} {
    puts "This is test1"
}

proc test2 {} {
    puts "This is test2"
}

proc call_all_tests {} {
    test1
    test2
}

# main
for {set i 0} {$i < 5} {incr i} { test1 }
for {set i 0} {$i < 10} {incr i} { test2 }
call_all_tests
