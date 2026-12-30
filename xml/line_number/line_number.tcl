#!/usr/bin/env tclsh

package require tdom
package require Tclx

# Contents of message.xml:
# <Message>
# <Subject>Test Message 1</Subject>
# </Message>

dom setStoreLineColumn True; # dom to keep track of line/column
set f [open message.xml]
set doc [dom parse -channel $f]
close $f
set node [$doc getElementsByTagName Subject]
puts "Node <Subject> is on line [$node getLine]"

