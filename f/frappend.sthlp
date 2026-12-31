{smcl}
{* version 1.3.1  30dec2026  Gorkem Aksaray <aksarayg@tcd.ie>}{...}
{viewerjumpto "Syntax" "frappend##syntax"}{...}
{viewerjumpto "Description" "frappend##description"}{...}
{viewerjumpto "Options" "frappend##options"}{...}
{viewerjumpto "Examples" "frappend##examples"}{...}
{viewerjumpto "Acknowledgments" "frappend##acknowledgments"}{...}
{viewerjumpto "Author" "frappend##author"}{...}
{vieweralsosee "gautils" "help gautils"}{...}
{vieweralsosee "frapply" "help frapply"}{...}
{vieweralsosee "[D] append" "help append"}{...}
{vieweralsosee "[D] frames intro" "help frames intro"}{...}
{cmd:help frappend}{right: {browse "https://github.com/gaksaray/stata-gautils/"}}
{hline}

{title:Title}

{phang}
{bf:frappend} {hline 2} Append frame(s) onto current frame


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:frappend} {it:frame_list} [{cmd:,} {it:options}]

{synoptset 16 tabbed}{...}
{synopthdr}
{synoptline}
{synopt :{opt sort:preserve}}keep the sort order of the current frame{p_end}
{synopt :{opt force}}append string to numeric or numeric to string without error{p_end}
{synoptline}
{p2colreset}{...}

{pstd}
{cmd:frappend} requires Stata 16 or later.


{marker description}{...}
{title:Description}

{pstd}
{cmd:frappend} appends the frames in {it:frame_list} onto the current frame, in
the order they are listed. It is the equivalent of {helpb append} for frames. The
appended frames themselves remain unchanged.

{pstd}
If the current frame is also in {it:frame_list}, it is skipped.


{marker options}{...}
{title:Options}

{phang}
{opt sortpreserve} sorts the data again by the variables they were sorted by
before appending. By default, the appended observations are placed at the end and
the data are no longer marked as sorted.

{phang}
{opt force} allows a variable to be appended even if it is string in one frame and
numeric in the other. The appended values of that variable are then set to
missing. By default, {cmd:frappend} stops with an error in this case. If
{it:frame_list} has more than one frame, those listed before the mismatched one
will already have been appended.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang}{cmd:. clear all}{p_end}
{phang}{cmd:. frame create auto}{p_end}
{phang}{cmd:. frame auto: sysuse auto}{p_end}
{phang}{cmd:. frame create auto2}{p_end}
{phang}{cmd:. frame auto2: sysuse auto2}{p_end}

{pstd}Append two frames onto the current (empty) frame{p_end}
{phang}{cmd:. frappend auto auto2}{p_end}
{phang}{cmd:. count}{p_end}

{pstd}Append onto another frame{p_end}
{phang}{cmd:. frame auto: frappend auto2}{p_end}

{pstd}Keep the sort order{p_end}
{phang}{cmd:. sysuse auto, clear}{p_end}
{phang}{cmd:. sort price}{p_end}
{phang}{cmd:. frappend auto2, sortpreserve}{p_end}

{pstd}Append a string variable onto a numeric one{p_end}
{phang}{cmd:. frame auto2: tostring rep78, replace force}{p_end}
{phang}{cmd:. sysuse auto, clear}{p_end}
{phang}{cmd:. frappend auto2, force}{p_end}


{marker acknowledgments}{...}
{title:Acknowledgments}

{pstd}
{cmd:frappend} is inspired by {browse "https://www.statalist.org/forums/forum/general-stata-discussion/general/1505424-can-stata-16-frames-be-appended":this discussion on Statalist}.


{marker author}{...}
{title:Author}

{pstd}
Gorkem Aksaray, Trinity College Dublin.{p_end}
{p 4}Email: {browse "mailto:aksarayg@tcd.ie":aksarayg@tcd.ie}{p_end}
{p 4}Personal Website: {browse "https://sites.google.com/site/gorkemak/":sites.google.com/site/gorkemak}{p_end}
{p 4}GitHub: {browse "https://github.com/gaksaray/":github.com/gaksaray}{p_end}
