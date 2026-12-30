#!/bin/sh
# \
exec tclsh "$0" ${1+"$@"}

package require cmdline

proc find {args} {
    set flags {
        {server.arg ""   "Which server to search"}
    }

    array set options [cmdline::getoptions args $flags]
    
    if {$options(server) eq "google"} {
        puts "Search Google"
    } elseif {$options(server) eq "?"} {
        puts "Display Help"
    }
}

find -server google one two three
find -server ?
