#!/usr/bin/env tclsh

package require blowfish

puts -nonewline "Encrypted file: "
flush stdout
gets stdin fileName

puts -nonewline "Password: "
flush stdout
gets stdin password

set outFileName [file root $fileName]
set oChannel [open $outFileName wb]
set iChannel [open $fileName rb]

blowfish::blowfish -key $password -dir decrypt -in $iChannel -out $oChannel

close $iChannel
close $oChannel
puts "Decrypted to $outFileName"
