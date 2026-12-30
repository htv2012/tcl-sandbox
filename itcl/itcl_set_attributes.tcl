#!/usr/bin/env tclsh

#
# Problem: how to dynamically add attributes?
# Answer: it's a hack, but it works
#

package require Itcl

itcl::class Car {
    public variable make
    public variable vars

    method setvar {name value} {
        set vars($name) $value
    }

    method getvar {name} {
        return $vars($name)
    }
}

Car mycar

# Set public attribute
mycar configure -make Honda

# Retrieve public attribute
puts "My car is a [mycar cget -make]"

# Set dynamic attribute
mycar setvar color red
puts "My car's color is [mycar getvar color]"

