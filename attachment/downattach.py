#!/usr/bin/env python
# Program to  retrieve a message fromm the IMAP server, retrieve and decode
# the attachments and save them to the file system

import sys, os
import getopt
import imaplib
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
        We are not handling any exception throw, just propagage it to
        the caller
    """
    print ">>> connect"
    imap = imaplib.IMAP4(server, port)
    print ">>> login, user =", user, ", password =", password
    imap.login(user, password)
    print ">>> select inbox"
    imap.select()
    print ">>> fetch"
    status, data = imap.fetch(messageNumber, '(RFC822)')
    print ">>> parse"
    messageText = data[0][1]
    print ">>> done"
    return messageText
    

def getDefaultFilename(contentType, counter):
    if (contentType == 'text/plain'):
        ext = '.txt'
    else:
        ext = mimetypes.guess_extension(contentType)

    if not ext:
        ext = '.wav'

    filename = 'part-%03d%s' % (counter, ext)
    return filename

def saveAttachments(messageText, outputDir='.'):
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

    # Create the directory if necessary
    try:
        os.mkdir(outputDir)
    except:
        pass
    
    msg = email.message_from_string(messageText)
    counter = 1
    for part in msg.walk():
        # Multipart are just containers
        if part.get_content_maintype() == 'multipart':
            continue

        # Grab the filename
        filename = part.get_filename()

        # If we cannot retrieve the file name, make something up
        if not filename:
            filename = getDefaultFilename(part.get_content_type(), counter);

        # Add directory to the filename
        filename = os.path.join(outputDir, filename)
        print ">>>filename:%s<<<" % (filename)

        # Save the attachment
        outFile = open(filename, 'wb')
        outFile.write(part.get_payload(decode=True))
        outFile.close()

        # Advance to the next part
        counter += 1

def usage():
    """
    Displays the usage
    """
    scriptName = os.path.split(sys.argv[0])[1]
    print '\n%s -- download IMAP message, then decode the attachments' \
        % scriptName
    print '\nUsage:'
    print '  %s [options]'
    print '\nOptions:'
    print '  -s, --server        <server name or IP>'
    print '  -t, --port          <port number>'
    print '  -u, --user          <user name>'
    print '  -p, -password       <login password>'
    print '  -m, -message-number <1, 2, .. last>'
    print '  -o, -output-dir     <where to save attachments to'
    print

def main():
    # Show usage if the user invoke the script without any argument
    if len(sys.argv) == 1:
        usage();
        sys.exit(1)

    # Options our script can take
    shortOptions = 's:t:u:p:m:o:'
    longOptions = [        \
        'server=',         \
        'port=',           \
        'user=',           \
        'password=',       \
        'message-number=', \
        'output-dir=']

    # Attempt to parse the command line, if failed, show the error, the
    # usage, then exit
    try:
        optionList, args = getopt.getopt( \
            sys.argv[1:],                 \
            shortOptions,                 \
            longOptions)
    except getopt.GetoptError, err:
        # Show the error, then the usage, and exit
        print str(err)
        sys.exit(2)

    # Setup the parameters
    server = ''
    port = 143
    user = ''
    password = ''
    messageNumber = 1
    outputDir = '.'

    for option, argument in optionList:
        if   option == '-s' or option == '--server':
            server = argument
        elif option == '-t' or option == '--port':
            port = int(argument)
        elif option == '-u' or option == '--user':
            user = argument
        elif option == '-p' or option == '--password':
            password = argument
        elif option == '-m' or option == '--message-number':
            messageNumber = int(argument)
        elif option == '-o' or option == 'output-dir':
            outputDir = argument

    if server == '':
        print 'server is required'
        usage()
        sys.exit(3)
    if user == '':
        print 'user is required'
        usage()
        sys.exit(3)
    if password == '':
        print 'password is required'
        usage()
        sys.exit(3)

    # debug
    print 'server:', server
    print 'port:', port
    print 'user:', user
    print 'password:', password
    print 'message number:', messageNumber
    print 'outputDir:', outputDir


    try:
        print "downloading message"
        msg = downloadInboxMessage( \
            server,                 \
            port,                   \
            user,                   \
            password,               \
            messageNumber)
        print "saving attachments"
        saveAttachments(msg, outputDir)
    except:
        print "download failed"
        sys.exit(4)

if __name__ == '__main__':
    main()
