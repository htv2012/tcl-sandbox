#!/usr/bin/env tclsh

package require Tclx

set wildcard data*.csv
for_recursive_glob filename {/Users/haiv/src/tcl} {list $wildcard} {
    puts $filename
}