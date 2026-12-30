#!/usr/bin/env tclsh
package require -exact mypackage 1.1
mySquare 2
package forget mypackage

package require -exact mypackage 1.2
mySquare 3
