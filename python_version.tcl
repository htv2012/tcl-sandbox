#!/usr/bin/env tclsh
# Displays the python version

set pythonScript {import sys; print('%d.%d.%d' % sys.version_info[:3])}
foreach executable {python python2 python3} {
    if {![catch {exec $executable -c $pythonScript} pythonVersion]} {

        puts "$executable: $pythonVersion"
    }
}
