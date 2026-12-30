#!/usr/bin/env tclsh

# Scan a text file for a pattern
# scancontext: http://wiki.tcl.tk/2046
# scanmatch: http://wiki.tcl.tk/2048
# scanfile: http://wiki.tcl.tk/2047

package require Tclx

# Prepare to scan text in a file
set scanner [scancontext create]

# What text to scan and what to do when found
scanmatch -nocase $scanner "random string" {
    puts "$::matchInfo(linenum): $::matchInfo(line)"
}

# Open file for scanning and start scanning
set fileHandle [open data.txt]
scanfile $scanner $fileHandle

# Done, clean up
scancontext delete $scanner
close $fileHandle
