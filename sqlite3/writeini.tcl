#!/usr/bin/env tclsh

package require inifile
package require sqlite3

set ini [ini::open config.ini w]
sqlite3 db mydb.sqlite3

set rows [db eval {SELECT * FROM configurations}]
foreach {id ucServer adminUser adminPassword ucapServer ucapPort} $rows {
    ini::set $ini $id "ucServer"      $ucServer
    ini::set $ini $id "adminUser"     $adminUser
    ini::set $ini $id "adminPassword" $adminPassword
    ini::set $ini $id "ucapServer"    $ucapServer
    ini::set $ini $id "ucapPort"      $ucapPort
}

ini::set $ini "default" "config" $id

db close
ini::commit $ini
ini::close $ini

