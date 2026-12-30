#!/usr/bin/env tclsh

# For use with the server on src/python/webservice

package require http
package require debug

#
# Configuration
#

set host dakao.local
set port 9000
set rootURL "http://${host}:${port}"

#
# GET / ==> Get directory listing
#

set url $rootURL
set token [::http::geturl $url]
::http::wait $token
if {[::http::status $token] eq "ok" && [::http::ncode $token] == 200} {
    puts "OK"
    puts "[::http::data $token]"
}
::http::cleanup $token


#
# GET /filename ==> download file
#

set fileName server.py
set url "${rootURL}/${fileName}"
puts "GET $url"
set token [::http::geturl $url]
::http::wait $token

if {[::http::status $token] eq "ok" && [::http::ncode $token] == 200} {
    puts "File:"
    puts "[::http::data $token]"
}
::http::cleanup $token

