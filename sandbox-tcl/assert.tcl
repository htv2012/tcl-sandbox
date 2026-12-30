
proc assert condition {
    set s "{$condition}"
    if {![uplevel 1 expr $s]} {
        return -code error "assertion failed: $condition"
    }
}

#
# Test out assert
#

set x 5
assert {$x == 5}
assert {$x == 3}
