#!/usr/bin/env tclsh

# Example of using the struct::set
package require struct::set

# Create set 1
puts "Adding a b c to set 1"
set set1 {}
struct::set include set1 a
struct::set include set1 b
struct::set include set1 c
puts "set 1 = $set1"
puts "count = [struct::set size $set1]"

# Test membership
if {[struct::set contains $set1 a]} {
    puts "a is in set 1"
}

# Create set 2
puts "\nAdding c d to set 2"
set set2 {}
struct::set include set2 c
struct::set include set2 d
puts "set 2 = $set2"

# Some set operations
puts ""
puts "Set operations: set1 op set2"
puts "Union = [struct::set union $set1 $set2]"
puts "Intersect = [struct::set intersect $set1 $set2]"


