#!/usr/bin/env tclsh

# Returns 1 (true) if path is absolute, 0 otherwise. Does not work
# with symbolic links
proc isAbsolute {path} {
    set absolutePath [file normalize $path]
    return [expr {$path eq $absolutePath}]
}

proc tryout {path} {
    puts "$path - [isAbsolute $path]"
}

tryout huddle
tryout /Users/hvu/Dropbox/src/tcl
