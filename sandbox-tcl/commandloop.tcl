#!/usr/bin/env tclsh

package require Tclx

proc myPrompt {} { return "command loop ==> " }

puts "Starts command loop"
commandloop -prompt1 myPrompt -endcommand { puts "\n\nC L E A N    U P" }
puts "Goodbye"
