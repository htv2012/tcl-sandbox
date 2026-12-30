#!/bin/sh
# \
exec tclsh "$0" ${1+"$@"}

# Try out namespace in Tcl

variable server "global server"

namespace eval  ns1 {
    variable server "ns1 server"
    namespace eval ns2 {}
}

proc ns1::globvar {} {
    global server
    puts "globvar: server = $server"
}

proc ns1::nsvar {} {
    variable server
    puts "nsvar:   server = $server"
}

proc ns1::ns2::globvar {} {
    global server
    puts "globvar: server = $server"
}

proc ns1::ns2::nsvar {} {
    variable ::ns1::server; # Reference the variable in parent's space
    puts "nsvar:   server = $server"
}


puts "\nIn NS1:"
ns1::globvar
ns1::nsvar
puts "\nIn NS2:"
ns1::ns2::globvar
ns1::ns2::nsvar
