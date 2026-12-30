#!/usr/bin/env tclsh

package require Tclx

if { $argc < 1 } {
    puts "syntax: script filename"
    exit
}

set fileName [lindex $argv 0]
set fileHandle [open $fileName r]

set scanHandle [scancontext create]
scanmatch $scanHandle {^M.*} {
    set ::refLine $matchInfo(line)
    puts $::refLine
}

scanfile $scanHandle $fileHandle
