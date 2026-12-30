#!/bin/bash
# \
exec tclsh "$0" "$@"

# ======================================================================
# This this the main script, it will spawn the phone.tcl script, then
# communicate with it via socket
# ======================================================================

# Turn on/off debugging
set verbose 1
proc dbg {msg} { if {$::verbose != 0} {puts $msg} }

set port 5998
set server 127.0.0.1
if {$argc > 1} {eval "variable $argv"}

# Transmit the request to the phone script and return the response
proc transmit {channel request} {
   puts $channel $request
   flush $channel
   gets $channel response
   return $response
}

# Spawn the phone script as a separate process
# This scripts will communicate via socket
dbg "main: spawning the phone script"
exec tclsh phone.tcl port $port &

# Connect to the phone script
dbg "main: connecting to the phone script via socket"
set ipc 0
for {set retry 0} {$retry < 10} {incr retry} {
    after 2000
    if ![catch {set ipc [socket $server $port]} errmsg] {
        dbg "main: connected"
        break;
    }
}

if {$ipc == 0} {
    puts "Failed to connect, bye."
    return
}

# Connected, tell the phone to initialize
dbg "\nmain: send getExtension request"
set myExt [transmit $ipc getExtension]
dbg "main: myExt = $myExt"

# Got extension, request answer
dbg "\nmain: send answer request"
set status [transmit $ipc answer]
dbg "main: status = $status"

# Request a recording
dbg "\nmain: send record request"
set status [transmit $ipc record]
dbg "main: status = $status"

# Try a couple of requests
dbg "\nmain: send {set x 5} request"
set status [transmit $ipc {set x 5}]
dbg "main: status = $status"

dbg "\nmain: send {incr x} request"
set status [transmit $ipc {incr x}]
dbg "main: status = $status"

dbg "\nmain: send {answer} request"
set status [transmit $ipc {answer}]
dbg "main: status = $status"

set cmd {puts "phone: x = $x"}
dbg "\nmain: send $cmd request"
set status [transmit $ipc $cmd]
dbg "main: status = $status"

# end communication with the phone
dbg "\nmain: send quit request"
set status [transmit $ipc close]
dbg "main: status = $status"
