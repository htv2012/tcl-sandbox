#!/usr/bin/env tclsh

# Create an interpreter and restrict the input to just 3 commands

proc f1 {args} { puts "f1:$args" }
proc f2 {args} { puts "f2:$args" }
proc f3 {args} { puts "f3:$args" }

while 1 {
    puts -nonewline ">"
    flush stdout
    gets stdin line
    set cmd [lindex $line 0]
    if {[lsearch {f1 f2 f3 exit} $cmd] != -1} {
        {*}$line
    }
}
