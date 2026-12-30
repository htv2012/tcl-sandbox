#!/usr/bin/env tclsh

# Try out the log package
package require log

# Displays all levels, sorted
puts "Levels, sorted from lowest to highest:"
foreach level [lsort -command ::log::lvCompare [::log::levels]] {
    puts -nonewline " $level"
}
puts ""

log::log notice "this is a notice"
::log::log debug "x = 1"
::log::log alert "this is an alert"
