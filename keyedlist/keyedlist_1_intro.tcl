#!/usr/bin/env tclsh

# keylist_tryout1.tcl - Introduction to Keyed List
# - Create a keyed list
# - Add, modify, delete a key
# - Get list of keys from a keyed list
# - Pretty print a keyed list

package require Tclx

# Create the initial keyed list with 3 keys: alias, shell, and fullname
keylset user alias haiv shell bash fullname "Hai Vu"
puts "Raw keylist: $user"
puts "Keys: [keylkeys user]"

# Add another key: homedir
puts "\nAdd key: homedir and modify key: shell"
keylset user homedir "/home/haiv"
keylset user shell tcsh
puts "Raw keylist: $user"

# Delete a key
puts "\nDelete key: fullname"
keyldel user fullname
puts "Raw keylist: $user"

# Prints out the key/value pairs
puts "\nPretty print"
foreach key [keylkeys user] {
    puts "  $key = [keylget user $key]"
}


