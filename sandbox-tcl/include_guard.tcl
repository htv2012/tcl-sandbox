#!/usr/bin/env tclsh

# Generates an include guard for a C header file
# Input: a .h file name, including the .h, e.g. myheader.h
# Ouptut: an include guard, such as:
# > #ifndef MYHEADER_H_8HXDKS
# >
# > #endif

package require base64

proc includeGuard {headerFile} {
    set token [string toupper "__${headerFile}__"]
    set token [string map {. _} $token]
    set result "#ifndef $token\n#define $token\n\n#endif /* $token */\n"
    return $result
}

foreach arg $::argv {
    puts [includeGuard $arg]
}


