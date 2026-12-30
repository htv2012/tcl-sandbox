#!/usr/bin/env tclsh

# whatis: struct_tree_tryout1.tcl - Tryout some struct::tree stuff

package require struct::tree

proc vol {t n} { $t keyexists $n volume }
proc vgt40 {t n} {
    if {![$t keyexists $n volume]} { return 0 }
    expr {[$t get $n volume] > 40}
}

struct::tree t; # Create a new tree

# Insert some data
t insert root end 0
t set 0 volume 30
t set 0 bass 25
t set 0 fader 2

t insert root end 1
t insert root end 2
t insert root end 3
t insert root end 4

t insert root end 5
t set 5 volume 50

puts "[t serialize]"

puts "sort:"
puts "[lsort [t children -all root filter vol]]"
