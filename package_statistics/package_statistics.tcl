#!/usr/bin/env tclsh

# list1 - list2
proc set_diff {list1 list2} {
    set diff {}
    foreach item $list1 {
        if {[lsearch -exact $list2 $item] == -1} {
            lappend diff $item
        }
    }
    return [lsort $diff]
}

proc packageStatistics {packageName} {
    # Record "before" statistics
    set stat(ns,before) [namespace children]
    set stat(cmd,before) [info commands]

    # Now, import the package in question
    set stat(version) [package require $packageName]

    # Record "after" statistics
    set stat(location) [package ifneeded $packageName $stat(version)]
    set stat(ns,after) [namespace children]
    set stat(cmd,after) [info commands]

    puts "After:"
    parray stat

    # Report package name, version and location
    puts "Package: $packageName version $stat(version)"
    puts "Location:"
    puts "$stat(location)"

    # Show a list of extra commands in the global namespace
    puts "Commands:"
    set stat(cmd,new) [set_diff $stat(cmd,after) $stat(cmd,before)]
    foreach cmd $stat(cmd,new) {
        puts "- $cmd"
    }

    # Show a list of extra commands in each of the extra namespace
    set stat(ns,new) [set_diff $stat(ns,after) $stat(ns,before)]
    foreach ns $stat(ns,new) {
        foreach cmd [info commands ${ns}::*] {
            puts "- $cmd"
        }
    }
}

lappend ::argv csv
set package [lindex $::argv 0]
packageStatistics $package
