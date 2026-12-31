*! version 1.0.1  30dec2026  Gorkem Aksaray <aksarayg@tcd.ie>

capture program drop eps2pdf
program eps2pdf
	syntax [anything(name=filelist id="file list")][, DIRectory(string)]
	
	local initdir "`c(pwd)'"
	
	if "`directory'" != "" {
		qui cd `"`directory'"'
	}
	
	if "`filelist'" != "" {
		local filelist = subinstr("`filelist'", ".eps", "", .)
		foreach file of local filelist {
			local files `files' `file'.eps
		}
	}
	else {
		local files : dir "`c(pwd)'" files "*.eps"
	}
	
	if wordcount(`"`files'"') == 0 {
		di as err "no .eps files in the specified folder"
		qui cd `"`initdir'"'
		exit
	}
	
	tempfile pdf
	foreach file of local files {
		local filename = subinstr("`file'", ".eps", "", .)
		shell epstopdf "`filename'.eps" --outfile="`pdf'"
		capture copy "`pdf'" "`filename'.pdf", replace
		if _rc {
			di as err "could not create `filename'.pdf"
			di as err "check that epstopdf and Ghostscript are installed and on the system path"
			qui cd `"`initdir'"'
			exit 601
		}
		erase "`pdf'"
	}
	
	qui cd `"`initdir'"'
end
