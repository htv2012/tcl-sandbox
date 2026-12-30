#!/usr/bin/env tclsh

# Tam nhân đồng hành thất thập hi.
# Ngũ thụ mai hoa trấp nhất chi.
# Thất tử đoàn viên chính bán nguyệt.
# Trừ bách linh ngũ tiện đắc tri.
#
# Dịch:
# Ba người cùng đi ít bảy chục.
# Năm cỗi mai hoa hăm mốt cành.
# Bảy gã xum vầy vừa giữa tháng.
# Trừ trăm linh năm biết số thành.

puts "Hàn Tín Điểm Binh

Han Tin was a good general, he knows how to quickly count his troops.
Knowing his troops were less than 100, he asked them to form 3 lines and
report the odd ones out (the modulus). Then he asked the same troops to
form 5 lines, then 7 lines; each time reporting the left-overs. Using
those data, he was able to quickly come up with the number of soldiers.

To demonstrate his calculation, you should now come up with a number
between 1 and 100 in your head.

"

proc formNLines {linesCount magicFactor} {
    puts -nonewline "Form $linesCount lines, what is the remainder? "
    flush stdout
    gets stdin remainder
    return [expr {$remainder * $magicFactor}]
}

set MAGIC 105
set count 0
incr count [formNLines 3 70]
incr count [formNLines 5 21]
incr count [formNLines 7 15]

set count [expr {$count % $MAGIC}]
if {$count == 0} {
    set count 105 
}

puts "\nNumber of soldiers: $count"

