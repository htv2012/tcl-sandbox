#after demo

proc one {} {puts One}
proc two {} {puts Two}
proc finish {} {set ::done 1}

set done 0
after 3000 one
after 1000 two
after 5000 finish
puts "Three"
puts "Waiting for the done variable"
vwait done
