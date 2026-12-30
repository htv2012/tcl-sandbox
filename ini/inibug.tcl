#!/usr/bin/env tclsh
# inifile bug
# 
# Description:
# Create an .ini file from scratch and ended up with an empty file
#
# Steps:
# See the code
#
# Expect:
# A non-empty file
#
# Actual:
# An empty file
#
# Author:
#   Hai Vu (gee mail: haivu2004)

package require Tclx
package require inifile
#source ~/temp/ini.tcl

# Delete the file if exists
set iniFileName bug.ini
if {[file exists $iniFileName]} {
    file delete $iniFileName
}

# Create a new ini file
set iniFileHandle [ini::open $iniFileName w+]

# Add some data
ini::set $iniFileHandle "Suite Info" server 192.168.1.100

# Commit and close
ini::commit $iniFileHandle
ini::close $iniFileHandle

# Bug: at this point, the file bug.ini is created, but empty
puts "Contents of bug.ini:"
puts "---------"
set iniContents [read_file $iniFileName]
puts $iniContents
puts "---------"
if {$iniContents == ""} {
    puts "BUG: the file is empty"
}

