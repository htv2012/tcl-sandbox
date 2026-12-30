#!/usr/bin/env tclsh

package require Itcl
package require Tclx
namespace import itcl::*

proc dbg {msg} {
    puts $msg
}

class Router {
    variable name
    variable mac
    
    constructor {newName newMac} {
        set name $newName
        set mac $newMac
        dbg "Router($name,$mac) created"
    }
    
    method show {} {
        puts "  Router: $name ($mac)"
    }
}

class Topo {
    variable routerList
    variable name
    
    constructor {newName} {
        set name $newName
        set routerList {}
        dbg "Topo($newName) created"
    }
    
    method show {} {
        puts "Topo: $name"
        foreach router $routerList {
            $router show
        }
    }
    
    method addRouter {routerName} {
        lappend routerList $routerName
        dbg "Router $routerName added to topo $name"
    }
}

Topo topo Seattle1
topo addRouter r1

# Add a new router
Router r1 sea1_06_02 001100110011

# Add a new router, but don't care about naming, hence #auto
set r2 [Router #auto sea1_06_02 001122334455]
topo addRouter $r2
topo show
