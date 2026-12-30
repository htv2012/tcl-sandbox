#!/usr/bin/env tclsh
# Example: Create a multipart MIME

package require fileutil
package require mime
package require rest
package require Tclx
package require debug
namespace import debug::*

#
# Create the body and attachments
#

set xml1 [mime::initialize                                                        \
    -canonical {application/xml}                                                  \
    -header {Content-Disposition {form-data; name="msg"; filename="message.xml"}} \
    -string [fileutil::cat message.xml]                                           \
    ]

set xml2 [mime::initialize                                                                 \
    -canonical {application/xml}                                                           \
    -header {Content-Disposition {form-data; name="recipient"; filename="recipients.xml"}} \
    -string [fileutil::cat recipients.xml]                                                 \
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

set body [mime::buildmessage $multipart]
#
# Body is the text prepresentation of the MIME message
#

#puts "$body"
#set f [open out.txt w]
#fconfigure $f -translation binary
#mime::copymessage $multipart $f
#close $f

#
# Clean up
#

mime::finalize $wav1
mime::finalize $xml1
mime::finalize $xml2
mime::finalize $multipart


#
#
#
regexp {Content-Type: multipart\/form-data;.+?boundary=\"(.+?)\"} $body all boundary

set uriSend "https://qa-ks-vm-60.cisco.com/vmrest/messages"
set method "POST"
set head [list Content-Type multipart/form-data\;\ boundary\=\"$boundary\"]
#puts "$method $uriSend\n$head"
#lassign [rest $uriSend $method $body $head weldonng ecsbulab] code bodyvar headvar
#puts "$code"
#puts $bodyvar

#
# Use TclCurl
#

puts "\nUse TclCurl"
set curlTransferReturn [curl::transfer                                                   \
    -post             1                                                                  \
    -postfields       $body                                                              \
    -url              $uriSend                                                           \
    -bodyvar          bodyvar                                                            \
    -headervar        headervar                                                          \
    -inforesponsecode code                                                               \
    -httpheader       [list "Content-Type: multipart/form-data; boundary=\"$boundary\""] \
    -sslverifypeer    0                                                                  \
    -userpwd          weldonng:ecsbulab                                                  \
    ]

dbgVar curlTransferReturn
dbgVar code
dbgVar bodyvar
dbgVar headervar
write_file body.html $bodyvar
