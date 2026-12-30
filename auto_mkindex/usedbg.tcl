#!/usr/bin/env tclsh
# This file will automatically source the lib/debug.tcl file to find the
# following procs: dbg, dbgVar, and bp

lappend auto_path lib
dbg "Hello"
