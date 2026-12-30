package provide app-hello 1.0
package require greeting
package require csv

hello Sunshine
bye Rain

puts "\n::csv::join {a b c} ==> [::csv::join {a b c}]"
