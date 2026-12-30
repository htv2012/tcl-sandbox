#!/usr/bin/env tclsh

# Syntax: get_callref.tcl pattern filename

package require Tclx

# Parse command line
lassign $argv pattern fileName

# scancontext is a set of rules of what to do when we found a pattern in
# a file
set scanHandle [scancontext create]

# When we scan the file and found the text "callref = ", then we
# save the last token in the line as the call reference.
scanmatch $scanHandle {callref = } {
    set ::savedCallRefLine $matchInfo(line)
}

# When we find the pattern, which a user supplies on the command
# line, we print out the last call reference saved
scanmatch $scanHandle $pattern {
    puts $::savedCallRefLine
    puts $matchInfo(line)
}

# Now open and scan the file
scanfile $scanHandle stdin
