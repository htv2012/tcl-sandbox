#!/usr/bin/env tclsh

    package require tdom

    set xmlString "<Names>
        <abc>john</abc>
        <abc>Ram</abc>
        <abc>
            <xyz>foo</xyz>
            <xyz>bar</xyz>
        </abc>
    </Names>"

    puts "Old:"
    puts "$xmlString"

    # Parse the string into an XML document
    set doc [dom parse $xmlString]
    set root [$doc documentElement]

    foreach node [$root getElementsByTagName abc] {
        # Get the XML output of this node, then do a search and replace
        set mapping {"<abc>" "<name>" "</abc>" "</name>"}
        set xmlSubString [$node asXML]
        set xmlSubString [string map $mapping $xmlSubString]
        
        # Replace the old node with this new XML text. This operation
        # potentially changes the order of the nodes.
        $node delete
        $root appendXML $xmlSubString
    }

    # Convert back to string
    set newXmlString [$doc asXML]
    puts "\nNew:"
    puts "$newXmlString"
