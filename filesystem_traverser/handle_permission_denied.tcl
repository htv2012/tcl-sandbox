#!/usr/bin/env tclsh

package require fileutil::traverse

proc isAccessible {absPath} {
    return [file readable $absPath]
}

set searchDir /tmp
fileutil::traverse t $searchDir -prefilter isAccessible

puts "\nFiles in $searchDir:"
t foreach fileName {
	puts $fileName
}
