#!/usr/bin/env tclsh
package require Tclx

# Generate a proc greet from body of one or more files
append body [read_file hello.tcl] [read_file goodbye.tcl]
proc hello_goodbye {name} $body

# Call it
hello_goodbye "World"

# Write to file
saveprocs out.tcl hello_goodbye
