#!/usr/bin/env tclsh

# Transfer everything from one namespace to another, AKA rename
#

namespace eval A {
    namespace export *
    proc hello {} {
        puts "Hello"
        puts "  namespace current: [namespace current]"
    }
    variable foo bar
}

puts "foo=$::A::foo"
::A::hello

# "Rename" A to B
namespace eval B {
    namespace import ::A::*
}
namespace delete A
#puts "foo=$::B::foo"
::B::hello
