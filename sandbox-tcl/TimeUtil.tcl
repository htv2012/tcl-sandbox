#!/usr/bin/env tclsh

# Time utilities

proc timeDiff {t1 t2} {
    # Calculate t1 - t2 and returns number of seconds elapsed
    set secondsElapsed [expr {[clock scan $t1] - [clock scan $t2]}]
    return $secondsElapsed
}

proc secondsToTimeString {secondsElapsed} {
    set hoursElapsed   [expr {$secondsElapsed / 3600}]
    set minutesElapsed [expr {$secondsElapsed / 60 % 60}]
    set secondsElapsed [expr {$secondsElapsed % 60}]
    set elapsedString  [format "%02d:%02d:%02d" \
        $hoursElapsed $minutesElapsed $secondsElapsed]
}
