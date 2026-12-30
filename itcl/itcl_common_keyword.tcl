#!/usr/bin/env tclsh

package require Itcl

itcl::class Car {
    private common serial 0
    constructor {} {
        incr serial
        puts "New car, serial number is $serial"
    }
}

Car c1
Car c2

