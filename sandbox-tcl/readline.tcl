package require tclreadline 

proc ::tclreadline::prompt1 {} { return "%% " }
puts "

tclreadline editing basic:
* Up/down arrows to select previous/next command
* Left/right arrows also works intuitively
* Ctrl-A move to the beginning of the line
  (Ctrl-A a, if you use the screen command)
* Ctrl-E move to the end of the line

"
::tclreadline::Loop
