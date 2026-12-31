{smcl}
{* version 1.0.2  30dec2026  Gorkem Aksaray <aksarayg@tcd.ie>}{...}
{viewerjumpto "Syntax" "estcorr##syntax"}{...}
{viewerjumpto "Description" "estcorr##description"}{...}
{viewerjumpto "Options" "estcorr##options"}{...}
{viewerjumpto "Examples" "estcorr##examples"}{...}
{viewerjumpto "Stored results" "estcorr##results"}{...}
{viewerjumpto "Author" "estcorr##author"}{...}
{vieweralsosee "gautils" "help gautils"}{...}
{cmd:help estcorr}{right: {browse "https://github.com/gaksaray/stata-gautils/"}}
{hline}

{title:Title}

{phang}
{bf:estcorr} {hline 2} Post correlations in sequential manner


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:estcorr} {varlist} [{it:{help if}}] [{cmd:,} {it:options}]

{synoptset 22 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Main}
{synopt :{opt pre:fix(name)}}prefix for the names of stored estimates; default is {cmd:est}{p_end}
{synopt :{opt list:wise} | {opt case:wise}}use only the observations with no missing values in {varlist}{p_end}

{syntab:Split}
{synopt :{opt split}}split the correlations into two parts{p_end}
{synopt :{opt splitat(#)}}split after column {it:#}{p_end}

{syntab:Other}
{synopt :{it:estpost_options}}options of {help estpost##correlate:estpost correlate}, except {opt matrix}{p_end}
{synoptline}
{p2colreset}{...}

{pstd}
{cmd:estcorr} requires {helpb estout}, which can be installed by typing
{stata ssc install estout}.


{marker description}{...}
{title:Description}

{pstd}
{cmd:estcorr} is a wrapper for {help estpost##correlate:estpost correlate}. It
stores the correlations of each variable in {varlist} with itself and the
variables that follow it, so that each variable has its own column in
{helpb esttab} or {helpb estout}. The result is a lower triangular correlation
table.

{pstd}
A wide table can also be split into two narrower ones, which can then be placed
one below the other.


{marker options}{...}
{title:Options}

{phang}
{opt prefix(name)} specifies the prefix for the names of stored estimates. They
are named {it:name}{cmd:1}, {it:name}{cmd:2}, and so on. If the correlations are
split, they are named {it:name}{cmd:Pt1_1}, {it:name}{cmd:Pt1_2}, and so on in
the first part, and continue with {it:name}{cmd:Pt2_} in the second part.
Existing estimates with the same names are replaced.

{phang}
{opt listwise} and {opt casewise} are synonyms. They exclude observations that
have a missing value in any of the variables, so that all correlations are based
on the same observations. By default, each correlation uses all observations
available for that pair of variables.

{phang}
{opt split} splits the correlations into two parts. The first part has half of
the columns, rounded down if the number of variables is odd.

{phang}
{opt splitat(#)} specifies the number of columns in the first part. It implies
{opt split}.

{pmore}
If the number of variables is odd, the second part leaves out the last column,
which would contain only the correlation of the last variable with itself.

{phang}
{it:estpost_options} are passed on to {help estpost##correlate:estpost correlate}.
For example, {opt quietly} suppresses the output. {opt bonferroni} and {opt sidak}
are not recommended, because {cmd:estcorr} runs {cmd:estpost correlate} separately for
each column, and the p-values are therefore not adjusted for the number of
correlations in the whole table.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang}{cmd:. sysuse auto, clear}{p_end}
{phang}{cmd:. eststo clear}{p_end}

{pstd}Lower triangular correlation table{p_end}
{phang}{cmd:. estcorr price mpg rep78 weight, quietly}{p_end}
{phang}{cmd:. esttab, not noobs label varwidth(25)}{p_end}

{pstd}Number the variables and columns automatically{p_end}
{phang}{cmd:. estcorr price mpg rep78 weight, quietly}{p_end}
{phang}{cmd:. esttab, not noobs nonumbers mtitles(`r(mnumbers)') coeflabels(`r(coeflabels)') varwidth(25)}{p_end}

{pstd}Use the same observations for all correlations{p_end}
{phang}{cmd:. estcorr price mpg rep78 weight if foreign == 1 | price > 5000, listwise}{p_end}

{pstd}Split a wide table into two{p_end}
{phang}{cmd:. estcorr price mpg rep78 headroom trunk weight, prefix(cor) split quietly}{p_end}
{phang}{cmd:. esttab corPt1_*, not noobs label varwidth(25)}{p_end}
{phang}{cmd:. esttab corPt2_*, not noobs label varwidth(25)}{p_end}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:estcorr} stores the following in {cmd:r()}:

{synoptset 20 tabbed}{...}
{p2col 5 20 24 2: Macros}{p_end}
{synopt:{cmd:r(mnumbers)}}column numbers{p_end}
{synopt:{cmd:r(coeflabels)}}variable names with their numbers and labels{p_end}

{pstd}
If the correlations are split, it stores the following instead:

{p2col 5 20 24 2: Macros}{p_end}
{synopt:{cmd:r(splitcol)}}number of columns in the first part{p_end}
{synopt:{cmd:r(mnumbers1)}}column numbers of the first part{p_end}
{synopt:{cmd:r(mnumbers2)}}column numbers of the second part{p_end}
{synopt:{cmd:r(coeflabels1)}}variable names, numbers, and labels of the first part{p_end}
{synopt:{cmd:r(coeflabels2)}}variable names, numbers, and labels of the second part{p_end}
{p2colreset}{...}


{marker author}{...}
{title:Author}

{pstd}
Gorkem Aksaray, Trinity College Dublin.{p_end}
{p 4}Email: {browse "mailto:aksarayg@tcd.ie":aksarayg@tcd.ie}{p_end}
{p 4}Personal Website: {browse "https://sites.google.com/site/gorkemak/":sites.google.com/site/gorkemak}{p_end}
{p 4}GitHub: {browse "https://github.com/gaksaray/":github.com/gaksaray}{p_end}
