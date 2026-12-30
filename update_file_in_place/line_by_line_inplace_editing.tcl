#!/usr/bin/env tclsh


set TCL_OK 0
set TCL_ERROR 1
set TCL_RETURN 2
set TCL_BREAK 3
set TCL_CONTINUE 4

proc inplace {filename handleVarName lineVarName expression} {
    upvar 1 $handleVarName outfile
    upvar 1 $lineVarName line

    set tempFilename "${filename}.temp"
    set backupFilename "${filename}.bak"
    set infile [open $filename r]
    set outfile [open $tempFilename w]

    while {[gets $infile line] >= 0} {
        set code [catch {uplevel 1 $expression} resultText]
        if {$code == $::TCL_ERROR} {
            return -code $code -errorcode $::errorCode \
                   -errorinfo $::errorInfo $resultText
        } elseif {$code == $::TCL_BREAK} {
            break
        }
    }

    close $infile
    close $outfile

    file copy -force $filename $backupFilename
    file copy -force $tempFilename $filename
}


# Try out
file copy -force original.txt data.txt

inplace data.txt handle line {
    if {[string match "*ipsum*" $line]} {
        continue
    }
    set line [string toupper $line]
    puts $handle $line
    puts $line
    if {[string match "*LIBERO*" $line]} {
        break
    }
}
