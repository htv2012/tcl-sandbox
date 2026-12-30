#!/usr/bin/env tclsh

proc getPreferredInstallDir {} {
    global tcl_platform
    global auto_path
    set os $tcl_platform(os)
    set platform $tcl_platform(platform)
    
    if {$os == "Darwin"} { return "~/Library/Tcl" }
    if {$platform == "windows"} { return "C:\\Tcl\\lib" }
    if {$platform == "unix"} {
        set preferredDirs {
            /usr/lib/tcl
            /usr/share/tcl
            /usr/lib/tcltk
            /usr/lib/local/lib/tcltk
            /usr/lib
        }
        foreach dir $preferredDirs {
            if {[lsearch $auto_path $dir] != -1} { return $dir }
        }
        return ~/lib
    }
}

puts "'[getPreferredInstallDir]'"