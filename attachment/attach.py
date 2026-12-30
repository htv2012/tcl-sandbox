#!/usr/bin/env python

import email
import mimetypes


messageFile = open('southpark')
msg = email.message_from_file(messageFile)
messageFile.close()

counter = 1
for part in msg.walk():

    print "Part:", counter

    # Multipart are just containers
    if part.get_content_maintype() == 'multipart':
        continue

    filename = part.get_filename()
    print "  filename:", filename

    # If we cannot retrieve the file name, make something up
    if not filename:
        print "  Content type:", part.get_content_type()
        ext = mimetypes.guess_extension(part.get_content_type())
        print "  extension guessed:", ext

        if not ext:
            ext = '.wav'

    filename = 'part-%03d%s' % (counter, ext)
    counter += 1

    outFile = open(filename, 'wb')
    outFile.write(part.get_payload(decode=True))
    outFile.close()

