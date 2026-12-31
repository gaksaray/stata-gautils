*! version 1.3.1  30dec2026  Gorkem Aksaray <aksarayg@tcd.ie>
*! Save predicted values of an estimation model
*!
*! Changelog
*! ---------
*!   [1.3.1]
*!     - Bug fix: if estimation command failed, at() option was changing the
*!       original data. Now, regpred exits with an error message and leaves the
*!       data unchanged.
*!     - Bug fix: using quotes in at() option was causing an error.
*!     - Bug fix: predict options were ignored when at() option was specified.
*!     - at() option can now be repeated any number of times. Previously, those
*!       after the fifth were ignored.
*!   [1.3]
*!     - regpred now allows options to be passed to predict command.
*!       This can be used to produce, for example, residuals or linear
*!       prediction after logistic regression instead of probabilities.
*!     - regpred now allows multiple at() options to estimate predictions
*!       at specified values of multiple covariates.
*!   [1.2]
*!     Bug fix: no observations in estimation command.
*!   [1.1]
*!     Bug fix: insufficient observation in estimation command.
*!   [1.0]
*!     Initial release.

capture program drop regpred
program define regpred, byable(recall, noheader) sortpreserve
    version 16
    syntax, command(string asis) GENerate(name) ///
            [AT(string asis) *]
    marksample touse
    
    // collect repeated at() options
    local k = 0
    while `"`at'"' != "" {
        local ++k
        local at`k' `"`at'"'
        local 0 `", `options'"'
        syntax [, AT(string asis) *]
    }
    local predict_options `"`options'"'
    
    local cframe "`c(frame)'"
    
    if _byindex() == 1 {
        
        forvalues i = 1/`k' {
            local 0 `"`at`i''"'
            syntax varname(numeric) =exp [if] [in] [, NOPromote]
        }
        
        confirm new variable `generate'
        qui generate `generate' = .
    }
    
    tempname index
    generate `index' = _n
    
    quietly {
        tempname frtouse est yhat
        frame put if `touse', into(`frtouse')
        
        capture noisily quietly frame `frtouse' {
            keep if `touse'
            capture `command'
            if _rc == 2000 {
                di "no observations"
                exit 2000
            }
            if _rc == 2001 {
                di "insufficient observations"
                exit 2001
            }
            if _rc != 0 {
                `command' // display the error message
            }
            generate `est' = cond(e(sample), 1, 0)
            forvalues i = 1/`k' {
                replace `at`i''
            }
            predict `yhat' if e(sample), `predict_options'
        }
        if _rc != 0 {
            local rc = _rc
            if !inlist(`rc', 2000, 2001) drop `generate'
            exit `rc'
        }
        
        frlink 1:1 `index', frame(`frtouse')
        frget `est' = `est', from(`frtouse')
        frget `yhat' = `yhat', from(`frtouse')
        replace `generate' = `yhat' if `touse' & `est'
        drop `frtouse' `est'
    }
end
