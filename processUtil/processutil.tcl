#!/usr/bin/env tclsh
# ======================================================================
#
# File: processutil.tcl
#
# Description:
# This package contains a collection of process-related utilities
#
# Author:
# Hai Vu (haiv@cisco.com)
#
# ======================================================================

# Prevent the file from being sourced more than once
if {[info exists ::ProcessUtil_Sourced]} { return }
set ::ProcessUtil_Sourced 1

package provide ProcessUtil 1.0

# Namespace: ProcessUtil
namespace eval ProcessUtil {
    namespace export *
}

proc ProcessUtil::isFinished {pid} {
    catch {exec ps $pid}
}


