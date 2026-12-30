#!/usr/bin/env tclsh

# ======================================================================
#
# File: xxx
#
# About:
#   xxx
#
# Author:
#   Hai Vu (haiv@cisco.com)
#
# Version:
#   1.0
#
# ======================================================================

# This will not work
proc changeName {name} {
    set name "Grumpy"
}

# This will work
proc reallyChangeName {nameOfVariable} {
    upvar 1 $nameOfVariable name
    set name "Dopey"
}

# This also work, recommended
proc getNewName {oldName} {
    set oldName "Doc"
    return $oldName
}

set dwalf "Happy"
puts "Original ==> $dwalf"

changeName $dwalf
puts "changeName ==> $dwalf"

reallyChangeName dwalf
puts "reallyChangeName ==> $dwalf"

set dwalf "Happy"
set dwalf [getNewName $dwalf]
puts "getNewName ==> $dwalf"
