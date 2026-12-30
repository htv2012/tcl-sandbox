#!/usr/bin/env tclsh

# Override class definitions
package require Itcl

itcl::class Foo {
    method greet {} {puts "Foo is greeting"}
}


Foo foo
foo greet
foo bar

itcl::delete class Foo

itcl::class Foo {
    method greet {} {puts "New Foo is greeting"}
}
foo greet
