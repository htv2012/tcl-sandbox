#!/usr/bin/env tclsh

# Converts indented text to XML

package require Tclx
package require tdom
#source [file join [file dirname [info script]] debug.tcl]

proc determine_level {line} {
	
}

proc createNode {doc line} {
	set tag [lvarpop line]
	$doc createElement $tag node
	
	set textValue ""
	foreach token $line {
		if {[regexp {(.*)=(.*)} $token all attribute_key attribute_value]} {
			$node setAttribute $attribute_key $attribute_value
		} else {
			append textValue " " $token
		}
	}
	$doc createTextNode [string trim $textValue] textNode
	$node appendChild $textNode
	return $node
}

proc text2xml {buffer} {
	dom createDocument "dummy" doc	
	set buffer [split $buffer "\n"]
	set indent_level 0
	
	foreach line $buffer {
		if {[llength $line] == 0} { break } ;# Skip empty lines
		set node [createNode $doc $line]
		if {$indent_level == 0} {
			# Replace the fake root with this node
			$doc appendChild $node
			[$doc documentElement] delete
			set parent $node
			incr indent_level
		} else {
			$parent appendChild $node
		}
	}
	set xml [$doc asXML -indent 4]
	return $xml	
}

# ======================================================================
# main
# ======================================================================

set f [open ../data/simple.txt r]
set buffer [read $f]
puts "--- TXT ---"
puts $buffer
puts "--- XML ---"
set xml [text2xml $buffer]
puts $xml
