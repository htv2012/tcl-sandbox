#!/usr/bin/env tclsh

package require sqlite3

file delete -force mydb.sqlite3

sqlite3 db mydb.sqlite3

db eval {
    CREATE TABLE configurations(
        id text,
        ucServer text,
        adminUser text,
        adminPassword text,
        ucapServer text,
        ucapPort int
    )
}

set data {
    id101 myserver1 admin iforgot haivudev1 6001
    weldonng-uc1 qa-ks-60.cisco.com CCMAdministrator cisco123 10.93.246.225 6001
    rtyler-unity1 qa-ks-8 admin cisco 10.93.250.37 6001
}

foreach {id ucServer adminUser adminPassword ucapServer ucapPort} $data {
    db eval {
        INSERT INTO configurations
            (id, ucServer, adminUser, adminPassword, ucapServer, ucapPort)
        VALUES
            ($id, $ucServer, $adminUser, $adminPassword, $ucapServer, $ucapPort)
    }
}

db close

