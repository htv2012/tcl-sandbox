#!/bin/bash
# \
exec tclsh "$0" "$@"

# ======================================================================
# This script is launched by main.tcl, then the two communicate via
# socket. Main.tcl will send request, this script will response to them
# until it receives a quit request.
# ======================================================================

set verbose 0
proc dbg {msg} { if {$::verbose != 0} {puts $msg} }

proc on_connect {sock clientAddress clientPort} {
    fileevent $sock readable [list handle_input $sock]
    dbg "phone: connected to $clientAddress"
}

proc answerPhone {} {
    vwait ::hangup
    return answering
}

proc recordMessage {} {
    vwait ::hangup
    return recording
}

proc handle_input {f} {
    # Handle incoming transmission
    gets $f line

    switch -regexp -- $line {
        close {
            puts $f "bye"; flush $f
            fileevent $f readable {}
            close $f
            set ::finished 1
        }

        getExtension {
            # Initialize the phone
            set myExt 30630
            puts $f $myExt; flush $f
        }

        answer {
            # Answer the phone
            after 200 incr ::hangup
            puts $f [answerPhone]; flush $f
        }

        record {
            # Record a message
            after 200 incr ::hangup
            puts $f [recordMessage]; flush $f
        }

        default {
            # Assume that the main script wants to execute a line
            catch {uplevel \#0 $line} result
            puts $f $result; flush $f
        }

    }
}

#
# main body of the script
#
dbg "phone: connection ready"
eval "variable $argv"; # set a few var, including port, per main.tcl
socket -server on_connect $port
set hangup 0
set finished 0
vwait finished
