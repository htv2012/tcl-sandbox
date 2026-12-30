#!/usr/bin/env tclsh
# Example: Create a multipart MIME

package require mime

#
# Create the body and attachments
#

set gif1 [mime::initialize                      \
    -canonical {image/gif; name="chicken1.gif"} \
    -file chicken1.gif                          \
    -encoding binary                            \
    ]

set gif2 [mime::initialize                      \
    -canonical {image/gif; name="chicken2.gif"} \
    -file chicken2.gif                          \
    -encoding base64                            \
    ]

set text1 [mime::initialize                          \
    -canonical {text/plain}                          \
    -string "This is plain text body of the message" \
    ]

#
# Combine all the parts into one single MIME message
#

set multipart [mime::initialize  \
    -canonical {multipart/mixed} \
    -parts [list $text1 $gif1 $gif2]]

#
# Body is the text prepresentation of the MIME message
#

set body [mime::buildmessage $multipart]
puts "$body"

#
# Clean up
#

mime::finalize $text1
mime::finalize $gif1
mime::finalize $gif2
mime::finalize $multipart
