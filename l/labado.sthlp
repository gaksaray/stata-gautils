{smcl}
{* version 1.0.1  30dec2026  Gorkem Aksaray <aksarayg@tcd.ie>}{...}
{viewerjumpto "Syntax" "labado##syntax"}{...}
{viewerjumpto "Description" "labado##description"}{...}
{viewerjumpto "Options" "labado##options"}{...}
{viewerjumpto "Remarks" "labado##remarks"}{...}
{viewerjumpto "Examples" "labado##examples"}{...}
{viewerjumpto "Stored results" "labado##results"}{...}
{viewerjumpto "Author" "labado##author"}{...}
{vieweralsosee "gautils" "help gautils"}{...}
{cmd:help labado}{right: {browse "https://github.com/gaksaray/stata-gautils/"}}
{hline}

{title:Title}

{phang}
{bf:labado} {hline 2} Save variable labels as an ado program


{marker syntax}{...}
{title:Syntax}

{pstd}Save variable labels{p_end}

{p 8 16 2}
{cmd:labado} [{varlist}] [{helpb using} {it:filename}] [{cmd:,} {opt replace} {opt col:umn(#)}]

{pstd}Get them back{p_end}

{p 8 16 2}
{it:progname} [{cmd:,} {opt prefix(string)} {opt suffix(string)}]

{pstd}
where {it:progname} is {it:filename} without its path and extension.

{synoptset 16 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:labado}
{synopt :{opt replace}}overwrite existing file{p_end}
{synopt :{opt col:umn(#)}}column where the labels start in the file; default is {cmd:column(45)}{p_end}

{syntab:{it:progname}}
{synopt :{opt prefix(string)}}add {it:string} before each label{p_end}
{synopt :{opt suffix(string)}}add {it:string} after each label{p_end}
{synoptline}
{p2colreset}{...}


{marker description}{...}
{title:Description}

{pstd}
{cmd:labado} saves variable labels in an ado-file. The file contains a small
program that returns the labels in the form of {it:varname "label"}, as
expected by the {opt varlabels()} option of {helpb esttab} and {helpb estout}.
This makes it possible to produce labeled tables from stored estimates without
loading the original dataset.

{pstd}
If {varlist} is not specified, labels of all variables are saved. Variables
without a label are saved with their names instead. If {cmd:using} is not
specified, the file is named {cmd:_varlab.ado} and saved in the current
directory.


{marker options}{...}
{title:Options}

{phang}
{opt replace} overwrites {it:filename} if it already exists.

{phang}
{opt column(#)} specifies the column where the labels start in the file. It
affects only the appearance of the file.

{phang}
{opt prefix(string)} and {opt suffix(string)} are options of the saved program,
not of {cmd:labado}. They add {it:string} before and after each label, which can
be used, for example, to indent or format the labels in LaTeX tables.


{marker remarks}{...}
{title:Remarks}

{pstd}
Stata can run the saved program only if it can find the file. Files in the
current directory are always found. To use the program elsewhere, save the file
in one of the directories listed by {helpb adopath}, such as
{cmd:"`c(sysdir_personal)'_varlab.ado"}.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang}{cmd:. sysuse auto, clear}{p_end}
{phang}{cmd:. eststo clear}{p_end}

{pstd}Save all variable labels in _varlab.ado{p_end}
{phang}{cmd:. labado, replace}{p_end}

{pstd}Save selected labels in a different file{p_end}
{phang}{cmd:. labado price mpg using mylabels, replace}{p_end}

{pstd}Tabulate a stored model without the original dataset{p_end}
{phang}{cmd:. eststo: regress price mpg weight}{p_end}
{phang}{cmd:. clear}{p_end}
{phang}{cmd:. _varlab}{p_end}
{phang}{cmd:. esttab, varlabels(`r(varlabels)' _cons "Constant") varwidth(20)}{p_end}

{pstd}Indent the labels in a LaTeX table{p_end}
{phang}{cmd:. _varlab, prefix("\hspace{1em} ")}{p_end}
{phang}{cmd:. esttab, varlabels(`r(varlabels)' _cons "Constant") tex}{p_end}


{marker results}{...}
{title:Stored results}

{pstd}
The saved program stores the following in {cmd:r()}:

{synoptset 15 tabbed}{...}
{p2col 5 15 19 2: Macros}{p_end}
{synopt:{cmd:r(varlabels)}}variable names and labels{p_end}
{p2colreset}{...}


{marker author}{...}
{title:Author}

{pstd}
Gorkem Aksaray, Trinity College Dublin.{p_end}
{p 4}Email: {browse "mailto:aksarayg@tcd.ie":aksarayg@tcd.ie}{p_end}
{p 4}Personal Website: {browse "https://sites.google.com/site/gorkemak/":sites.google.com/site/gorkemak}{p_end}
{p 4}GitHub: {browse "https://github.com/gaksaray/":github.com/gaksaray}{p_end}
