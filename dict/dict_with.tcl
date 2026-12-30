#!/usr/bin/env tclsh
# Example with dict with

set d [dict create]
dict set d id 501
dict set d alias haiv
dict set d shell bash

# dict with example
dict with d {
    # We can change the member within dict
    set shell ksh
}
dict with d {
    puts "ID:    $id"
    puts "Alias: $alias"
    # We can change the member within dict
    set shell ksh
    puts "Shell: $shell"
}
