{smcl}
{viewerjumpto "Modules" "gautils##modules"}{...}
{viewerjumpto "Author" "gautils##author"}{...}
{cmd:help gautils}{right: {browse "https://github.com/gaksaray/stata-gautils/"}}
{hline}

{title:Title}

{pstd}{cmd:gautils} {hline 2} A collection of Stata modules

{pstd}{stata `"net install gautils, from("https://raw.githubusercontent.com/gaksaray/stata-gautils/master") replace"':Click to install {bf:gautils}}


{marker modules}{...}
{title:Modules}

{phang}
{help capdrop}: module to drop a list of variables without an error

{phang}
{help clearlab}: module to clear all labels and notes

{phang}
{help compfmt}: module to compress display formats

{phang}
{stata which dcolmat:dcolmat}: module to return maximum number of integer digits of numeric matrices

{phang}
{stata which dcols:dcols}: module to return dcolumn and %fmt formatting from matrices in stored estimates

{phang}
{help dichotomize}: module to dichotomize a numeric variable

{phang}
{help dummify}: module to create indicator variables with automatic labels

{phang}
{help eps2pdf}: module to convert EPS files to PDF files

{phang}
{help erefcat}: module to move $refcat into and out of estimation results

{phang}
{stata which estadd_distinct:estadd_distinct}: module to add estout scalar for the number of distinct values

{phang}
{stata which estcorr:estcorr}: module to post correlations in sequential manner

{phang}
{help fragtextab}: module to fragmentize a LaTeX table

{phang}
{stata which frappend:frappend}: module to append frame(s) onto current frame

{phang}
{help frapply}: module to nondestructively apply command(s) to a frame

{phang}
{stata which frmerge:frmerge}: module to merge a target frame with current frame

{phang}
{stata which frput:frput}: module to put subset of current frame into another frame

{phang}
{help grpvars}: module to create and manage variable groups

{phang}
{stata which hspace:hspace}: module to add LaTeX horizontal spaces to variable and value labels

{phang}
{stata which labado:labado}: module to save variable labels as an ado program

{phang}
{help maxvarlen}: module to calculate maximum character length of list of variables

{phang}
{stata which mutate:mutate}: module to add new variables that are functions of existing variables

{phang}
{help parsefile}: module to parse the path, file name, and extension from the using modifier

{phang}
{help purge}: module to purge (reduce) Stata memory while preserving the dataset

{phang}
{stata which regpred:regpred}: module to save predicted values of an estimation model

{phang}
{help reshape2l}: module to quickly convert data from wide to long form

{phang}
{help stpiece2}: module to estimate piecewise-constant exponential model

{phang}
{help styletextab}: module to restyle LaTeX tables exported by the collect suite of commands

{phang}
{help svlog}: module to save logs to /logs/ folder with time and date stamp

{phang}
{help uniqueby}: module to report number of unique values by group


{marker author}{...}
{title:Author}

{pstd}
Gorkem Aksaray, Trinity College Dublin.{p_end}
{p 4}Email: {browse "mailto:aksarayg@tcd.ie":aksarayg@tcd.ie}{p_end}
{p 4}Personal Website: {browse "https://sites.google.com/site/gorkemak/":sites.google.com/site/gorkemak}{p_end}
{p 4}GitHub: {browse "https://github.com/gaksaray/":github.com/gaksaray}{p_end}
