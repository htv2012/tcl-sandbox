#!/usr/bin/env tclsh
# Example of parsing arguments
# Source: /auto/vtg-tools/ats/ats4.3.0/ats_lib/parse_dashed_args/lib
package require parse_dashed_args

# Mandatory Arguments:
# -server server_IP
# -port port_number
# -user user_name
# -password password
# -authType authentication_type
#
# Optional Arguments:
# -quiet
# -tag tag_name
proc doLogin {args} {
    set mandatoryArgs {
        -server   IP
                  LIST_SIZE 1
        -port     RANGE 1000-9999
                  DEFAULT 6001
        -user     ALPHANUM
                  LIST_SIZE 1
        -password ANY
        -authType CHOICES  byPassword byPIN
        }
    set optionalArgs {
        -quiet    FLAG
                  DEFAULT 1
        -tag      ANY
        }

    if {[catch {parse_dashed_args -args $args -mandatory_args $mandatoryArgs -optional_args $optionalArgs -return_array ag} errmsg]} {
        puts "Error parsing command line"
        error $errmsg
    }

    # Show some arguments
    parray ag

    # Is the -quiet flag used?
    if {[info exists ag(quiet)]} {
        puts "quiet = $ag(quiet)"
    } else {
        puts "quiet = no specified"
    }
}

doLogin                      \
    -server   4.5.6.7        \
    -authType byPassword     \
    -user     haiv_112       \
    -password forgotten      \
    -tag      "test run 1.1" \
    -port     1001 
