#!/usr/bin/env tclsh

# ======================================================================
#
# Package: debug
#
# Purpose:
# This package provides debugging tools for Tcl scripts. When debugging
# is turned on, the dbg* procedures will output the users' messages to
# the standard output. When debugging is turned off (the default), the
# dbg* procedures will not have any effect: they will produce no output.
# Consequently, the user can leave the debugging lines in the script at
# all times.
#
# Usage:
# > package require debug
# > namespace import debug::*; # this is optional
#
# To turn on/off debugging, set the environment variable to 1 or 0,
# respectively:
# > setenv DEBUG 1    # for C-shell (csh or tcsh)
# > export DEBUG=1    # for borne and bash
# > set env(DEBUG) 1; # from within a Tcl script
#
# Author:
# Hai Vu (haiv@cisco.com)
#
# ======================================================================

# Prevent multiple inclusion
if {[info exists pkgIncluded(debug_debug_tcl)]} { return }
set pkgIncluded(debug_debug_tcl) 1

package provide debug 1.1
# Namespace: debug
namespace eval debug {
    namespace export *
}

# ======================================================================
#
# proc: dbg
#
# When debugging is on, output the users' messages to the standard
# output. When debugging is off, produce no output.
#
# Parameters:
# msg - the message to output
#
# Example:
# > package require debug
# > debug::dbg "Enter proc serverConnect"
#
# > # import all procedures from the debug name space to reduce typing
# > package require debug
# > namespace import debug::*
# > dbg "Enter proc serverConnect"
#
# ======================================================================

proc debug::dbg {msg {tag "DEBUG:"}} {
    if {![dbgIsOn]} { return }
    puts "$tag $msg"
    flush stdout
}

proc debug::dbgErr {msg} {
    dbg $msg "ERROR:"
}

# ======================================================================
#
# proc: dbgVar
#
# DbgVar displays the value of a variable to the standard output when
# debugging is on. It produces no output when debugging is off.
#
# Parameters:
# varName - The name of the variable. Please note: The caller should
# pass in the name of the variable instead of its value. That means the
# caller should not precede the variable name with a dollar sign.
#
# Example:
# The code...
# > package require debug
# > set myVar 15
# > debug::dbgVar myVar
#
# The output...
# > myVar = 15
#
# ======================================================================

proc debug::dbgVar {varName} {
    if {![dbgIsOn]} { return }
    if {[catch {eval uplevel 1 {parray $varName}}]} {
        upvar 1 $varName varValue
        dbg "$varName = >$varValue<"
    }
}

proc debug::dbgIsOn {} {
    set dbgOn 0
    if {[info exists ::env(DEBUG)] \
        && [string is true -strict $::env(DEBUG)]} {
        set dbgOn 1
    }

    return $dbgOn
}

# ======================================================================
#
# proc: bp
#
# If debugging is on, bp will set a break point, allowing the user to
# interact with the script. Bp will have no effect when debugging is
# off.
#
# Parameters:
# tag - Optional. Bp will use this tag as part of its prompt. The caller
# can use this tag to name the break point, thus distinguish it from
# other break points within the script.
#
# ======================================================================

proc debug::bp {{tag ""}} {
    if {![dbgIsOn]} { return }

    # Create the prompt with 3 tokens: the stack level, the tag, and
    # "debug> "
    if {![catch {info level -1} who]} {lappend tokens $who}
    if {$tag != ""} {lappend tokens $tag}
    lappend tokens "debug> "
    set prompt [join $tokens "|"]
    puts "Enter a break point, issue commands or type 'c' to continue"
    
    # Command loop until the user type 'c' to continue
    while {true} {
        puts -nonewline $prompt
        flush stdout
        gets stdin line
        
        switch -- $line {
            "c" { break }
            default {
                catch {uplevel 1 $line} res
                puts $res
            }
        } ;# Switch
    } ;# While
} ;# proc debug::bp

proc debug::dbgDict {varName} {
    upvar 1 $varName varValue
    dbgVar varName
    if {[dbgIsOn]} {
        dbg "$varName = "
        set longestKey 0
        if {[info commands dict] != ""} {
            set keyList [lsort [dict keys $varValue]]
        } else {
            array set ar $varValue
            set keyList [array names ar]
        }

        foreach key $keyList {
            set keyLength [string length $key]
            if {$longestKey < $keyLength} {
                set longestKey $keyLength
            }
        }

        foreach key $keyList {
            if {[info commands dict] != ""} {
                set value [dict get $varValue $key]
            } else {
                set value $ar($key)
            }
            dbg [format "    %-*s = %s" $longestKey $key $value]
        }
    }
}
