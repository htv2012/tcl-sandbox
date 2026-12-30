proc repeat {n body} {
    while {[incr n -1] >= 0} {
        uplevel 1 $body
    }
}

#
# Test
#
repeat 4 {puts "Hello"}
