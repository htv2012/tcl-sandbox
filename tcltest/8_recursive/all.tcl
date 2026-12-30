#!/bin/sh
# \
exec tclsh "$0" ${1+"$@"}

package require tcltest
tcltest::configure -testdir [file dirname [file normalize [info script]]]
eval tcltest::configure $argv
tcltest::runAllTests

parray tcltest::numTests