#!/usr/bin/env tclsh

set picture {
    "|---|\n|\n|\n|\n|\n =======\n"
    "\n|---|\n|   O\n|\n|\n|\n=======\n"
    "\n|---|\n|   O\n|   |\n|\n|\n=======\n"
    "\n|---|\n|   O\n|  /|\n|\n|\n=======\n"
    "\n|---|\n|   O\n|  /|\\\n|\n|\n=======\n"
    "\n|---|\n|   O\n|  /|\\\n|  /\n|\n=======\n"
    "\n|---|\n|   O\n|  /|\\\n|  / \\\n|\n=======\n"
}
set errorsThreshold [llength $picture]

proc getRandomWord {{fileName hangman.words}} {
    set wordsFile [open $fileName]
    set contents [read $wordsFile]
    close $wordsFile

    set words [split [string trim $contents]]
    set index [expr {int(rand() * [llength $words])}]
    set word [lindex $words $index]
    return [string toupper $word]
}

#
# Main
#
set word [getRandomWord]
set errorsCount 0
while {$errorsCount < $errorsThreshold} {
    puts "\n[lindex $picture $errorsCount]"
    for {set i 0} {$i < [string length $word]} {incr i} {
        puts -nonewline "_ "
    }
    puts "\n"
    incr errorsCount
}