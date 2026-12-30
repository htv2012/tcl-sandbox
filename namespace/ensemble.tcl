#!/usr/bin/env tclsh

# Example: ensemble
namespace eval A {
    proc greet {} { puts "A::greeting" }
    namespace ensemble create -subcommands {greet}
}
A greet

# Example: using map
namespace eval B {
    proc hello {} { puts "B::greeting" }
    namespace ensemble create -map {greet hello}
}
B greet

# Example: implicitly create namespace
proc global_greet {} { puts "G::greeting" }
namespace ensemble create -command G -map {greet global_greet}
G greet

