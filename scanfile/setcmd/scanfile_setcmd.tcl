#!/usr/bin/env tclsh

    # Scan a .tcl file for the set commands and process them

    package require Tclx

    # Open a file, skip error checking for simplicity
    set inputFile [open sample.tcl r]

    # Scan the file 
    set scanHandle [scancontext create]
    scanmatch $scanHandle {^\s*set} {
        lassign $matchInfo(line) setCmd varName varValue
        puts "$varName = \"$varValue\""
    }
    scanfile $scanHandle $inputFile
    close $inputFile
