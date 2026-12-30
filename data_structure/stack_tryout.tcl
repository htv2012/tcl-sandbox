#!/usr/bin/env tclsh

package require struct::stack

struct::stack mystack

mystack push a b c
while {[mystack size] > 0} {
    set token [mystack pop]
    puts $token
}

