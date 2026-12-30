#!/usr/bin/env tclsh
# whatis: Script to display the text contents of the clipboard
puts 0
package require Tk
puts 1
set cb [clipboard]
puts $cb
exit
