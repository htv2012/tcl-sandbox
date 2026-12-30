#!/usr/bin/env tclsh
# Find package

# Do not remove: need this line to work
package require Tclx
package require struct::set
package require cmdline
package require textutil

# ======================================================================
#
# proc: findPackage
# Search for a package and returns the absolute paths of the files that
# make up the package
#
# Parameters:
# packageName - The name of the package
# packageVersion - Optional. The version (e.g. 1.0) of the package
#
# Returns:
# A list of the absolute paths of the files that make up the package
#
# Example:
#
# ======================================================================

proc findPackage {packageName {packageVersion ""} findOptions} {
    # Attempt to retrieve the package version. If failed, it either
    # means the package is not found, or the current installed version
    # does not satisfy the version we are looking for, in which cases,
    # we simply return an empty list
    if {[catch {
        if {$packageVersion == ""} {
            set version [package require $packageName]
        } else {
            set version [package require $packageName $packageVersion]
        }
    }]} {
        return {}
    }

    # Attempt to retrieve the source code which satisfy the package
    # ifneeded command.
    if {[catch {set sources [package ifneeded $packageName $version]}]} {
        return {}
    }
    
    upvar 1 $findOptions options
    struct::set include ::processedPackages $packageName
    set fileList {}
    set sourcePattern {^\s*source\s+(.*)$}
    set packageRequirePattern {^\s*package\s+require\s+(\S+)\s*([0-9\.]*)$}
    set loadPattern {^\s*load\s*(.*)$}

    # In the source code we are looking a few things:
    # -- If the line starts with 'source', we assume what followed is
    #    the file name
    # -- If the line starts with 'package require' we drill into that
    #    package recursively
    # -- We ignore the rest
    foreach line [textutil::splitx $sources {[\n;]}] {
        if {[regexp $sourcePattern $line all fileName]} {
            # If the line contains "file join" then we should join the
            # parts to make the full path name
            if {[string match "*file join*" $fileName]} {
                eval set fileName $fileName
            }
            struct::set include fileList "$packageName $version: $fileName"
        } elseif {[regexp          \
            $packageRequirePattern \
            $line                  \
            all                    \
            subPackageName         \
            subPackageVersion] &&
            ![struct::set contains $::processedPackages $subPackageName]} {
            if {$options(recursive)} {
                struct::set add fileList [findPackage \
                    $subPackageName                   \
                    $subPackageVersion                \
                    options]
            } else {
                struct::set include fileList "package require $subPackageName"
            }
        } elseif {[regexp $loadPattern $line all fileName]} {
            struct::set include fileList "$packageName $version: $fileName"
        }
    }
    if {$options(sort)} {
        set fileList [lsort -dictionary $fileList]
    }
    return $fileList
}


#
# Main
#

set parameterList {
    {recursive.arg 0 "Search packages recursively"}
    {sort.arg      1 "Sorted by package names"}
}

array set options [cmdline::getoptions argv $parameterList]

if {[llength $argv] != 1} {
    puts [cmdline::usage \
        $parameterList \
        "\[ options \] packageName\nWhere options are:"]
    exit 1
}

set packageName [lindex $argv 0]
set fileList [findPackage $packageName "" options]
puts [join $fileList \n]
