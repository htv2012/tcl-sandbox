#!/usr/bin/env tclsh

# How can I call a procedure, which produces stdout output, and capture
# stdout?

proc produce_output {} {
    puts "Goodbye Friday"
    puts "Hello, weekend"    
}

if {[lindex $::argv 0] == "-run"} {

	# If command line contains a special flag, run the procedure in
	# question
	produce_output

} else {
	
	# By default, we will run this script again, with a special flag
	# and capture the output
	
	set output [exec tclsh [info script] -run]
	puts "Output: >$output<"

}
