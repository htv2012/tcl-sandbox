#!/usr/bin/env tclsh

lappend auto_path .
package require csv2

# ======================================================================
# main
# ======================================================================

# set mx [load_matrix]
# foreach style [::report::styles] {
#     puts "\n$style"
#     print_matrix $mx $style
# }

foreach style [::report::styles] {
	puts "\n$style"
	print_csv users.csv $style
}