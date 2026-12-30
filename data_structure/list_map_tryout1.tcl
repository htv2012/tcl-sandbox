#!/usr/bin/env tclsh

package require struct::list

# Demo: ::struct::list mapfor

set bills {
    {Water 80}
    {Electricity 130}
    {Gas 35}
}
set total 0

set billAmounts [::struct::list mapfor bill $bills {
    set amount [lindex $bill 1]
    incr total $amount
}]

puts "Total: $total"


# Using map instead of mapfor

proc getAmount {bill} { lindex $bill 1 }
set total 0
foreach amount [::struct::list map $bills getAmount] {
    incr total $amount
}
puts "Total: $total"