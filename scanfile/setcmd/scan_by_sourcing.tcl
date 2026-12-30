#!/usr/bin/env tclsh

namespace eval ::foo { source sample.tcl }

foreach varName [info vars ::foo::*] {
    set varValue [set $varName]
    set varName [string map {::foo:: {}} $varName]
    puts "$varName = $varValue"
}

