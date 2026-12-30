You can use the `Tclx` package, which offer a way to scan file for text. The nice thing about this approach is you can scan for multiple patterns:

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

# Notes

- You can have multiple `scanmatch`, each scans for a different pattern
- Once a match found, `$::matchInfo(line)` contains the whole line. For more information on `matchInfo`, see documentation for [scanmatch](http://wiki.tcl.tk/2048)
- You can scan multiple files using the same scan context

