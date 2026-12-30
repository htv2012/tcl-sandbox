#!/usr/bin/env tclsh

package require Tclx
package require htmlparse

proc doAnchor {tag slash attributes text} {
    if {$tag == "a" && $slash == ""} {
        puts $text
        if [regexp {href="(.*)"} $attributes all url] {
            puts "  $url"
        }
    }
}

set html [read_file google.html]
htmlparse::parse -cmd doAnchor $html


