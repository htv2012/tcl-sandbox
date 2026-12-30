    #!/usr/bin/env tclsh


    set myword ipsum
    set myfile test.txt

    set output [exec sed -n "10,$ \{ /$myword/= \}" $myfile]
    puts $output

    package require fileutil
    proc grep_demo {myword myfile} {
        foreach line [fileutil::grep $myword $myfile] {
            # Each line is in the format:
            # filename:linenumber:text
            set lineNumber [lindex [split $line :] 1]
            if {$lineNumber >= 10} { puts $lineNumber}
        }
    }

    puts "---"
    puts [grep_demo $myword $myfile]
