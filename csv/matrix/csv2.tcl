#!/usr/bin/env tclsh

package provide csv2 0.1

package require csv
package require struct::matrix
package require report

# Read a CSV file and print using a matrix
proc load_matrix {fileName} {
    set mx [struct::matrix]
    set infile [open $fileName r]
    csv::read2matrix $infile $mx , auto
    close $infile
    return $mx
}

# ======================================================================
# Predefined print styles
# ======================================================================
::report::defstyle simple {headerRows} {
    top       set "[string repeat "+ = " [columns]]+"
    bottom    set [top get]
    data      set "[string repeat "| "   [columns]]|"
    top       enable
    bottom    enable
}

::report::defstyle captioned {headerRows} {
    # Top and bottom lines
    top       set "[string repeat "+ = " [columns]]+"
    bottom    set [top get]

    # Data lines
    data      set "[string repeat "| "   [columns]]|"
    topdata   set [data get]

    # Top caption (AKA headers)
    topcapsep set "[string repeat "+ - " [columns]]+"
    tcaption  $headerRows

    topcapsep enable
    top       enable
    bottom    enable
}

proc print_matrix {mx {style "plain"} {headerRows 1}} {
    if {$style == "plain"} {
        puts [$mx format 2string]
    } else {
        ::report::report r [$mx columns] style $style $headerRows
        puts [r printmatrix $mx]
        r destroy
    }
}

proc print_csv {csvFileName {style "plain"} {headerRows 1}} {
    set mx [load_matrix $csvFileName]
    print_matrix $mx $style $headerRows
}
