#!/bin/sh
# \
exec tclsh "$0" ${1+"$@"}

# Traverse an application.wadl file and prints out some information

package require tdom

proc eStart {name attList} {
    array set ar $attList
    switch -- $name {
        "resource" {
			puts "$ar(path)"
        }
        "method" {
			puts "  $ar(name) $ar(id)"
        }
    }
}

set p [xml::parser]
$p configure -elementstartcommand eStart
$p parse [read [open application.wadl r]]

