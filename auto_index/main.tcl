#!/usr/bin/env tclsh

# auto_index is how to do things
set auto_index(greet) "source [file join [file dirname [info script]] greet.tcl]"
# parray auto_index
greet John
