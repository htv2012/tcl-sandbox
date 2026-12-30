#!/usr/bin/env tclsh
# Example: Create a multipart MIME

package require fileutil
package require TclCurl
package require mime
package require provisioning
package require rest

#
# Create the body and attachments
#

set xml1 [mime::initialize                                                        \
    -canonical {application/xml}                                                  \
    -header {Content-Disposition {form-data; name="msg"; filename="message.xml"}} \
    -file message.xml \
    -encoding binary \
    ]

set xml2 [mime::initialize                                                                 \
    -canonical {application/xml}                                                           \
    -header {Content-Disposition {form-data; name="recipient"; filename="recipients.xml"}} \
    -file recipients.xml \
    -encoding binary \
    ]

set wav1 [mime::initialize                                                       \
    -canonical {audio/wav}                                                       \
    -header {Content-Deposition {form-data; name="voice"; filename="g711a.wav"}} \
    -file g711a.wav                                                              \
    -encoding binary
    ]

#
# Combine all the parts into one single MIME message
#

set multipart [mime::initialize      \
    -canonical {multipart/form-data} \
    -parts [list $xml1 $xml2 $wav1]]

#
# Some debugging
#

puts "Content Type:"
puts "[mime::getheader $multipart ]"

#
# Body is the text prepresentation of the MIME message
#

set f [open out.txt w]
fconfigure $f -translation binary
mime::copymessage $multipart $f
close $f

#
# Clean up
#

mime::finalize $wav1
mime::finalize $xml1
mime::finalize $xml2
mime::finalize $multipart

