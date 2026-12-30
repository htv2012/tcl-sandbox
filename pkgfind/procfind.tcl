#!/usr/bin/env tclsh
# Locate the Tcl procedures within a file

package require Tclx
package require struct::set
package require debug
namespace import debug::*

proc findProc {
    {procPattern "*"}
    {dirList ""}
    {wildcardList {*.*tcl *.exp}}} {
    
    if {$dirList == ""} {set dirList $::auto_path}
    # Debug
    dbg "Enter findProc"
    dbgVar procPattern
    dbgVar dirList
    dbgVar wildcardList

    set fileList [findFiles $dirList $wildcardList]
    dbgVar fileList
    set pattern {^\s*(proc|method|itcl::body|body)\s+(\S+)\s+.*$}
    foreach fileName $fileList {
        set lineNumber 0
        for_file line $fileName {
            incr lineNumber
            #debug::dbg $fileName
            if {[regexp $pattern $line all procKeyword procName]} {
                if {[string match $procPattern $procName]} {
                    puts "$fileName\($lineNumber\): $all"
                }
            }
        }
    }
    dbg "Exit findProc"
}

proc findFiles {dirList wildcardList {dirDepth 1}} { 
    debug::dbg "Enter findFiles"
    if {$dirDepth < 0} { return {} }
    set fileList {}

    foreach dir $dirList {
        #debug::dbg $dir
        if {$dir == ""} {set dir "."}
        foreach wildcard $wildcardList {
            # Loop to add each file found to a file list. This is the
            # result this procedure will return.
            # Use struct::set include in a loop instead of struct::set
            # add (more convenient) because the later changes the file
            # order
            foreach fileName \
                [glob -nocomplain -types {f} [file join $dir $wildcard]] {
                struct::set include fileList $fileName
            }
        }

        # Go down the directory depth and continue finding files there.
        incr dirDepth -1
        set subDirList [glob -nocomplain -types {d} [file join $dir "*"]]
        foreach fileName \
            [findFiles $subDirList $wildcardList $dirDepth] {
            struct::set include fileList $FileName
        }
    }
    dbg "File List:\n[join $fileList \n]"
    debug::dbg "Exit findFiles"
    return $fileList
}

# We can't use findProc2 because for_recursive_glob will error out when
# encounters an un-accessible dir
proc findProc2 {
    {procPattern "*"}
    {dirList ""}
    {wildcardList {*.*tcl *.exp}}} {
    
    if {$dirList == ""} { set dirList $::auto_path }

    # Normalize the dir list since 'for_recursive_glob' does not like
    # such tokens as ~
    set normalizedDirList {}
    foreach dir $dirList {
        if {$dir == ""} {
            lappend normalizedDirList "."
        } else {
            set tempDir [glob -nocomplain $dir]
            if {$tempDir != ""} {
                lappend normalizedDirList $tempDir
            }
        }
    }
    set dirList $normalizedDirList
    puts [join $dirList \n]

    set pattern {^\s*(proc|method|itcl::body|body)\s+(\S+)\s+.*$}
    for_recursive_glob fileName $dirList $wildcardList {
        set lineNumber 0
        for_file line $fileName {
            incr lineNumber
            #debug::dbg $fileName
            if {[regexp $pattern $line all procKeyword procName]} {
                if {[string match $procPattern $procName]} {
                    puts "$fileName\($lineNumber\): $all"
                }
            }
        }
    } 1
}

if {$argc == 1} { findProc $argv }
