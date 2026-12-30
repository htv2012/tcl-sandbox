#!/usr/bin/env tclsh

# Tryout: struct::pool
# Scenario: A car lot where people can rent

package require Tclx
package require struct::pool

# Create a pool of maxium 20 cars and add some cars
struct::pool cars 20
cars add civic1 civic2 civic3
cars add camry1 camry2 camry3 camry4 4runner1 4runner2

# Show some information
puts "Number of cars: [cars info cursize]"
puts "Available cars: [cars info freeitems]"
puts ""

# Rent out some cars
puts "Rent to the first 4 customers"
cars request car1
cars request car2
cars request car3
cars request car4
puts "  customer #1 gets the $car1"
puts "  customer #2 gets the $car2"
puts "  customer #3 gets the $car3"
puts "  customer #4 gets the $car4"
puts "\nAvailable cars: [cars info freeitems]"

# Rent out a specific car
puts "Customer #5 wants 4runner2"
cars request car5 -prefer 4runner2 -allocID MrSmith
puts "  customer #5 gets the $car5"
puts "\nAvailable cars: [cars info freeitems]"

# Rent a specific car that is not available, exeption thrown
puts "Customer #6 wants a Mercedes"
try_eval {
    cars request car6 -prefer mercedes
} {
    # Catch: request failed
    puts "  Car not available, customer walked away"
}
puts "\nAvailable cars: [cars info freeitems]"

# Customers returned cars
puts "Customers 1 and 2 returned their cars"
cars release $car1
cars release $car2
puts "\nAvailable cars: [cars info freeitems]"

# Allocation state
puts "Allocation Information:"
foreach {car state} [cars info allocstate] {
    puts "  $car: $state"
}
puts ""

