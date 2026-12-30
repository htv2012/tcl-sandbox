#!/usr/bin/env tclsh

# Prints out calendar with today's date highlighted
# Author: Hai Vu (Gee Mail: haivu2004)

package require Tclx

proc isLeap {year} {
    if {[expr {$year % 400}] == 0} { return 1 }
    if {[expr {$year % 100}] == 0} { return 0 }
    if {[expr {$year % 4}] == 0} { return 1 }
    return 0 
}

set weekdayList "Sun Mon Tue Wed Thu Fri Sat"

set now [clock seconds]
set monthName [clock format $now -format %B]

set month [clock format $now -format %m]
set today [string trimleft [clock format $now -format %d] 0]
set year  [clock format $now -format %Y]

puts ""
puts "$monthName $year"
puts $weekdayList

# Display the blank spaces before the first day of the month
set blank [clock format [clock scan $month/7/$year] -format %a]
foreach d $weekdayList {
    puts -nonewline "    "
    if {$d == $blank} { break }
}

# Calculate the last day of the month
array set lastDayOf { 1 31 2 28 3 31 4 30 05 31 6 30
                      7 31 8 31 9 30 10 31 11 30 12 31 }

# Leap year: February should have 29 days.
if {[isLeap $year]} {
    set lastDayOf(2) 29
}

# Display the days of the month
for {set day 1} {$day <= $lastDayOf($month)} {incr day} {
    set fmt "%3d "
    if {$day == $today} { set fmt ">%2d<" }
    puts -nonewline stdout "[format $fmt $day]"
    set weekday [clock format [clock scan $month/$day/$year] -format %a]
    if {$weekday == "Sat"} { puts stdout " " }
}
puts ""

