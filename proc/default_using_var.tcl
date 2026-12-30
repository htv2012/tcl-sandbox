set defaultName "Ronaldo"

proc greet [list msg [list name $defaultName]] {
    puts "$msg $name"
}

greet Hello
greet Aloha John

