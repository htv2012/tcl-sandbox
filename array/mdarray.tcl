#!/bin/sh
# \
exec tclsh "$0" ${1+"$@"}

# ======================================================================
#
# mdarray.tcl
# 
# How to simulate multidimentional array
#
# Author: Hai Vu
#
# ======================================================================

# 
# Get the keys for a given dimension. The first dimension is 0
#
proc getKeys {ar {dimension 0}} {
    upvar 1 $ar refArray

    # keyList will hold the keys for a given dimension
    set keyList {}

    # Add the keys to the list
    foreach keySet [array names refArray] {
        lappend keyList [lindex [split $keySet ,] $dimension]
    }

    # sort and eliminate duplicates from the key list
    set keyList [lsort -unique $keyList]
    return $keyList
}

# ======================================================================
#
# main
#
# ======================================================================

# Create a 2-dimentional array, using comma to simulate 2D
# Note that dog does not have entry for eye-color and cat does not have
# entry for weigh
set ar(dog,name)      Duey
set ar(dog,age)       7
set ar(dog,weigh)     75
set ar(cat,name)      Tristant
set ar(cat,age)       5
set ar(cat,eye-color) blue

# Get the keys for each dimension
set pets   [getKeys ar 0]; # First dimension: cat, dog
set traits [getKeys ar 1]; # Second dimension: name, age, ...

puts "\nThe keys for each dimension:"
puts "  Pets   = $pets"
puts "  Traits = $traits"

# Access the 2D array using the two loops. The if statement deals with
# missing information, e.g. there is no ar(dog,eye-color)
puts "\nPets information:"
foreach pet $pets {
    foreach trait $traits {
        if {[info exists ar($pet,$trait)]} {
            puts "  $pet's $trait is $ar($pet,$trait)"
        }
    }
    puts ""
}

