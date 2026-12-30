package provide greeting 1.0

proc hello {name} {
    puts "$::greeting_msg, $name"
}

