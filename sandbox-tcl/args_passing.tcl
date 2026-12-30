#!/bin/sh
# \
exec tclsh "$0" ${1+"$@"}

# Demo: passing args from one proc to another

# p1: simply displays the arguments, one per line
proc p1 {args} {
    foreach a $args {
        puts "- '$a'"
    }
}

# Incorrect
proc p2 {args} {
    p1 $args
}

# Correct, pre TCL 8.5
proc p3 {args} {
    eval p1 $args
}

# Correct, since TCL 8.5
proc p4 {args} {
    p1 {*}$args
}

# ======================================================================
# Main
# ======================================================================

puts "\nCalls p1 without eval, so the result is incorrect"
p2 1 2 "number three" 4

puts "\nCalls p1 and use eval for the correct result"
p3 1 2 "number three" 4

puts "\nCalls p1 and use TCL 8.5 for the correct result"
p4 1 2 "number three" 4
