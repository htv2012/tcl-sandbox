#!/usr/bin/env tclsh

# Script to scan a Tcl script and list all the procs

proc listProcsFromFile {fileName} {
    variable procsList
    namespace eval TempNamespace {
        source $fileName
        set procsList [info procs]
    }
    namespace delete TempNamespace
    return $procsList
}

set fileName [lindex $::argv 0]
set procsList [listProcsFromFile $fileName]
puts "File $fileName contains the following procs: $procsList"
