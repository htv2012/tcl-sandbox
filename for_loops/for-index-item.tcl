proc forIndexElement {indexExpression elementName iterable body} {
	# Break down indexExpression
	lassign $indexExpression indexName start step
	if {$start == ""} {set start 0}
	if {$step == ""} {set step 1}
	upvar 1 $indexName index
	upvar 1 $elementName element
	set index $start

	# Actual loop
	foreach element $iterable {
		uplevel 1 $body
		incr index $step
	}
}

#
# Test
#

puts "\nDefault, start with 0"
set names {John Paul George Ringo}
forIndexElement i name $names {
	puts "  $i - $name"
}

puts "\nStarts from non-zero"
set names {John Paul George Ringo}
forIndexElement {i 1001} name $names {
	puts "  $i - $name"
}

puts "\nWith start value and increment"
set names {John Paul George Ringo}
forIndexElement {i 110 10} name $names {
	puts "  $i - $name"
}
