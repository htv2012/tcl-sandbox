#!/bin/sh
# \
exec tclsh "$0" ${1+"$@"}

# ======================================================================
#
# Header: Example of using tdom to create an XML document
#
# Author:
#   Hai Vu
#
# ======================================================================

package require dom
package require xml
package require Tclx

lassign $argv dtmf first last display


# Create a new XML document
set doc [::dom::create]

# Create the root node
set root [::dom::document createElement $doc "UserTO"]

# Create nodes for other information under the root
set node [::dom::document createElement $root "DtmfAccessId"]
::dom::document createTextNode $node $dtmf

set node [::dom::document createElement $root "FirstName"]
::dom::document createTextNode $node $first

set node [::dom::document createElement $root "LastName"]
::dom::document createTextNode $node $last

set node [::dom::document createElement $root "DisplayName"]
::dom::document createTextNode $node $display

# Serialize
set xmlOut [::dom::serialize $doc -indent 1]
puts $xmlOut
