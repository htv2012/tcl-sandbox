package require math

proc randomMAC {} {
    return [format "%02X%02X%02X%02X%02X%02X" \
        [math::random 2 254]                  \
        [math::random 2 254]                  \
        [math::random 2 254]                  \
        [math::random 2 254]                  \
        [math::random 2 254]                  \
        [math::random 2 254]]
}

#
# Test
#

puts "Random MAC Addresses:"
for {set i 0} {$i < 10} {incr i} {
    puts [randomMAC]
}

