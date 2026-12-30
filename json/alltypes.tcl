#!/usr/bin/env tclsh
# Try out json

package require Tclx
package require json

# Read the JSON data from a file
set jsonData [read_file alltypes.json]
puts "\nJSON:"
puts "$jsonData"

# Convert data from JSON to dict
set data [json::json2dict $jsonData]

puts $data

# Display the data
puts "DATA:"
dict for {k v} $data {
    puts [format "%-16s: %s" $k $v]
}

# Display the array
puts "\nSTRING ARRAY:"
foreach name [dict get $data stringArray] {
    puts "- $name"
}

