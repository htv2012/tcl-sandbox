package require csv
package require struct::matrix
package require Itcl

itcl::class Example {
	method read {fileName} {
		set mat [::struct::matrix]
		set fileHandle [open $fileName]
		::csv::read2matrix $fileHandle $mat , auto
		close $fileHandle
		return $mat
	}
}
