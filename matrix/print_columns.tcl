#!/usr/bin/env tclsh
# https://stackoverflow.com/q/69355279/459745
package require struct::matrix
#package require Tclx


# Given:
set listOfList {{1 2} {3 4} {5 6}}

# Goal is to print:
# 1 | 3 | 5
# 2 | 4 | 6

# Step 1: Create a matrix
set columnsCount [llength $listOfList]
set rowCount [llength [lindex $listOfList 0]]

::struct::matrix grid
grid add rows $rowCount
foreach column $listOfList {
    grid add column $column
}

# Step 2: Print
for {set rowNumber 0} {$rowNumber < [grid rows]} {incr rowNumber} {
    set row [grid get row $rowNumber]
    puts [join $row " | "]
}

