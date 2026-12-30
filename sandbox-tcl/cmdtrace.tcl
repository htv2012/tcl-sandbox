#!/usr/bin/env tclsh
# Try out cmdtrace, run it from the terminal and watch the trace

package require Tclx

proc a {msg} { puts "A: $msg" }
proc b {msg} { a "B: $msg" }
proc c {msg} { b "C: $msg" }

#
# Turn on command trace, which will display a trace upon entering each
# command
#
# on = turn on for all levels, use an integer to indicate which level to
# display with the top level is 1
#
# notruncate = do not truncate the name of the identifiers
#
# procs = Enable tracking of procedures only
#
cmdtrace on notruncate procs

# This command will trigger the command trace
c "this is c"
