#!/usr/bin/env tclsh

# How to cancel a timer
# Scenario: ask a Y/N question, assume Y after N seconds

proc confirm {prompt} {
    puts -nonewline $prompt
    flush stdout
    gets stdin answer
    return $answer
}

# Main
set answer [confirm "Do you want to rm *?"]
puts "the answer was >$answer<"