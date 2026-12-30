#!/usr/bin/env tclsh
# Try out json

package require Tclx
package require json

# Read the JSON data from a file
set jsonData [read_file simple.json]
puts "JSON:"
puts "$jsonData"

# Convert data from JSON to dict
set data [json::json2dict $jsonData]
set name [dict get $data Name]

# Display the data
puts "First Name: [dict get $name First]"
puts "Last Name:  [dict get $name Last]"
puts "Keys:       [dict get $data Keys]"
