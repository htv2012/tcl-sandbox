#!/usr/bin/env tclsh

# keyedlist_2_nested.tcl - Nested keys

package require Tclx

proc keylprint {listvalues {indentationLevel 0} {indentString "    "}} {
    foreach key [keylkeys listvalues] {
        set value [keylget listvalues $key]

        puts -nonewline [string repeat $indentString $indentationLevel]

        try_eval {
            # Attempt to treat the value as a nested keyedlist
            set subkeys [keylkeys listvalues $key]
            set sublistvalues [keylget listvalues $key]
            puts "$key:"
            keylprint $sublistvalues [expr {$indentationLevel + 1}] $indentString
        } {
            # The value is not a nested keyedlist
            puts "$key: $value"
        }
    }
}

# Create the initial keyed list
keylset user unix.shell         bash 
keylset user unix.alias         haivu
keylset user unix.home          /home/haiv 
keylset user unix.workspace     /workspaces/haivu
keylset user windows.domain     ACCOUNTING 
keylset user windows.workspace  \\\\fileserver1\\workspaces\\haivu
keylset user comp.vm144.ip      10.0.1.5
keylset user comp.vm144.version win7
keylset user comp.vm122.ip      10.0.1.6
keylset user comp.vm122.version winxp

keylprint $user
