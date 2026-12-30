*! version 1.6  30dec2026  Gorkem Aksaray <aksarayg@tcd.ie>
*!
*! Changelog
*! ---------
*!   [1.6]
*!     - Factor levels are now stored as typed (e.g., 1.x rather than i1.x), so
*!       that they match coefficient names in estimation tables.
*!     - Removing all variables of a group caused an error and left the group in
*!       $vargroups. The group is now dropped.
*!     - 'keep' could delete the title of a group that was kept. It also failed
*!       to drop groups whose names were part of the name of a kept group.
*!     - 'vl' stopped after the first labeled variable list.
*!     - 'add' refused variables whose names were part of the name of a variable
*!       already in the group.
*!     - Titles including special characters could not be updated.
*!     - Titles are now tracked by group, so groups that share the same first
*!       variable no longer interfere with each other's titles.
*!     - italic and bold options now work with html option.
*!     - Now requires Stata 13 (Stata 16 for 'vl').
*!   [1.5]
*!     - Added 'vl' subcommand.
*!     - 'dir' subcommand now returns the list and number of variable groups.
*!   [1.4.1]
*!     - Fixed a bug in which title() option was not working when a group is
*!       already defined as a global macro (e.g., by vl command). grpvars now
*!       checks explicitly whether $refcat includes the first variable of a
*!       group before deciding whether to add the title into $refcat or not.
*!   [1.4.0]
*!     - Added 'keep' subcommand.

