#!/usr/bin/env tclsh

# Add a number of dates
proc dateIncr {clockSeconds {numberOfDays 1}} {
    upvar 1 $clockSeconds refClockSeconds
    set refClockSeconds [expr {$refClockSeconds + $numberOfDays * 24 * 60 * 60}]
}

# Example of use
puts -nonewline "\n\nToday is: "
set theDate [clock seconds]
puts [clock format $theDate -format "%B %d %Y"]

puts -nonewline "Tomorrow is: "
dateIncr theDate
puts [clock format $theDate -format "%B %d %Y"]

puts -nonewline "A week ago is "
dateIncr theDate -8
puts [clock format $theDate -format "%B %d %Y"]

