#!/usr/bin/env tclsh

package require tdom
package require Tclx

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
	$doc createTextNode $textValue textNode
	$node appendChild $textNode
	return $node
}

dom createDocument "dummy" doc
set root [$doc documentElement]

$doc createElement "user" r
$doc appendChild $r
$root delete

# Add the alias and shell nodes
$r appendChild [createNode $doc "alias in_directory=1 sudoer=1 haiv"]
$r appendChild [createNode $doc "shell posix=1 /bin/bash"]

puts [$doc asXML -indent 4]