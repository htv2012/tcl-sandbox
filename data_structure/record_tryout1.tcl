#!/usr/bin/env tclsh


package require struct::record

::struct::record define Dog {breed name} d1 d2
d1 configure -breed Labradore -name Poochie
d2 configure -breed Pug -name Rambo

puts "Breed: [d1 cget -breed], name: [d1 cget -name]"
