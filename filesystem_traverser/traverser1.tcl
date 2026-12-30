#!/usr/bin/env tclsh

#package require fileutil::traverse
source traverse.tcl

set errorList {}

proc errorHandler {absPath errorMessage} {
    lappend ::errorList $absPath $errorMessage
}

#
# Main
#
set searchDir /tmp
fileutil::traverse t $searchDir -errorcmd errorHandler

puts "\nFiles in $searchDir:"
t foreach fileName {
	puts $fileName
}
