#!/usr/bin/env tclsh
# Helper function to create a MIME attachment

proc makeAttachment {fileName} {
    array set mimeType {
        .jpg image/jpg
        .wav voice/wav
    }

    # Determine the content type of the attachment
    set extension [file extension $fileName]
    set contentType "$mimeType($extension); name=\"$fileName\""

    # Create the MIME attachment
    set attachment [mime::initialize \
        -canonical $contentType      \
        -file $fileName              \
        -encoding base64             \
        ]
