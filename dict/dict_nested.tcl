#!/usr/bin/env tclsh
# Example with nested dict

set records {
	John Westley 
	"1234 Curvy Ln"
	Seattle
	"425-123-4567"

	Mary Fountain 
	"4753 Sweet Ave"
	Lynnwood
	"425-745-7474"

	Chirstian Lo
	"9915 Top Hill Street"
	Seattle
	425-750-5909
}

set id 500
set employeeInfo {}
foreach {first last street city phone} $records {
	set info [dict create]
	dict set info forename $first
	dict set info surname  $last
	dict set info city     $city
	dict set info street   $street
	dict set info phone    $phone
	lappend employeeInfo [incr id] $info
}

foreach {id info} $employeeInfo {
	puts "\nID:     $id"
	dict with info {
		puts "Name:   $forename $surname"
		puts "Address: $street, $city"
		puts "Phone:   $phone"
	}
}