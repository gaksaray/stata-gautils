{smcl}
{* version 1.0.0  30dec2026  Gorkem Aksaray <aksarayg@tcd.ie>}{...}
{viewerjumpto "Syntax" "erefcat##syntax"}{...}
{viewerjumpto "Description" "erefcat##description"}{...}
{viewerjumpto "Options" "erefcat##options"}{...}
{viewerjumpto "Remarks" "erefcat##remarks"}{...}
{viewerjumpto "Examples" "erefcat##examples"}{...}
{viewerjumpto "Stored results" "erefcat##results"}{...}
{viewerjumpto "Author" "erefcat##author"}{...}
{vieweralsosee "gautils" "help gautils"}{...}
{vieweralsosee "grpvars" "help grpvars"}{...}
{cmd:help erefcat}{right: {browse "https://github.com/gaksaray/stata-gautils/"}}
{hline}

{title:Title}

{phang}
{bf:erefcat} {hline 2} Move $refcat into and out of estimation results


{marker syntax}{...}
{title:Syntax}

{pstd}Save $refcat in estimation results{p_end}

{p 8 16 2}
{cmd:erefcat put} [{cmd:,} {opt est(namelist)}]

{pstd}Get it back{p_end}

{p 8 16 2}
{cmd:erefcat get} [{cmd:,} {opt est(namelist)} {opt global}]

{synoptset 16 tabbed}{...}
{synopthdr}
{synoptline}
{synopt :{opt est(namelist)}}use stored estimates rather than active estimation results{p_end}
{synopt :{opt global}}also copy the titles into $refcat{p_end}
{synoptline}
{p2colreset}{...}


{marker description}{...}
{title:Description}

{pstd}
{cmd:erefcat} is a companion to {helpb esttab} and {helpb estout}, whose
{help estout##refcat:refcat()} option adds titles above groups of coefficients.
These titles can be kept in the $refcat global macro, either defined by hand in
the form of {it:varname "title"} or maintained by {helpb grpvars}. However, $refcat is not part of the estimation
results, so it is lost if the models are tabulated in a later session.
{cmd:erefcat} solves this by keeping the titles together with the model.

{pstd}
{cmd:erefcat put} saves $refcat in {cmd:e(refcat)}. It is usually run right after
an estimation command and before {helpb estimates store}. The titles are then
carried along with the stored estimates, including when they are saved to disk
by {helpb estwrite}.

{pstd}
{cmd:erefcat get} returns the saved titles in {cmd:r(refcat)}, ready to be used
in the {opt refcat()} option.


{marker options}{...}
{title:Options}

{phang}
{opt est(namelist)} specifies the names of one or more stored estimates. With
{cmd:put}, $refcat is saved in each of them. With {cmd:get}, their titles are
combined, and each variable is included only once. Active estimation results
are not changed, unless they are from one of the models specified with
{cmd:put}, in which case $refcat is saved in them as well.

{phang}
{opt global} copies the titles into $refcat, in addition to {cmd:r(refcat)}. If
no titles are found, $refcat is left unchanged.


{marker remarks}{...}
{title:Remarks}

{pstd}
{cmd:erefcat put} without {opt est()} changes only the active estimation
results. If the model is already stored, either specify {opt est()} or store it
again.

{pstd}
Each title belongs to the variable it is placed above. If the models specified
in {opt est()} have different titles for the same variable, the first one is
used and a note is displayed. If they have the same title for different
variables, the title appears in the table more than once.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang}{cmd:. sysuse auto, clear}{p_end}

{pstd}Store two models together with their titles{p_end}
{phang}{cmd:. global refcat `"mpg "Main variables""'}{p_end}
{phang}{cmd:. regress price mpg headroom}{p_end}
{phang}{cmd:. erefcat put}{p_end}
{phang}{cmd:. estimates store m1}{p_end}

{phang}{cmd:. global refcat `"mpg "Main variables" weight "Controls""'}{p_end}
{phang}{cmd:. regress price mpg headroom weight length}{p_end}
{phang}{cmd:. erefcat put}{p_end}
{phang}{cmd:. estimates store m2}{p_end}

{pstd}Use the titles in a table{p_end}
{phang}{cmd:. erefcat get, est(m1 m2)}{p_end}
{phang}{cmd:. esttab m1 m2, refcat(`r(refcat)', nolabel) varwidth(20)}{p_end}

{pstd}Save the models to disk and tabulate them later{p_end}
{phang}{cmd:. estwrite m1 m2 using mymodels, replace}{p_end}
{phang}{cmd:. estimates clear}{p_end}
{phang}{cmd:. estread using mymodels}{p_end}
{phang}{cmd:. erefcat get, est(m1 m2)}{p_end}
{phang}{cmd:. esttab m1 m2, refcat(`r(refcat)', nolabel) varwidth(20)}{p_end}

{pstd}Change the titles of a stored model{p_end}
{phang}{cmd:. global refcat `"mpg "Key variables""'}{p_end}
{phang}{cmd:. erefcat put, est(m1)}{p_end}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:erefcat put} adds the following to {cmd:e()}:

{synoptset 15 tabbed}{...}
{p2col 5 15 19 2: Macros}{p_end}
{synopt:{cmd:e(refcat)}}contents of $refcat{p_end}

{pstd}
{cmd:erefcat get} stores the following in {cmd:r()}:

{p2col 5 15 19 2: Macros}{p_end}
{synopt:{cmd:r(refcat)}}saved titles, empty if none{p_end}
{p2colreset}{...}


{marker author}{...}
{title:Author}

{pstd}
Gorkem Aksaray, Trinity College Dublin.{p_end}
{p 4}Email: {browse "mailto:aksarayg@tcd.ie":aksarayg@tcd.ie}{p_end}
{p 4}Personal Website: {browse "https://sites.google.com/site/gorkemak/":sites.google.com/site/gorkemak}{p_end}
{p 4}GitHub: {browse "https://github.com/gaksaray/":github.com/gaksaray}{p_end}
