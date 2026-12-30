#!/usr/bin/env tclsh

package require tcltest
namespace import ::tcltest::*
#configure -skip test_compare_version_*
runAllTests
