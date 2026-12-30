#!/usr/bin/env tclsh
# ======================================================================
#
# File: ini_tryout.tcl
#
# About:
#   Try out the Microsoft Windows' .ini file format
#
# Author:
#   Hai Vu (haiv@cisco.com)
#
# Version:
#   1.0
#
# ======================================================================

package require inifile

proc iniRead {fileName} {
    set f [ini::open $fileName r]
    foreach section [ini::sections $f] {
        puts "\n$section"
        foreach key [ini::keys $f $section] {
            set val [ini::value $f $section $key]
            puts "  $key: $val"
        }
    }
}

proc ini2array {fileName ar} {
    set f [ini::open $fileName]
}

#
# Creates a new file with the following contents:
#
# [User]
# Alias
proc iniCreate {fileName} {
    if {![file exists $fileName]} {
        puts "Create empty file $fileName"
        close [open $fileName w]
    }

    set iniFile [ini::open $fileName]
    ini::set $iniFile User Alias haiv
    ini::set $iniFile User Id    2323
    ini::commit $iniFile
    ini::close $iniFile
}


iniRead perftesttool.cfg
iniCreate temp.ini
