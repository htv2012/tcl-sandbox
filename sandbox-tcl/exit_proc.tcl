#!/bin/sh
# \
exec tclsh "$0" ${1+"$@"}

# ======================================================================
#
# exit_proc.tcl
# 
# Demonstrate the rewrite of exit proc?
#
# Author
# Hai Vu
#
# ======================================================================


rename exit __exit

proc exit { args } {
    global handlerStack

    # Execute all exit handlers before exiting
    if {[info global handlerStack] != ""} {
        puts "Executing handlers before exiting"
        foreach handler $handlerStack {
            catch {uplevel 1 $handler}
        }
    }
    
    # Call the real exit routine this time
    eval __exit $args
}

proc addExitHandler { handler } {
    global handlerStack
    if {[info global handlerStack] == ""} {
        set handlerStack [list $handler]
    } else {
        set handlerStack [linsert $handlerStack 0 $handler]
    }
}


proc handler1 { n msg } { puts "... $msg $n" }
proc handler2 { n } {
    upvar 1 $n refN
    puts "... handler2, n = $refN"
    incr refN
}

#
# main
#
puts "begin test"
set x 5

addExitHandler {handler1 $x "Handler1, n = "}
addExitHandler {handler2 x}

exit 2
puts "this line is never called"
