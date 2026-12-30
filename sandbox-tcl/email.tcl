# email_constructor.tcl
# by Hai Vu
# takes a string such as "dogwalker at gmail dot com" and
# returns "dogwalker@gmail.com"
package require tcltest 2
namespace import tcltest::*

proc getEmail {buffer} {
	# Handle pattern: <email> at <domain> dot <com, net, org, ...>
	if { [string match "?* at ?* dot ?*" [string tolower $buffer]] } {
        regsub -all -nocase dot $buffer . buffer
        regsub -nocase at $buffer @ buffer
		set email [join $buffer ""]
		return $email
	}

	# Handle pattern: Yahoo ID: dogwalker --> dogwalker@yahoo.com
    if {[string match {?* id: ?*} [string tolower $buffer]]} {
        set email [lindex $buffer 2]
        append email "@"
        append email [string tolower [lindex $buffer 0]]
        append email ".com"
        return $email
    }

    # if all else fail, return the original buffer
    return $buffer
}

test uppercaseEmail1 {example: INFO AT COMCAST DOT NET} -body {
    getEmail "info AT comcast DOT net"
} -result "info@comcast.net"

test uppercaseEmail2 {example: YAHOO ID: WATCHREPAIR} -body {
    getEmail "YAHOO ID: WATCHREPAIR"
} -result "WATCHREPAIR@yahoo.com"

test mixedcaseEmail1 {example: Info At Comcast Dot net} -body {
    getEmail "Info At comcast Dot net"
} -result "Info@comcast.net"

test mixedcaseEmail2 {example: Yahoo Id: KillerBread} -body {
    getEmail "Yahoo Id: KillerBread"
} -result "KillerBread@yahoo.com"

test lowercaseEmail {lowercase email} -body {
  getEmail "dogwalker at gmail dot com"
} -result "dogwalker@gmail.com"

test multipleSpaces {multiple spaces} -body {
  getEmail "  info   at petcare   dot   org "
} -result "info@petcare.org"

test emailID {example: yahoo ID: petgrooming} -body {
    getEmail "Yahoo ID: petgrooming"
} -result "petgrooming@yahoo.com"

test invalidFormat {example: foo at bar} -body {
	getEmail "foo at bar"
} -result "foo at bar"

test lotsOfDots {dots in the name} -body {
    getEmail "donal dot k dot fellows at manchester dot ac dot uk"
} -result "donal.k.fellows@manchester.ac.uk"


cleanupTests


