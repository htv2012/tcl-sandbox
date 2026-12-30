#!/usr/bin/env tclsh

package require Tclx
package require htmlparse
package require struct::tree

proc doAnchor {tag slash attributes text} {
    set procName "handle_$tag"
    if {[info proc $procName] != ""} {
        $procName $slash $attributes $text
    }

    if {[string match "*mkv" $text]} {
        puts "$text $::savedUrl"
    }
}

proc handle_a {slash attributes text} {
    if {$slash == ""} {
        if [regexp {href="(.*)"} $attributes all url] {
            set ::savedUrl $url
        }
    }
}

set savedUrl ""
set html [read_file google.html]
#htmlparse::parse $html
# htmlparse::parse -cmd doAnchor $html
struct::tree t
htmlparse::2tree $html t

