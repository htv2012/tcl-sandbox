#!/usr/bin/env tclsh

# Fortune cookie server

package require math

proc getCookie {} {
    set index [::math::random $::COOKIES_COUNT]
    return [lindex $::cookies $index]
}

proc handler {channel clientAddress clientPort} {
    set cookie [getCookie]
    puts "$clientAddress: $cookie"
    puts $channel $cookie
    close $channel
}

#
# main
#

# Set up the cookies
set cookies {
    "Clear sky: code for 'Our cloud server is down'"
    "It works on my machine"
    "I cannot find the `ANY` key"
    "I refuse to use smart phone until they come with Control-Alt-Delete"
}
set COOKIES_COUNT [llength $cookies]

# Set up the server
puts "Server started, Ctrl+C to quit"
set port 5555
socket -server handler $port
vwait forever
