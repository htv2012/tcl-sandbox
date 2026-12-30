#!/usr/bin/env tclsh
package require struct::graph
# package require struct::list

proc visit {enter_exit graph_obj node} {
    puts "visit $node"
}

# nodes: main, a, b, iostream, strings
# main depends on the other nodes
# a depends on strings
# b depends on iostream

::struct::graph g
g node insert main a b iostream strings

# g arc insert a main
# g arc insert b main
# g arc insert iostream main
# g arc insert strings main

# g arc insert strings a
# g arc insert iostream b

g arc insert main a
g arc insert main b
g arc insert main iostream
g arc insert main strings

g arc insert a strings
g arc insert b iostream

g walk main -command visit
