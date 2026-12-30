package require tdom

set html "<s:Envelope xmlns:s=\"http://schemas.xmlsoap.org/soap/envelope/\" s:encodingStyle=\"http://schemas.xmlsoap.org/soap/encoding/\"><s:Body><u:InfoResponse xmlns:u=\"urn:schemas-upnp-org:service:Transport:1\"><MyData>This is my final bit of data</MyData></u:InfoResponse></s:Body></s:Envelope>"
set doc [dom parse $html]
set root [$doc documentElement]
#set node [$root selectNodes "/s:Envelope/s:Body/u:InfoResponse/MyData/text()"] 
#puts [$node data]
