#!/usr/bin/env tclsh

package require struct::list

#
# Demo: use struct::list filter to find which token is True, False
#

proc isTrue {token}  { string is true -strict $token }
proc isFalse {token} { string is false -strict $token }
proc isNeither {token} {
    expr {!(
        [string is true  -strict $token] || 
        [string is false -strict $token])}
}

set tokens {-2 -1 0 1 2 yes no Yes No YES NO on off On Off ON OFF
    true false True False TRUE tr FALSE f Y N OK FAIL}
    
set trueTokens    [::struct::list filter $tokens isTrue]
set falseTokens   [::struct::list filter $tokens isFalse]
set neitherTokens [::struct::list filter $tokens isNeither]

puts "True:    $trueTokens"
puts "False:   $falseTokens"
puts "Neither: $neitherTokens"
puts ""

#
# Demo: use filterfor this time
#

set tokens {-2 -1 0 1 2 yes no Yes No YES NO on off On Off ON OFF
    true false True False TRUE tr FALSE f Y N OK FAIL}
    
set trueTokens    [::struct::list filterfor t $tokens {[string is true -strict $t]}]
set falseTokens   [::struct::list filterfor t $tokens {[string is false -strict $t]}]
set neitherTokens [::struct::list filterfor t $tokens {
    !([string is true -strict $t] || [string is false -strict $t])
}]

puts "True:    $trueTokens"
puts "False:   $falseTokens"
puts "Neither: $neitherTokens"
puts ""
