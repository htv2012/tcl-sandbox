#!/usr/bin/env tclsh

package require fileutil

# Search for ipsum in test.txt
foreach match [fileutil::grep {[Ll]orem} {test.txt}] {
    # Parse the match into filename, linenumber, and text
    regexp {^([^:]+):([^:]+):(.+)$} $match all filename linenumber text
    puts "$filename\($linenumber\) $text"
}

