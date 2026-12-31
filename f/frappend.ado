*! version 1.3.1  30dec2026  Gorkem Aksaray <aksarayg@tcd.ie>
*! Append frame(s) onto current frame
*!
*! Changelog
*! ---------
*!   [1.3.1]
*!     - Bug fix: force option was always applied even if not specified.
*!   [1.3]
*!     - force option added.
*!   [1.2]
*!     - sortpreserve option added.
*!   [1.1]
*!     - Bug fix: skip input frame when it's the same as current frame.
*!     - Changed version requirement to Stata 16.
*!   [1.0]
*!     - Initial release.

capture program drop frappend
program define frappend
    version 16
    syntax namelist(name=frlist id="frame list") [, SORTpreserve force]
    
    if "`sortpreserve'" != "" {
        local sortvars : sortedby
    }
    
    foreach fr of local frlist {
        confirm frame `fr'
        
        // skip if starting frame = input frame
        if "`=c(frame)'" == "`fr'" continue
        
        // save input frame as tempfile
        frame `fr' {
            tempfile to_be_appended
            qui save "`to_be_appended'"
        }
        
        append using "`to_be_appended'", `force'
    }
    
    if "`sortpreserve'" != "" & "`sortvars'" != "" {
        sort `sortvars'
    }
end
