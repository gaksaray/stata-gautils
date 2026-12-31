{smcl}
{* version 1.0.1  30dec2026  Gorkem Aksaray <aksarayg@tcd.ie>}{...}
{viewerjumpto "Syntax" "hspace##syntax"}{...}
{viewerjumpto "Description" "hspace##description"}{...}
{viewerjumpto "Options" "hspace##options"}{...}
{viewerjumpto "Remarks" "hspace##remarks"}{...}
{viewerjumpto "Examples" "hspace##examples"}{...}
{viewerjumpto "Author" "hspace##author"}{...}
{vieweralsosee "gautils" "help gautils"}{...}
{cmd:help hspace}{right: {browse "https://github.com/gaksaray/stata-gautils/"}}
{hline}

{title:Title}

{phang}
{bf:hspace} {hline 2} Add LaTeX horizontal spaces to variable and value labels


{marker syntax}{...}
{title:Syntax}

{pstd}Add horizontal spaces{p_end}

{p 8 16 2}
{cmd:hspace} [{cmd:add}] [{varlist}] [{cmd:,} {opt em(#)}]

{pstd}Remove them{p_end}

{p 8 16 2}
{cmd:hspace drop} [{varlist}]

{synoptset 16 tabbed}{...}
{synopthdr}
{synoptline}
{synopt :{opt em(#)}}width of the space in em units; default is {cmd:em(1)}{p_end}
{synoptline}
{p2colreset}{...}


{marker description}{...}
{title:Description}

{pstd}
{cmd:hspace} adds {cmd:\hspace{}} to the beginning of the variable labels and
value labels of the variables in {varlist}. This is useful for creating a visual
hierarchy in LaTeX tables by indenting some of the variables, for example, when
titles are added above groups of coefficients with the
{help estout##refcat:refcat()} option of {helpb esttab} and {helpb estout}.

{pstd}
{cmd:hspace drop} removes the spaces added by {cmd:hspace}.

{pstd}
If {varlist} is not specified, all variables are processed. Variables without a
label are given their names as labels, so that they can be indented as well.
Values without a label are left as they are.


{marker options}{...}
{title:Options}

{phang}
{opt em(#)} specifies the width of the space. An em is a LaTeX unit that is
proportional to the font size. {it:#} can be a decimal number. If a label already
starts with {cmd:\hspace{}}, it is replaced rather than added again.


{marker remarks}{...}
{title:Remarks}

{pstd}
If a value label is attached to more than one variable, adding or removing spaces
for one of them affects the others too.

{pstd}
Variable labels can have at most 80 characters in Stata. If a label exceeds this
limit when the space is added, the end of the label is lost.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang}{cmd:. sysuse auto, clear}{p_end}

{pstd}Indent all labels{p_end}
{phang}{cmd:. hspace}{p_end}
{phang}{cmd:. describe}{p_end}

{pstd}Change the width for selected variables{p_end}
{phang}{cmd:. hspace rep78-trunk, em(1.5)}{p_end}

{pstd}Indent both the variable label and the value labels of foreign{p_end}
{phang}{cmd:. hspace foreign, em(2)}{p_end}
{phang}{cmd:. label list origin}{p_end}

{pstd}Remove the spaces, first from selected variables, then from the rest{p_end}
{phang}{cmd:. hspace drop length-turn}{p_end}
{phang}{cmd:. hspace drop}{p_end}

{pstd}Indent variables under a title in a LaTeX table{p_end}
{phang}{cmd:. regress price mpg weight length}{p_end}
{phang}{cmd:. hspace mpg weight length}{p_end}
{phang}{cmd:. esttab, label tex refcat(mpg "Characteristics", nolabel)}{p_end}


{marker author}{...}
{title:Author}

{pstd}
Gorkem Aksaray, Trinity College Dublin.{p_end}
{p 4}Email: {browse "mailto:aksarayg@tcd.ie":aksarayg@tcd.ie}{p_end}
{p 4}Personal Website: {browse "https://sites.google.com/site/gorkemak/":sites.google.com/site/gorkemak}{p_end}
{p 4}GitHub: {browse "https://github.com/gaksaray/":github.com/gaksaray}{p_end}
