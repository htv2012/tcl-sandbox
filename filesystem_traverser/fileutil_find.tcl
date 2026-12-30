#!/usr/bin/env tclsh

package require fileutil

proc myfilter {name} {
    # An example filter: Returns True for *.bak, *.pyc
    set extension [file extension $name]
    if {[lsearch {.pyc .bak} $extension] != -1} {
        return True
    } else {
        return False
    }
}


foreach f [fileutil::find /Users/haiv/src myfilter] {
    puts $f
}