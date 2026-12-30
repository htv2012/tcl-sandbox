#!/usr/bin/env tclsh
#

proc newproc {proc_name proc_args proc_body} {
    origproc  $proc_name $proc_args $proc_body
    puts "$proc_name defined"
}

rename proc origproc
rename newproc proc

proc foo {id} { puts "id=$id" }
