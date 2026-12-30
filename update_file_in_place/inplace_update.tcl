#!/usr/bin/env tclsh

package require fileutil
set dataFileName data.txt
set originalDataFileName original.txt

proc updater {textData} {
    set searchReplaceTable {
	ipsum IPSUM
	amet AMET
    }

    set newData [string map $searchReplaceTable $textData]
    return $newData
}

# Delete old data
file delete -force $dataFileName

# Copy original data to data file
file copy $originalDataFileName $dataFileName

# In-place update
fileutil::updateInPlace $dataFileName updater
