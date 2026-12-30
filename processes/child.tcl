#!/usr/bin/env tclsh
# child script: simulate some lengthy operations

proc randomTime {min max} {
	return [expr { int(rand() * ($max - $min) + $min) }]
}


set durationInMiliseconds [randomTime 10000 40000]
set durationInSeconds [expr { $durationInMiliseconds / 1000 }]
puts "  child #$argv runs for $durationInSeconds seconds"
after $durationInMiliseconds
puts "  child #$argv ends"
