#!/usr/bin/env tclsh

package require fileutil

foreach f [::fileutil::findByPattern /Users/haiv/src {*.pyc *.bak}] {
    puts $f
}