###############################################################################
##Library Header
#
# Copyright (c) 2007 Cisco Systems, Inc.
#
# Name: csv_reader.exp
#
# Purpose:
#	 Class that implements basic methods on cvs files
#
# Author: Dragan Stojanovic, dstojano@cisco.com, Cisco Systems
#
# Usage:
#	 source goto_procedures.exp
#
# Description:
#	 Class represent object that make actions to reach data from csv files
#
# Requirements:
#	 Underlying tuilib 2.0
#
#
# End of Header
###############################################################################

package require csv
package require Tclx

namespace eval csvReader {

#------------------------------------------------------------------------------
##Procedure  Header
#
# Name: getData
#
# Purpose: Loads data from csv file for given file name and put in list of keyed 
#	list with in format {{element_id element_value}...{element_id element_value}}
#	...{{element_id element_value}...{element_id element_value}}
#
# Arguments:
#	   CSV_file - csv file name.
#
# Return Values:
#	   Failure  (0) - Loading of data fail.
#	   Success  - List of keyed list
#
# Examples:
#	 getData <CSV_file>
#
# End of Header
#-------------------------------------------------------------------------------
proc getData {CSV_file} {
		
	set data {}

	if {[catch {set fd [open $CSV_file r]} errmsg]} {
		error "Unable to open file '$CSV_file' for reading\nERROR: $errmsg"
	} else {

		# get file header
		set fields [split [gets $fd] ","]
		while {[gets $fd line] != -1} {
            # Skip comments & blank lines
           if {[regexp {^\s*#} $line]} {continue}
           if {[string trim $line] == ""} {continue}

            set tokens [csv::split $line]
            set record {}
            foreach h $fields t $tokens {
                keylset record $h $t
            }

			lappend data $record
		}

		close $fd
	}

	return $data
}

#------------------------------------------------------------------------------
##Procedure  Header
#
# Name: getLine
#
# Purpose: Loads data from csv file for given file name and put in list of keyed 
#   list with in format {{element_id element_value}...{element_id element_value}}
#   ...{{element_id element_value}...{element_id element_value}} and then return
#   one keyed list
#
# Arguments:
#	   CSV_file - csv file name.
#
# Return Values:
#	   Failure  (0) - Loading of data fail.
#	   Success  - List of keyed list
#

# Examples:
#	 getLine <CSV_file> <value>
#
# End of Header
#-------------------------------------------------------------------------------
proc getLine {CSV_file value} {

	 #Get data from file
	set data [getData $CSV_file]
	if {$data == {}} {
		error "ERROR: CSV file \"$CSV_file\" is empty!"
	}
	
	set first_keyl [lindex $data 0]
	set first_field [lindex [keylkeys first_keyl] 0]

	# Get line from list of keyed list
	set result ""
	foreach line $data {
		if {[string equal [keylget line $first_field] $value]} {
			set result $line
			break
		}
	}

	if {[string length $result]==0} {
		error "ERROR: Field \"$first_field\" with value \"$value\" does not exist in $CSV_file!"
	}

	return $result
}

#------------------------------------------------------------------------------
##Procedure  Header
#
# Name: getElement
#
# Purpose: Loads data from csv file for given file name and put in list of keyed 
#   list with in format {{element_id element_value}...{element_id element_value}}
#   ...{{element_id element_value}...{element_id element_value}} and then return
#   element value for the given elem
#
# Arguments:
#	   CSV_file - csv file name.
#
# Return Values:
#	   Failure  (0) - Loading of data fail.
#	   Success  - List of keyed list
#
# Examples:
#	 getElement <CSV_file> <value> <elem>
#
# End of Header
#-------------------------------------------------------------------------------
proc getElement {CSV_file value elem} {

	# Get line from file and for given id
	set line [getLine $CSV_file $value]

	return [keylget line $elem]
}

#------------------------------------------------------------------------------
##Procedure  Header
#
# Name: getFields
#
# Purpose: Loads header line from csv file for given file name
#   and puts in list of fields with in format field_0 field_1 field_2
#   and then returns that list.
#
# Arguments:
#	   CSV_file - csv file name.
#
# Return Values:
#	   Failure  (0) - Loading of data fail.
#	   Success  - List of keyed list
#
# Examples:
#	 getFields <CSV_file>
#
# End of Header
#-------------------------------------------------------------------------------
proc getFields {CSV_file} {
	
	if {[catch {set fd [open $CSV_file r]} errmsg]} {
		error "Unable to open file '$CSV_file' for reading\nERROR: $errmsg"
	} else {

		# get file header
		set fields [split [gets $fd] ","]
		close $fd
	}

	return $fields
}

}
