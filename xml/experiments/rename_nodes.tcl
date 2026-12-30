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
        # Each node is <abc>...</abc>, the first child of this node is the
        # text node
        set nodeText [[$node firstChild] nodeValue]

        # Create a new node
        $doc createElement "name" newNode
        $newNode appendChild [$doc createTextNode $nodeText]

        # Replace the node with newNode
        $root replaceChild $newNode $node
    }

    # Convert back to string
    set newXmlString [$doc asXML]
    puts "\nNew:"
    puts "$newXmlString"
