#!/usr/bin/env tclsh

    package require fileutil

    set matchedLines [fileutil::grep {^\s*set} [lindex $argv 0]]
    foreach line $matchedLines {
        # Each line is in format: filename:line, for example
        # sample.tcl:set foo bar
        set varName [lindex $line 1]
        set varValue [lindex $line 2]
        puts "$varName = $varValue"
    }

