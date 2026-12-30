#!/usr/bin/env tclsh
rename unknown original_unknown; # Save the original unknown 

proc getns {name {defaultNS "::"}} {
	set lastSeparatorPosition [string last "::" $name]
	if {$lastSeparatorPosition == -1} {
		return $defaultNS
	} else {
		incr lastSeparatorPosition -1
		return [string range $name 0 $lastSeparatorPosition]
	}
}

proc unknown {args} {
	set procName [lindex $args 0]
	set ns [getns $procName]
	puts "$args, happens in name space -- $ns"

	if {$ns == "::65ABC" || $ns == "65ABC"} {
		# If the invalid proc call happens in our own namespace, then
		# handle it ourselves
		puts "  We will handle this ourselves"
	} else {
		# Otherwise, let the system handles it
		uplevel 1 [list original_unknown {*}$args]
	}
}

#
# Test it out
#
namespace eval ::65ABC {
	proc foo {args} { puts "::65ABC::foo $args" }

	# This will never get called
	proc unknown {args} {
		puts "::65ABC::unknown -- $args"
	}
}

::65ABC::bar hello there; # We will handle this case
65ABC::foobar 1 2 3;      # Also handle this case
foo bar;                  # The system will handle this case

