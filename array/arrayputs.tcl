#!/bin/sh
# \
exec tclsh "$0" ${1+"$@"}

# My own version of parray

proc arrayputs {a {pattern *}} {
    upvar 1 $a ar
    set keyList [lsort -dictionary [array names ar $pattern]]
    
    # Calculate the longest key
    set longest 0
    foreach key $keyList {
        set len [string length $key]
        if {$len > $longest} { set longest $len}
    }

    # Print 
    puts "$a:"
    foreach key $keyList {
        puts [format "    %-*s = %s" $longest $key $ar($key)]
    }
}

array set myArray {
    Name "Hai Vu"
    id 5
    FirstName Hai
    lastName Vu
}

puts ""
parray myArray
puts ""
arrayputs myArray
