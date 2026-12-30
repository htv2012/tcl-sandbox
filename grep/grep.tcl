#!/usr/bin/env tclsh

package require fileutil

# Search for ipsum in test.txt
foreach match [fileutil::grep "ipsum" {test.txt grep.tcl}] {
    puts $match
}

