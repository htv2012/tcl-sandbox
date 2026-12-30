#!/usr/bin/env tclsh

package require inifile
package require sqlite3

set ini [ini::open config2.ini w]
sqlite3 db mydb.sqlite3

db eval {SELECT * FROM configurations} row {
    foreach key $row(*) {
        if {$key == "id"} { continue }
        ini::set $ini $row(id) $key $row($key)
    }
}

ini::set $ini "default" "config" $row(id)

db close
ini::commit $ini
ini::close $ini


