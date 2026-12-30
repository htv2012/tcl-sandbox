#!/usr/bin/env tclsh

package require Itcl
package require Tclx
namespace import itcl::*

proc dbg {msg} {
    puts $msg
}


# ======================================================================

class Animal {
	constructor {} {
		dbg "New Animal([namespace current])"
	}
}

class Dog {
	inherit Animal
	method bark {numberOfTimes} {
		while {$numberOfTimes > 0} {
			puts "Woof"
			incr numberOfTimes -1
		}
	}
}

Animal a1 
Dog d
d bark 5