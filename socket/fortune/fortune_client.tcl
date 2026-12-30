set host 127.0.0.1
set port 5555
set channel [socket $host $port]
gets $channel fortune
puts "$fortune"