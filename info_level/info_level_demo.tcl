#!/bin/sh
# \
exec tclsh "$0" ${1+"$@"}

# Demonstrate the info level, which returns the call stack information
# [info level] returns the current stack level
# [info level 0] returns the information for the current procedure

proc invoke0 {a b c} {
    puts "invoke0 $a $b $c"

    set level [info level]
    puts "... level = $level"
    for {set i [expr 1 - $level]} {$i < $level} {incr i} {
        puts "... Level $i: [info level $i]"
    }
}

proc invoke1 {x y z} {
    puts "invoke1 $x $y $z"
    invoke0 $x $y $z
}

proc invoke2 {x y z} {
    puts "invoke2 $x $y $z"
    invoke1 $x $y $z
}

proc invoke3 {x y z} {
    puts "invoke3 $x $y $z"
    invoke2 $x $y $z
}

invoke3 1 2 3
