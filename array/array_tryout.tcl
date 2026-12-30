#!/bin/sh
# \
exec tclsh "$0" "$@"

# Some array tryout

set ar(name) John
set ar(spouse) Yoko
set ar(partner1) Paul
set ar(partner2) George
set ar(partner3) Ringo

# Try parray
puts "\nTry parray, all elements:"
parray ar
puts "\nTry parray, some elements:"
parray ar partner?

# Iterate through the array, the startsearch/nextelement way
puts "\nIterate through the array:"
set id [array startsearch ar]
while {[set k [array nextelement ar $id]] != ""} {
    puts "$k - $ar($k)"
}
array donesearch ar $id

# Iterate using the array names way
puts "\nIterate using the array names way"
foreach k [array names ar] {
    puts "$k - $ar($k)"
}

