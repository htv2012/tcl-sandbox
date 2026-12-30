#!/usr/bin/env tclsh
# ======================================================================
#
# File: struct_pool_tryout2.tcl
#
# About:
#   Use the struct::pool data structure to implements a pool if VM
#   Addresses
#
# Author:
#   Hai Vu (haiv@cisco.com)
#
# Version:
#   1.0
#
# ======================================================================

package require struct::pool

proc showAvailableVMs {vmPool} {
    puts "Virtual Machines Available:"
    foreach vm [$vmPool info freeitems] {
        puts "- $vm"
    }
}

puts "Virtual Machines (VM) Demo"
puts "--------------------------"
puts ""

# Allocate a pool of VMs
struct::pool vmPool 20
vmPool add 10.1.1.2 10.1.1.3 10.1.1.4 10.1.1.5 
showAvailableVMs vmPool

# 4 users to check out
puts "\nUsers check out the VMs"
vmPool request user1
vmPool request user2
vmPool request user3
vmPool request user4
puts "  user1 gets $user1"
puts "  user2 gets $user2"
puts "  user3 gets $user3"
puts "  user4 gets $user4"

# Attempt to check out on empty
puts "\nuser5 attempt to check out an VM"
if {[vmPool request user5]} {
    puts "  user5 gets $user5"
} else {
    puts "  no more VM available"
}

# user2 returns his VM
puts "\nuser2 returns his VM"
vmPool release $user2
puts "  VMs Available: [vmPool info freeitems]"

# All users return their VMS
puts "\nAll users return their VMs"
vmPool release $user1
vmPool release $user3
vmPool release $user4
puts "  VMs Available: [vmPool info freeitems]"

# Finished, destroy the object to release memory
vmPool destroy -force

