#!/usr/bin/env tclsh
# simpleMain.tcl -- Spawn 1 child process and wait for it to finish
    package require Tclx

    puts "main begins"

    puts "Launch child script"
    set childPid [exec tclsh child.tcl 0 &]
    puts "Child PID: $childPid"

    puts "Do something now..."
    after 1000

    puts "Now wait for child to finish"
    lassign [wait $childPid] pid howEnded exitCode

    puts "Process $pid ended with reason ($howEnded) and exit code ($exitCode)"
    puts "main ends"
