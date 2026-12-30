#!/usr/bin/env tclsh

# Given an XML file, look for nodes:
#   <pollerAttribute ... password="xxx">
# and change the passwords

package require tdom

# Read and parse
set inputFile [open data.xml]
set doc [dom parse -channel $inputFile]
close $inputFile
set root [$doc documentElement]

# Change password
foreach node [$root getElementsByTagName "pollerAttribute"] {
    $node setAttribute password "iForgot"
}

# Write to a new file
set outputFile [open out.xml w]
$doc asXML -channel $outputFile -doctypeDeclaration 1
close $outputFile
