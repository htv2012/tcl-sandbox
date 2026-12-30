#!/usr/bin/env tclsh

package require tie
package require log

# Turn on all levels
foreach level [log::levels] {
    log::lvSuppress $level 0
}

array set ar {a 1 b 2}
set t [tie::tie ar log]

log::log info "--- Set some elements"
array set ar {red 1 blue 2}
set ar(green) 3

log::log info "--- Unset an element"
unset ar(red)

# Tie a different array
log::log info "--- Tie a different array"
array set bestSellers {}
set t2 [tie::tie bestSellers log]

log::log info "--- Create some elements"
array set bestSellers {
    toyota {camry corolla}
    honda  {accord civic}
}

log::log info "--- bestSellers: get size"
set manufacturesCount [array size bestSellers]

log::log info "--- ar: nset the whole array"
array unset ar

log::log debug "end ---"