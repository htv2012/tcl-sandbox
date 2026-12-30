#!/usr/bin/env tclsh
package require tcltest

proc fib {number} {
    if {$number == 0 || $number == 1} {
        return $number
    }
}

test fib0 "fib(0) should equal 0" -body {fib 0} -result 0
cleanupTests
