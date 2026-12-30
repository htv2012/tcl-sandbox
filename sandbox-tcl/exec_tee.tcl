#!/usr/bin/env tclsh

set text {Lorem ipsum dolor sit amet, consectetur adipiscing elit.
Phasellus sollicitudin augue quis arcu commodo fermentum. Nam egestas 
laoreet neque et accumsan.}

set command "fmt -40"
set out [exec {*}$command << $text]
puts "$out"