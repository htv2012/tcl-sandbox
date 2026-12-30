#!/usr/bin/env tclsh

proc isLastDayOfTheMonth {dmy} {
    set currentDate [clock scan $dmy]
    set nextDate [expr {$currentDate + (60*60*24)}]
    set nextDayOfTheMonth [clock format $nextDate -format "%d"]
    return [expr {$nextDayOfTheMonth == "01"}]
}

set dmy [lindex $::argv 0]
puts "Current date: $dmy"
puts "Last of the month? [isLastDayOfTheMonth $dmy]"
