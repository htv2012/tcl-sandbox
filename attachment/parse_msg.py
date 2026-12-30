#!/usr/bin/env python
# Program to  retrieve a message fromm the IMAP server, retrieve and decode
# the attachments and save them to the file system

import email
import mimetypes

def downloadInboxMessage(server, port, user, password, messageNumber):
    """
    Description:
        Logs into an IMAP server and retrieve a message from the inbox
    Parameters:
        server:        The name or IP of the IMAP server
        port:          Port to communicate with the IMAP server (143)
        user:          User name in the form DOMAIN/username
        password:      Passport to login
        messageNumber: the first message is the inbox is #1
    Return:
        A string representing the entire message
    Exception:
    """
    pass

def getDefaultFilename(contentType, counter):
    if (contentType == 'text/plain'):
        ext = '.txt'
    else:
        ext = mimetypes.guess_extension(contentType)

    if not ext:
        ext = '.wav'

    filename = 'part-%03d%s' % (counter, ext)
    return filename

def saveAttachments(message, outputDir='.'):
    """
    Description:
        Givine a message, extract, decode, and save the attachmentsA to
        the file system. By default, attachments are saved to the
        current directory, unless overrided with the outputDir parameter.
    Paramters:
        message:   Text string that contains the whole message
        outputDir: Where to save the attachment, default to the current dir.
    Exception:
    """

    #
    # Create the directory if necessary
    #
    
    counter = 1
    for part in msg.walk():
        # Multipart are just containers
        if part.get_content_maintype() == 'multipart':
            continue

        filename = part.get_filename()

        # If we cannot retrieve the file name, make something up
        if not filename:
            filename = getDefaultFilename(part.get_content_type(), counter);

        counter += 1

        outFile = open(filename, 'wb')
        outFile.write(part.get_payload(decode=True))
        outFile.close()

def main():
    messageFile = open('southpark')
    msg = email.message_from_file(messageFile)
    messageFile.close()

    saveAttachments(msg)



