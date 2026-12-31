{smcl}
{* version 1.4.1  30dec2026  Gorkem Aksaray <aksarayg@tcd.ie>}{...}
{viewerjumpto "Syntax" "mutate##syntax"}{...}
{viewerjumpto "Description" "mutate##description"}{...}
{viewerjumpto "Options" "mutate##options"}{...}
{viewerjumpto "Examples" "mutate##examples"}{...}
{viewerjumpto "Author" "mutate##author"}{...}
{vieweralsosee "gautils" "help gautils"}{...}
{cmd:help mutate}{right: {browse "https://github.com/gaksaray/stata-gautils/"}}
{hline}

{title:Title}

{phang}
{bf:mutate} {hline 2} Add new variables that are functions of existing variables


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:mutate} {it:fn} {varlist} [{cmd:,} {it:options}]

{synoptset 22 tabbed}{...}
{marker fn}{...}
{synopthdr:fn}
{synoptline}
{synopt :{opt sq}}square; creates {it:varname}{cmd:sq}{p_end}
{synopt :{opt sqrt}}square root; creates {it:varname}{cmd:sqrt}{p_end}
{synopt :{opt ln} | {opt log}}natural logarithm; creates {cmd:ln}{it:varname} or {cmd:log}{it:varname}{p_end}
{synopt :{opt e} | {opt exp}}exponential; creates {cmd:e_}{it:varname} or {cmd:exp_}{it:varname}{p_end}
{synoptline}

{synopthdr}
{synoptline}
{syntab:Main}
{synopt :{cmdab:l:abel(}{it:string}[{cmd:,} {it:case}]{cmd:)}}label the new variables; {it:case} is {opt lower}, {opt upper}, or {opt proper}{p_end}

{syntab:Only with sq}
{synopt :{opt scale(numlist)}}divide the square by 10 to the power of {it:#}{p_end}

{syntab:Only with ln and log}
{synopt :{opt prem:ultiply(numlist)}}multiply by {it:#} before taking the logarithm{p_end}
{synopt :{opt prea:dd(numlist)}}add {it:#} before taking the logarithm{p_end}
{synoptline}
{p2colreset}{...}


{marker description}{...}
{title:Description}

{pstd}
{cmd:mutate} applies a function to each variable in {varlist} and saves the
results in new variables, leaving the original variables unchanged. Each new
variable is labeled and placed right after the original one. All variables must
be numeric.

{pstd}
The names of the new variables follow the case of {it:fn}. For example,
{cmd:mutate sq price} creates {cmd:pricesq}, whereas {cmd:mutate Sq price}
creates {cmd:priceSq}.

{pstd}
The new variables are missing wherever the function is undefined, such as the
logarithm of zero or the square root of a negative number.


{marker options}{...}
{title:Options}

{phang}
{cmd:label(}{it:string}[{cmd:,} {it:case}]{cmd:)} specifies the labels of the
new variables. By default, they show the formula used, such as
{it:"ln(price + 1)"}. {it:string} may include the following symbols:

{p2colset 13 18 22 2}{...}
{p2col :{cmd:@}}label of the original variable{p_end}
{p2col :{cmd:#}}{it:#} in {opt scale()} or {opt premultiply()}{p_end}
{p2col :{cmd:%}}10 to the power of {it:#} in {opt scale()}, or {it:#} in {opt preadd()}{p_end}
{p2colreset}{...}

{pmore}
{it:case} converts the label of the original variable to lowercase
({opt lower}), uppercase ({opt upper}), or proper case ({opt proper}). The rest
of {it:string} is not affected.

{phang}
{opt scale(numlist)} divides the squared terms by 10 to the power of {it:#},
which must be a positive integer. This is useful when the squares are too large.

{phang}
{opt premultiply(numlist)} multiplies the original variables by {it:#} before
taking the logarithm.

{phang}
{opt preadd(numlist)} adds {it:#} to the original variables before taking the
logarithm. This is useful when they have zero values. If combined with
{opt premultiply()}, multiplication comes first.

{pstd}
{opt scale()}, {opt premultiply()}, and {opt preadd()} can take as many numbers
as there are variables in {varlist}, in the same order. If there are fewer
numbers, the last one is also used for the remaining variables. A missing value
({cmd:.}) leaves the corresponding variable unadjusted.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang}{cmd:. sysuse auto, clear}{p_end}

{pstd}Square roots of several variables{p_end}
{phang}{cmd:. mutate sqrt price weight length}{p_end}

{pstd}Squares, with price divided by 10^3, and weight and length by 10^2{p_end}
{phang}{cmd:. mutate sq price trunk weight length, scale(3 . 2)}{p_end}

{pstd}Add 1 before taking the logarithm{p_end}
{phang}{cmd:. mutate ln price trunk, preadd(1)}{p_end}

{pstd}Use the original variable labels in lowercase{p_end}
{phang}{cmd:. mutate log price weight, label(Log of @, lower)}{p_end}

{pstd}Include the scale in the label{p_end}
{phang}{cmd:. mutate Sq price, scale(3) label(@ squared / %)}{p_end}


{marker author}{...}
{title:Author}

{pstd}
Gorkem Aksaray, Trinity College Dublin.{p_end}
{p 4}Email: {browse "mailto:aksarayg@tcd.ie":aksarayg@tcd.ie}{p_end}
{p 4}Personal Website: {browse "https://sites.google.com/site/gorkemak/":sites.google.com/site/gorkemak}{p_end}
{p 4}GitHub: {browse "https://github.com/gaksaray/":github.com/gaksaray}{p_end}
