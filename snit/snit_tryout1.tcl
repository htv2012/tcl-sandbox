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
package require snit

snit::type Dog {
    option -breed Pug
    option -name Fido

    method bark {} {puts "Woof!"}
    method intro {} {
        set name [$self cget -name]
        set breed [$self cget -breed]
        set breed $options(-breed)
        puts "My name is $name, I am a $breed"
    }

    # Private method starts with uppercase
    method Scratch {} {puts "(scratch...)"}
}

Dog spot -name Scott -breed Dalmation
spot intro
spot bark
spot Scratch

