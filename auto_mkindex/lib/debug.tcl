#!/usr/bin/env tclsh
# Script to simulate debugging

proc dbg {msg} {}
proc dbgVar {varName} {}
proc dbgArray {arrayName} {}
if {[info exists env(DEBUG)] && $env(DEBUG)} {
    proc dbg {msg} { puts $msg }
    proc dbgVar {varName} {
        upvar 1 $varName varValue
        dbg "$varName = $varValue"
    }
    proc dbgArray {arrayName} {
        eval uplevel 1 {parray $arrayName}
    }
}

proc bp {{tag ""}} {
    # Create the prompt with 3 tokens: the stack level, the tag, and
    # "debug> "
	if {![catch {info level -1} who]} {lappend tokens $who}
    if {$tag != ""} {lappend tokens $tag}
    lappend tokens "debug> "
    set prompt [join $tokens " | "]
    
    # Command loop until the user type 'c' to continue
	while 1 {
		puts -nonewline $prompt
		flush stdout
		gets stdin line
		
		if {$line == "h" || $line == "help"} {
            set msg "\nEntering break point. Commands:"
            append msg "  c - continue"
            append msg "  h - help"
            append msg "Other commands will be interepreted by the tclsh\n"
            puts $msg
        } elseif {$line == "c"} {
            break
		} else {
		    catch {uplevel 1 $line} res
		    puts $res
        }
	}
 }
