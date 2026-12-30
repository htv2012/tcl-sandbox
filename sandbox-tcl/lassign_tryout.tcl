!/usr/bin/env tclsh
# Tryout lassign

package require Tclx

array set defaults {
    server   clients-cucm2.cisco.com
    port     143
    user     haiv
    password 12345
}

lassign $argv server port user password

foreach tag {server port user password} {
    #if {[set $tag] == ""} { set $tag $defaults($tag) }
    puts [format "%-10s = %s" $tag [set $tag]]
}
