#!/usr/bin/env tclsh

# ======================================================================
#
# Header: fibonacci_using_stack.tcl
#
# About:
#   A class exercise: calculate the fibonacci sequence using stack to
#   store a marker (I chose 0) before and the result after calculation.
#   http://stackoverflow.com/questions/5018000/c-stack-fibinacci-hw-problem-clarification/5018742#5018742
#
# Author:
#   Hai Vu
#
# Version:
#   1.0
#
# ======================================================================

package require struct::stack
struct::stack result

proc printStack {stack} {
    struct::stack reverseStack
    while {[$stack size] > 0} {
        reverseStack push [$stack pop]
    }

    set list {}
    while {[reverseStack size] > 0} {
        set tos [reverseStack pop]
        lappend list $tos
        $stack push $tos
    }
    reverseStack destroy

    set list [string map {0 ?} $list]
    puts [join $list "-"]
}

proc fib {n} {
    result push 0; # Marker
    if {$n == 1 || $n == 2} {
        result pop
        result push 1
    } else {
        fib [incr n -1]
        set fib_n_minus_1 [result pop]
        fib [incr n -1]
        set fib_n_minus_2 [result pop]
        result pop
        result push [expr $fib_n_minus_1 + $fib_n_minus_2]
    }
    printStack result
}

fib 5



