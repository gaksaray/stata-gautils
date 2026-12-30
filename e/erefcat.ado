*! version 1.0.0  30dec2026  Gorkem Aksaray <aksarayg@tcd.ie>
*! Move $refcat into and out of estimation results
*!
*! Changelog
*! ---------
*!   [1.0.0]
*!     - Initial public release.

capture program drop erefcat
program erefcat
    version 13
    gettoken subcmd 0 : 0, parse(" ,")
    if "`subcmd'" == "put" {
        _erefcatPut `0'
    }
    else if "`subcmd'" == "get" {
        _erefcatGet `0'
    }
    else {
        di as err "subcommand {bf:put} or {bf:get} required"
        exit 198
    }
end

capture program drop _erefcatPut
program _erefcatPut
    syntax [, est(namelist)]
    
    if `"$refcat"' == "" {
        di as err "global macro {bf:refcat} is empty"
        exit 198
    }
    
    if "`est'" == "" {
        if "`e(cmd)'" == "" {
            error 301
        }
        _erefcatPost
    }
    else {
        local active `e(_estimates_name)'
        _erefcatPutStored `est'
        
        // active results might be a copy of one of the stored estimates
        if "`active'" != "" & `: list active in est' {
            _erefcatPost
        }
    }
end

capture program drop _erefcatPost
program _erefcatPost, eclass
    ereturn local refcat = `"$refcat"'
end

capture program drop _erefcatPutStored
program _erefcatPutStored
    syntax namelist
    
    // active results are restored when program ends
    tempname hold
    _estimates hold `hold', restore nullok
    
    foreach name of local namelist {
        qui estimates restore `name'
        local title `"`e(_estimates_title)'"'
        if `"`title'"' == "" {
            local title `"`e(estimates_title)'"'
        }
        _erefcatPost
        qui estimates store `name', title(`"`title'"')
    }
end

capture program drop _erefcatGet
program _erefcatGet, rclass
    syntax [, est(namelist) global]
    
    if "`est'" == "" {
        if "`e(cmd)'" == "" {
            error 301
        }
        local refcat `"`e(refcat)'"'
    }
    else {
        _erefcatGetStored `est'
        local refcat `"`r(refcat)'"'
    }
    
    if `"`refcat'"' == "" {
        di as txt "(no titles found)"
        exit
    }
    
    if "`global'" != "" {
        global refcat `"`refcat'"'
        
        // grpvars keeps track of the groups that titles belong to, which are
        // unknown for these titles
        macro drop refcat_groups
    }
    
    return local refcat `"`refcat'"'
end

capture program drop _erefcatGetStored
program _erefcatGetStored, rclass
    syntax namelist
    
    // active results are restored when program ends
    tempname hold
    _estimates hold `hold', restore nullok
    
    // single name; return as is
    if `: word count `namelist'' == 1 {
        qui estimates restore `namelist'
        return local refcat `"`e(refcat)'"'
        exit
    }
    
    // multiple names; combine pairs of first variable and title
    local refcat
    local vars
    foreach name of local namelist {
        qui estimates restore `name'
        local rest `"`e(refcat)'"'
        while `"`rest'"' != "" {
            gettoken var rest : rest
            gettoken ttl rest : rest
            if `"`var'"' == "" {
                continue, break
            }
            
            local i : list posof "`var'" in vars
            if `i' == 0 {
                local vars `vars' `var'
                local i : word count `vars'
                local ttl`i' `"`ttl'"'
                
                // use compound quotes only if title itself includes quotes
                if strpos(`"`ttl'"', char(34)) == 0 {
                    local refcat `"`refcat' `var' "`ttl'""'
                }
                else {
                    local refcat `"`refcat' `var' `"`ttl'"'"'
                }
            }
            else if `"`ttl'"' != `"`ttl`i''"' {
                di as txt `"(note: `var' has different titles; "`ttl`i''" is used)"'
            }
        }
    }
    local refcat = trim(`"`refcat'"')
    return local refcat `"`refcat'"'
end
