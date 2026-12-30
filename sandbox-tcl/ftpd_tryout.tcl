#!/usr/bin/env tclsh

# Try out ftpd

package require ftpd

namespace eval ::ftpd {
    variable welcome "tcllib FTP server on [info hostname] ready."
}

proc myAuthUsrCmd {user pass} {
    puts "accepting everything: $user/$pass"
    return 1
}
proc myLogCmd {lvl msg} {
    if {$lvl eq "note"} {
        puts stderr $msg
    } else {
        puts stderr "\[$lvl\] $msg"
    }
}

proc showFileList {fileList} {
    foreach file $fileList {
        puts "  $file"
    }
}

proc log2 {level message} {
    if {[string match "File list is*" $message]} {
        puts "\[$level\] File list is"
        showFileList [lindex $message end]
    } else {
        puts "\[$level\] $message"
    }
}

#::ftpd::config -authUsrCmd myAuthUsrCmd -logCmd myLogCmd
::ftpd::config -authUsrCmd myAuthUsrCmd -logCmd log2
::ftpd::fsFile::docRoot [pwd]
::ftpd::server

if {! [info exists tk_version]} {
    vwait forever
}
return
