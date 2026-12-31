*! version 1.0.1  30dec2026  Gorkem Aksaray <aksarayg@tcd.ie>
*! Save variable labels as an ado program
*!
*! Changelog
*! ---------
*!   [1.0.1]
*!     - Bug fix: labado was closing all open file handles.
*!     - Bug fix: variables without a label were saved with a stray backslash.
*!       They are now saved with their names.
*!   [1.0]
*!     - Initial release.

capture program drop labado
program define labado
    version 12
    syntax [varlist] [using/] [, COLumn(integer 45) replace]
    
    if "`using'" != "" {
        mata st_local("using", addsuffix(`"`using'"', ".ado"))
    }
    else {
        local using "_varlab.ado"
    }
    
    if regexm(`"`using'"', "([^\\\/]*).ado$") local adofname = regexs(1)
    
    tempname tempado
    file open  `tempado' using "`using'", write `replace'
    file write `tempado' "*! `adofname': return saved variable labels" _n
    file write `tempado' "capture program drop `adofname'" _n
    file write `tempado' "program define `adofname', rclass" _n
    file write `tempado' "    syntax [, prefix(string) suffix(string)]" _n
    file write `tempado' "" _n
    file write `tempado' "    #delimit ;" _n
    file write `tempado' "    local varlabels" _n
    
    foreach var of varlist `varlist' {
        local label : variable label `var'
        if `"`label'"' == "" local label "`var'"
        file write `tempado' "        `var'" _column(`column') `""\`prefix'`macval(label)'\`suffix'""' _n
    }
    
    file write `tempado' "    ;" _n
    file write `tempado' "    #delimit cr" _n
    file write `tempado' "" _n
    file write `tempado' "    return local varlabels \`varlabels'" _n
    file write `tempado' "end" _n
    file close `tempado'
end

mata:
string scalar addsuffix(string scalar name, string scalar suffix) {
    return(pathsuffix(name) == "" ? name + suffix : name)
}
end
