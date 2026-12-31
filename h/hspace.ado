*! version 1.0.1  30dec2026  Gorkem Aksaray <aksarayg@tcd.ie>
*! Add LaTeX horizontal spaces to variable and value labels
*!
*! Changelog
*! ---------
*!   [1.0.1]
*!     - Bug fix: values without a label were given one.
*!     - Bug fix: variables without a label were left with only a space. Their
*!       names are now used instead.
*!   [1.0]
*!     - Initial release.

capture program drop hspace
program hspace
    
    syntax [anything(name=arguments id="arguments")] [, *]
    
    gettoken 1 0: arguments
    
    local fnlist `" "add", "drop" "'
    
    if inlist("`1'", `fnlist') {
        local fn `1'
        _getVarlist `0'
        local varlist = r(varlist)
    }
    else {
        local fn "add"
        _getVarlist `1' `0'
        local varlist = r(varlist)
    }
    
    qui foreach var of varlist `varlist' {
        
        if "`fn'" == "add" {
            _hspaceOn `var', `options'
        }
        
        if "`fn'" == "drop" {
            _hspaceOff `var'
        }
    }
end

capture program drop _hspaceOn
program define _hspaceOn
    syntax varname [, em(numlist min=1 max=1)]
    
    // Remove any previous \hspace{}
    _hspaceRemove `varlist'
    
    // Set default em space
    if "`em'" == "" {
        local em = 1
    }
    
    // Add \hspace{`em'em} to variable label
    local varlab "`: variable label `varlist''"
    if `"`varlab'"' == "" local varlab "`varlist'"
    label variable `varlist' "\hspace{`em'em} `varlab'"
    
    // Add \hspace{`em'em} to value labels
    local vallab "`: value label `varlist''"
    if "`vallab'" != "" {
        qui label list `vallab'
        forvalues i = `r(min)'/`r(max)' {
            local vallab_i : label `vallab' `i', strict
            if `"`vallab_i'"' == "" continue
            label define `vallab' `i' "\hspace{`em'em} `vallab_i'", modify
        }
    }
end

capture program drop _hspaceOff
program define _hspaceOff
    syntax varname
    
    if "`em'" != "" {
        di as err "option {bf:em()} not allowed"
        exit 198
    }
    
    _hspaceRemove `varlist'
end

capture program drop _hspaceRemove
program define _hspaceRemove
    syntax varname
    local varlab "`: variable label `varlist''"
    local vallab "`: value label `varlist''"
    
    if regexm("`varlab'", "^\\hspace{[^}]*}(.*)$") == 1 {
        local varlab = trim(regexs(1))
        label variable `varlist' "`varlab'"
    }
    
    if "`vallab'" != "" {
        qui label list `vallab'
        forvalues i = `r(min)'/`r(max)' {
            local vallab_i `: label `vallab' `i''
            if regexm("`vallab_i'", "^\\hspace{[^}]*}(.*)$") == 1 {
                local vallab_i = trim(regexs(1))
                label define `vallab' `i' "`vallab_i'", modify
            }
        }
    }
end

capture program drop _getVarlist
program _getVarlist, rclass
    syntax [varlist]
    return local varlist "`varlist'"
end
