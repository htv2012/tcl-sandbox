#!/bin/sh 
# \
exec tclsh "$0" ${1+"$@"}

set f [open "|ls" r]
set len [gets $f line]
while {$len > 0} {
    puts "$line"
    set len [gets $f line]
}


