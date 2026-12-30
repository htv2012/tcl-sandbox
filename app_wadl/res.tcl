#!/bin/sh
# \
exec tclsh "$0" ${1+"$@"}

# Select the resources node

package require Tclx
package require rest
package require xmlutil

set uri https://clients-cucm2.cisco.com/vmrest/application.wadl
lassign [rest $uri] code xml headers
puts "code: $code"

set doc [dom parse $xml]
set xml2 [$doc asXML]
set doc2 [dom parse $xml2]
set root [$doc documentElement]
set root2 [$doc2 documentElement]


commandloop

