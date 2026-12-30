#!/bin/sh
# \
exec tclsh "$0" ${1+"$@"}

#
# Which token is considered true/false?
#
set tokens {-2 -1 0 1 2 10 yes no Yes No YES NO on off On Off ON OFF
    true false True False TRUE FALSE Y N OK FAIL}

set trueTokens {}
set falseTokens {}
set neitherTokens {}

foreach token $tokens {
    if {[string is true -strict $token]} {
        lappend trueTokens $token
    } else {
        if {[string is false -strict $token]} {
            lappend falseTokens $token
        } else {
            lappend neitherTokens $token
        }
    }
}

puts "True:    $trueTokens"
puts "False:   $falseTokens"
puts "Neither: $neitherTokens"
