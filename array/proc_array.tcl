#!/usr/bin/env tclsh

    proc process_array {arrayName} {
        upvar 1 $arrayName myArray
        puts "Car is $myArray(CAR)"
    }

    set CLIENT(CAR) "Koenigsegg"
    process_array CLIENT
