#!/usr/bin/env tclsh

package require huddle

# Here are my data
set myDict [dict create id 501 alias haiv shell bash]
array set myArray {id 502 alias tracyv shell csh}
set myList {lynnv 502 bash}

# Create serialized data
set huddleList [huddle ]
