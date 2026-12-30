#!/usr/bin/env tclsh
package provide NetTools 0.1
package require Tclx

namespace eval ::NetTools {
	
	# Ping host and return:
	# 0 = Ping OK
	# Other = failed
	proc ping {host} {
		# TODO: Use different command for Windows OS
		set childPid [exec ping -c 1 $host >& /dev/null &]
		lassign [wait $childPid] pid howItEnded exitCode
		return $exitCode
	}
}


if 0 {
	
	# ========================================
	# Main
	# ========================================

	set hostList {
		google.com
		10.0.0.99
		foo.bar
	}

	foreach host $hostList {
		set code [::NetTools::ping $host]
		puts [format "%4d %s" $code $host]
	}
}
