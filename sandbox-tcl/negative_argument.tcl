#!/usr/bin/env tclsh

package require cmdline

# proc dosomething {args} { puts "dosomething $args" }
# dosomething a b "and c"
# 
# 
proc increment {args} {
    puts "\nincrement $args"
    set options {
        {var.arg {} "The name of the variable"}
        {by.arg  {} "The delta value"}
    }
    array set arg [cmdline::getoptions args $options]
    parray arg
}

increment -var foo -by 5
increment -by 8 -var bar
increment -var foo -by -9
increment -by -1 -var bar