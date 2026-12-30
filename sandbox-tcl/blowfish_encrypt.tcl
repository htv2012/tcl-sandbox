#!/usr/bin/env tclsh

package require blowfish

puts -nonewline "Input file: "
flush stdout
gets stdin fileName

puts -nonewline "Password: "
flush stdout
gets stdin password

set outFileName ${fileName}.blowfish
set oChannel [open $outFileName wb]
set iChannel [open $fileName rb]

blowfish::blowfish -key $password -pad Z -in $iChannel -out $oChannel

close $iChannel
close $oChannel
puts "Encrypted to $outFileName"