capture program drop grpvars
program grpvars
    version 13
    
    #delimit ;
    syntax
        [anything(name=arguments id="arguments")]
        [,
        name(namelist local)
        Title(string) Prefix(string) Suffix(string)
        latex tex html ITalic Bold EMspace(numlist min=1 max=1)
        ]
    ;
    
    gettoken 1 0: arguments
    ;
    
    local fnlist    `"
                    "add",
                    "remove",
                    "replace",
                    "list",
                    "drop",
                    "keep",
                    "clear",
                    "dir",
                    "vl"
                    "'
    ;
    #delimit cr
    
    if inlist("`1'", `fnlist') {
        local fn `1'
        local varlist `0'
    }
    else if "`1'" != "" {
        local fn make
        local varlist `arguments'
    }
    else {
        noi di as err "varlist required"
        exit 100
    }
    local Fn = strproper("`fn'")
    
    // vl subcommand
    if "`fn'" == "vl" {
        if "`varlist'" != "" {
            no di as err "varlist not allowed"
            exit 101
        }
        if "`name'" != "" {
            noi di as err "option {bf:name} not allowed"
            exit 198
        }
        if "`title'" != "" {
            noi di as err "option {bf:title} not allowed"
            exit 198
        }
        if c(stata_version) < 16 {
            noi di as err "{bf:grpvars vl} requires Stata 16 or newer"
            exit 9
        }
        if `"`_dta[_vlusernames_desc]'"' == "" {
            noi di as err "no {bf:vl} titles found"
            exit 198
        }
        qui vl dir
        foreach vlusername in `r(vlusernames)' {
            local vlvars "${`vlusername'}"
            if "`vlvars'" == "" {
                continue
            }
            
            // find the label, if any
            local vltitle
            tokenize `"`_dta[_vlusernames_desc]'"'
            while "`1'" != "" {
                if "`1'" == "`vlusername'" {
                    local vltitle "`2'"
                }
                macro shift 2
            }
            
            cap grpvars drop, name(`vlusername')
            grpvars `vlvars', name(`vlusername') title("`vltitle'") ///
                              p(`prefix') s(`suffix')               ///
                              `latex' `tex' `html'                  ///
                              `italic' `bold' em(`emspace')
        }
        exit
    }
    
    // open group(s)
    if "`name'" != "" {
        local grouplist `name'
    }
    else if "$vargroups" != "" {
        local grouplist $vargroups
    }
    
    // collect pre-edit first variables
    local pregroups `grouplist' $vargroups
    local i 0
    foreach group of local pregroups {
        local ++i
        local prefirstvar`i' = word("${`group'}", 1)
    }
    
    // make or edit group(s)
    if "`fn'" == "make" {
        _groupMake `varlist', name(`name')
        _groupList, name(`name')
    }
    if inlist("`fn'", "add", "remove", "replace") {
        
        // factor levels might be stored as i1.x if group was defined elsewhere
        foreach group of local grouplist {
            _getLevels ${`group'}
            global `group' `r(varlist)'
        }
        
        if "`name'" != "" {
            _group`Fn' `varlist', name(`name')
        }
        else {
            _group`Fn' `varlist'
        }
        
        // list group(s), except those that are now empty
        local nonempty
        foreach group of local grouplist {
            if "${`group'}" != "" {
                local nonempty `nonempty' `group'
            }
            else {
                di as txt "(note: group {bf:`group'} is now empty and is dropped)"
            }
        }
        if "`nonempty'" != "" {
            _groupList, name(`nonempty')
        }
    }
    if "`fn'" == "list" {
        if "`varlist'" != "" {
            noi di as err "varlist not allowed"
            exit 101
        }
        if "`name'" != "" {
            _groupList, name(`name')
        }
        else {
            _groupList
        }
        exit
    }
    if "`fn'" == "drop" {
        if "`varlist'" != "" {
            noi di as err "varlist not allowed"
            exit 101
        }
        if "`name'" != "" {
            _groupDrop, name(`name')
        }
        else {
            _groupClear
            exit
        }
    }
    if "`fn'" == "keep" {
        if "`varlist'" != "" {
            noi di as err "varlist not allowed"
            exit 101
        }
        _groupKeep, name(`name')
        local grouplist `r(droplist)'
    }
    if "`fn'" == "clear" {
        if "`varlist'" != "" {
            noi di as err "varlist not allowed"
            exit 101
        }
        if "`name'" != "" {
            noi di as err "option {bf:name} not allowed"
            exit 198
        }
        _groupClear
        exit
    }
    if "`fn'" == "dir" {
        if "`varlist'" != "" {
            noi di as err "varlist not allowed"
            exit 101
        }
        if "`name'" != "" {
            noi di as err "option {bf:name} not allowed"
            exit 198
        }
        _groupDir
        exit
    }
    
    // format title
    if "`title'" != "" {
        _makePrefixSuffix, `tex' `latex' `html' `italic' `bold' emspace(`emspace')
        local reftitle "`r(prefix)'`prefix'`title'`suffix'`r(suffix)'"
    }
    
    // update group(s)
    foreach group of local grouplist {
        
        local i : list posof "`group'" in pregroups
        local prefirstvar `prefirstvar`i''
        local postfirstvar = word("${`group'}", 1)
        
        * if post-edit group is empty;
        if "`postfirstvar'" == "" {
            
            // drop group
            macro drop `group'
            
            // remove group from group list
            global vargroups = trim(stritrim(subinword("$vargroups", "`group'", "", .)))
        }
        
        * if post-edit group is not empty;
        else {
            
            // add group to group list
            local vargroups $vargroups
            if !`: list group in vargroups' {
                global vargroups `vargroups' `group'
            }
        }
        
        // update reference categories
        _updateRefcat "`group'" "`prefirstvar'" "`postfirstvar'" `"`reftitle'"'
        *macro list `group'
    }
    
    *macro list vargroups
    *macro list refcat
end

capture program drop _groupMake
program _groupMake
    syntax varlist(min=1 fv ts), name(name local)
    
    _getLevels `varlist'
    global `name' `r(varlist)'
end

capture program drop _groupAdd
program _groupAdd
    syntax varlist(min=1 fv ts) [, name(namelist local)]
    
    _getLevels `varlist'
    local varlist `r(varlist)'
    
    if "`name'" != "" {
        local grouplist `name'
    }
    else {
        local grouplist ${vargroups}
    }
    
    foreach group of local grouplist {
        _checkifGroupExists `group', break
        foreach var of local varlist {
            local groupvars ${`group'}
            if `: list var in groupvars' {
                di as err "variable {bf:`var'} is already in group {bf:`group'}"
                continue
            }
            global `group' ${`group'} `var'
        }
    }
end

capture program drop _groupRemove
program _groupRemove
    syntax varlist(min=1 fv ts) [, name(namelist local)]
    
    _getLevels `varlist'
    local varlist `r(varlist)'
    
    if "`name'" != "" {
        local grouplist `name'
    }
    else {
        local grouplist ${vargroups}
    }
    
    foreach group of local grouplist {
        _checkifGroupExists `group', break
        foreach var of local varlist {
            if "${`group'}" == subinword("${`group'}", "`var'", "", .) {
                di as err "variable {bf:`var'} not found in group {bf:`group'}"
            }
            else {
                global `group' = trim(stritrim(subinword("${`group'}", "`var'", "", .)))
            }
        }
    }
end

capture program drop _groupReplace
program _groupReplace
    syntax anything [, name(namelist local)]
    
    gettoken 1 2 : anything, match(parns) bind
    
    _getVarlist `1'
    local replacedvars = r(varlist)
    _getVarlist `2'
    local addedvars    = r(varlist)
    
    if "`addedvars'" == "" {
        error 102
        exit 102
    }
    
    if "`name'" != "" {
        local grouplist `name'
    }
    else {
        local grouplist ${vargroups}
    }
    
    qui _groupList, name(`grouplist')
    if "`r(varlist)'" == subinword("`r(varlist)'", "`replacedvars'", "", .) {
        di as err "variable(s) {bf:`replacedvars'} not found in group(s)"
        exit 198
    }
    
    foreach group of local grouplist {
        _checkifGroupExists `group', break
        if "${`group'}" == subinword("${`group'}", "`replacedvars'", "", .) {
            if "`name'" != "" {
                di as err "variable(s) {bf:`replacedvars'} not found in group {bf:`group'}"
            }
        }
        else {
            foreach var of local addedvars {
                if "`replacedvars'" != subinword("`replacedvars'", "`var'", "", .) {
                    continue
                }
                if "${`group'}" != subinword("${`group'}", "`var'", "", .) {
                    di as txt "(note: variable {bf:`var'} is already in group {bf:`group'})"
                    global `group' = trim(stritrim(subinword("${`group'}", "`var'", "", .)))
                    continue
                }
            }
            global `group' = trim(stritrim(subinword("${`group'}", "`replacedvars'", "`addedvars'", .)))
        }
    }
end

capture program drop _groupList
program _groupList, rclass
    syntax [, name(namelist local)]
    
    if "`name'" != "" {
        local grouplist `name'
    }
    else {
        local grouplist ${vargroups}
    }
    
    local varlist
    foreach group of local grouplist {
        _checkifGroupExists `group', break
        macro list `group'
        local varlist `varlist' ${`group'}
    }
    
    return local varlist `varlist'
    return scalar k = wordcount("`varlist'")
end

capture program drop _groupDrop
program _groupDrop
    syntax, name(namelist local)
    
    local grouplist `name'
    
    foreach group of local grouplist {
        _checkifGroupExists `group', break
        global `group'
    }
end

capture program drop _groupKeep
program _groupKeep, rclass
    syntax, name(namelist local)
    
    local grouplist `name'
    
    foreach group of local grouplist {
        _checkifGroupExists `group', break
    }
    
    foreach group of global vargroups {
        if !`: list group in grouplist' {
            global `group'
            local droplist "`droplist' `group'"
        }
    }
    return local droplist "`droplist'"
end

capture program drop _groupClear
program _groupClear
    
    foreach group of global vargroups {
        macro drop `group'
    }
    macro drop vargroups
    macro drop refcat
    macro drop refcat_groups
end

capture program drop _groupDir
program _groupDir, rclass
    
    if "$vargroups" != "" {
        macro list vargroups
    }
    if `"$refcat"' != "" {
        macro list refcat
    }
    
    return local vargroups "$vargroups"
    return scalar n_vargroups = wordcount("$vargroups")
end

capture program drop _checkifGroupExists
program _checkifGroupExists
    syntax name(name=group id="group"), break
    
    if "${`group'}" == "" {
        noi di as err "variable group {bf:`group'} not found"
        if "`break'" != "" {
            exit 111
        }
    }
end

capture program drop _makePrefixSuffix
program _makePrefixSuffix, rclass
    syntax [, tex latex html ITalic Bold EMspace(numlist min=1 max=1)]
    
    local prefix
    local suffix
    
    // tex mode
    if ("`tex'" != "" | "`latex'" != "") {
        if "`italic'" != "" {
            local prefix \textit{`prefix'
            local suffix `suffix'}
        }
        if "`bold'" != "" {
            local prefix \textbf{`prefix'
            local suffix `suffix'}
        }
        if "`emspace'" != "" {
            local prefix \hspace{`emspace'em}`prefix'
        }
    }
    
    // html mode
    else if "`html'" != "" {
        if "`italic'" != "" {
            local prefix <i>`prefix'
            local suffix `suffix'</i>
        }
        if "`bold'" != "" {
            local prefix <b>`prefix'
            local suffix `suffix'</b>
        }
    }
    
    return local prefix "`prefix'"
    return local suffix "`suffix'"
end

capture program drop _updateRefcat
program _updateRefcat
    args group prefirstvar postfirstvar title
    
    // refcat consists of pairs of first variable and title. refcat_groups
    // includes the group each pair belongs to, in the same order.
    
    // split refcat into pairs
    local rest : copy global refcat
    local n 0
    while `"`rest'"' != "" {
        gettoken var rest : rest
        gettoken ttl rest : rest
        if `"`var'"' == "" {
            continue, break
        }
        local ++n
        local var`n' `"`var'"'
        
        // use compound quotes only if title itself includes quotes
        if strpos(`"`ttl'"', char(34)) == 0 {
            local ttl`n' `""`ttl'""'
        }
        else {
            local ttl`n' `"`"`ttl'"'"'
        }
    }
    
    // if refcat was modified elsewhere, groups are unknown (.)
    local owners $refcat_groups
    if `: word count `owners'' != `n' {
        local owners
        forvalues i = 1/`n' {
            local owners `owners' .
        }
    }
    
    // find the pair of the group
    local match 0
    foreach owner in `group' . {
        forvalues i = 1/`n' {
            if `match' == 0                             ///
             & "`: word `i' of `owners''" == "`owner'"  ///
             & `"`var`i''"' == "`prefirstvar'" {
                local match `i'
            }
        }
    }
    
    // rebuild refcat
    local newrefcat
    local newowners
    forvalues i = 1/`n' {
        local owner : word `i' of `owners'
        if `i' == `match' {
            if "`postfirstvar'" == "" {
                continue
            }
            local owner `group'
            local var`i' `postfirstvar'
            if `"`title'"' != "" {
                local ttl`i' `""`title'""'
            }
        }
        local newrefcat `"`newrefcat' `var`i'' `ttl`i''"'
        local newowners `newowners' `owner'
    }
    if `match' == 0 & "`postfirstvar'" != "" & `"`title'"' != "" {
        local newrefcat `"`newrefcat' `postfirstvar' "`title'""'
        local newowners `newowners' `group'
    }
    
    global refcat = trim(`"`newrefcat'"')
    global refcat_groups `newowners'
end

capture program drop _getVarlist
program _getVarlist, rclass
    syntax varlist(min=1 fv ts)
    _getLevels `varlist'
    return local varlist "`r(varlist)'"
end

capture program drop _getLevels
program _getLevels, rclass
    
    // syntax turns 1.x into i1.x, whereas the coefficient is named 1.x;
    // a variable name is never followed by a period, so only operators change
    local varlist `0'
    while regexm("`varlist'", "i([0-9]+[a-z]*)\.") {
        local varlist = subinstr("`varlist'", regexs(0), regexs(1) + ".", .)
    }
    return local varlist "`varlist'"
end
