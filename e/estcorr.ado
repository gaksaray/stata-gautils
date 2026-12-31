*! version 1.0.2  30dec2026  Gorkem Aksaray <aksarayg@tcd.ie>
*! Post correlations in sequential manner
*!
*! Dependencies
*! ------------
*!   ssc install estout
*!
*! Changelog
*! ---------
*!   [1.0.2]
*!     - Bug fix: listwise was not applied correctly when combined with an if
*!       expression including |.
*!     - Bug fix: using quotes in if expression with listwise was causing an
*!       error.

capture program drop estcorr
program estcorr, rclass
    version 12
    #delimit ;
    syntax varlist [if]
    [,
    PREfix(name)
    split splitat(numlist int min=1 max=1 >0)
    LISTwise CASEwise *
    ]
    ;
    #delimit cr
    
    if strpos("`options'", "matrix") > 0 {
        di as err "matrix option not allowed"
        exit 198
    }
    
    if "`prefix'" == "" {
        local prefix "est"
    }
    
    if "`splitat'" != "" {
        local split "split"
    }
    
    if "`split'" != "" {
        if "`splitat'" != "" {
            local splitcol `splitat'
        }
        else {
            local splitcol = floor(wordcount("`varlist'") / 2)
        }
    }
    else {
        local splitcol = wordcount("`varlist'")
    }
    
    if "`listwise'" != "" | "`casewise'" != "" {
        local lwvars = subinstr(stritrim("`varlist'"), " ", ", ", .)
        tempname lwsample
        qui generate `lwsample' = 1 `if'
        qui replace `lwsample' = . if missing(`lwvars')
        local if "if `lwsample' == 1"
    }
    
    // Part I:
    
    if "`split'" != "" {
        local pre `prefix'Pt1_
    }
    else {
        local pre `prefix'
    }
    
    local mnumbers
    local coeflabels
    local vars `varlist'
    local i 1
    
    foreach var in `vars' {
        if inrange(`i', 1, `splitcol') {
            eststo `pre'`i': estpost correlate `var' `vars' `if', `options'
            local mnumbers `"`mnumbers' "(`i')""'
        }
        local coeflabels `"`coeflabels' `var' "(`i') `: variable label `var''""'
        local vars : list vars - var
        local ++i
    }
    
    if "`split'" == "" {
        return local mnumbers `"`mnumbers'"'
        return local coeflabels `"`coeflabels'"'
    }
    else {
        return local splitcol `"`splitcol'"'
        return local mnumbers1 `"`mnumbers'"'
        return local coeflabels1 `"`coeflabels'"'
    }
    
    // Part II:
    
    if "`split'" != "" {
    
        local pre `prefix'Pt2_
    
        local mincol = `splitcol' + 1
        local maxcol = floor(wordcount("`varlist'") / 2) * 2
        
        local mnumbers
        local coeflabels
        local vars `varlist'
        local i 1
        
        foreach var in `vars' {
            if inrange(`i', `mincol', `maxcol') {
                eststo `pre'`i': estpost correlate `var' `vars' `if', `options'
                local mnumbers `"`mnumbers' "(`i')""'
            }
            if `i' >= `mincol' {
                local coeflabels `"`coeflabels' `var' "(`i') `: variable label `var''""'
            }
            local vars : list vars - var
            local ++i
        }
        
        return local mnumbers2 `"`mnumbers'"'
        return local coeflabels2 `"`coeflabels'"'
    }
    
    qui capture drop `lwsample'
end
