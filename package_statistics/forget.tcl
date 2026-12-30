proc foo {} {
    package require csv
    package forget csv
}

foo
puts [::csv::split "a,b,c"]
