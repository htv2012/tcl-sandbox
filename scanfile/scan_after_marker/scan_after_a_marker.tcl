#!/usr/bin/env tclsh

# Scan a data file:
# - Pass a 1:00PM
# - After that, look for lines with 'copying' and get the file name,
#   which is the last field


package require Tclx

proc scan_file {fileName prePattern pattern} {
    puts "prePattern>$prePattern<"
    puts "pattern>$pattern<"
    set scanHandle [scancontext create]
    set prePatternFound 0

    scanmatch $scanHandle $prePattern {
        set prePatternFound 1
    }

    scanmatch $scanHandle $pattern {
        if {$prePatternFound} {
            puts [lindex $matchInfo(line) end]
        }
    }

    set fileHandle [open $fileName r]
    scanfile $scanHandle $fileHandle
}

#
# Test it out
#

scan_file sample.log {time: 1:00PM} {copying}
