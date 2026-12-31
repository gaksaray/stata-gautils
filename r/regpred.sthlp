{smcl}
{* version 1.3.1  30dec2026  Gorkem Aksaray <aksarayg@tcd.ie>}{...}
{viewerjumpto "Syntax" "regpred##syntax"}{...}
{viewerjumpto "Description" "regpred##description"}{...}
{viewerjumpto "Options" "regpred##options"}{...}
{viewerjumpto "Examples" "regpred##examples"}{...}
{viewerjumpto "Author" "regpred##author"}{...}
{vieweralsosee "gautils" "help gautils"}{...}
{vieweralsosee "[R] predict" "help predict"}{...}
{vieweralsosee "[R] margins" "help margins"}{...}
{cmd:help regpred}{right: {browse "https://github.com/gaksaray/stata-gautils/"}}
{hline}

{title:Title}

{phang}
{bf:regpred} {hline 2} Save predicted values of an estimation model


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
[{cmd:by} {varlist}{cmd::}]
{cmd:regpred}{cmd:,}
{opt command(command)}
{opth gen:erate(newvar)}
[{it:options}]

{synoptset 22 tabbed}{...}
{synopthdr}
{synoptline}
{p2coldent :* {opt command(command)}}estimation command{p_end}
{p2coldent :* {opth gen:erate(newvar)}}variable to save the predicted values in{p_end}
{synopt :{cmd:at(}{it:atspec}{cmd:)}}calculate predictions at the specified value of a variable; can be repeated{p_end}
{synopt :{it:predict_options}}options of {helpb predict} after the estimation command{p_end}
{synoptline}
{p2colreset}{...}
{p 4 6 2}
* {opt command()} and {opt generate()} are required.{p_end}
{p 4 6 2}
{it:atspec} is {varname} {cmd:=}{it:{help exp}} {ifin}.{p_end}
{p 4 6 2}
{cmd:by} is allowed; see {manhelp by D}.{p_end}

{pstd}
{cmd:regpred} requires Stata 16 or later.


{marker description}{...}
{title:Description}

{pstd}
{cmd:regpred} runs an estimation command and saves its predicted values in a new
variable. Predicted values are missing for observations that are not in the
estimation sample.

{pstd}
With the {cmd:by} prefix, the model is estimated separately for each group, so
that each group has its own coefficients in calculating the predicted values.
Groups with no or insufficient observations are skipped.


{marker options}{...}
{title:Options}

{phang}
{opt command(command)} specifies the estimation command, including any {cmd:if} or
{cmd:in} qualifiers and options.

{phang}
{opth generate(newvar)} specifies the name of the new variable.

{phang}
{cmd:at(}{it:varname} {cmd:=}{it:exp} [{it:if}] [{it:in}]{cmd:)} replaces the values
of a numeric variable after the estimation and before calculating the predicted
values. It doesn't change the variable in the data. To specify values for more than
one variable, repeat the option.

{phang}
{it:predict_options} are passed on to {helpb predict}. This can be used to save, for
example, residuals, or the linear prediction instead of the probability after
{helpb logit}. If not specified, the default statistic of the estimation command is
saved.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang}{cmd:. sysuse auto, clear}{p_end}

{pstd}Predicted values of a regression{p_end}
{phang}{cmd:. regpred, command(reg price rep78 headroom if trunk > 10, robust) gen(yhat)}{p_end}

{pstd}Separate regressions by group, with predictions at a specified value{p_end}
{phang}{cmd:. bysort foreign: regpred, command(reg price rep78 headroom, robust) gen(yhat_by) at(headroom = 5)}{p_end}

{pstd}Predictions at specified values of two variables{p_end}
{phang}{cmd:. regpred, command(reg price mpg weight) gen(yhat_at) at(mpg = 20) at(weight = 3000)}{p_end}

{pstd}Residuals instead of predicted values{p_end}
{phang}{cmd:. regpred, command(reg price mpg weight) gen(res) residuals}{p_end}

{pstd}Linear prediction instead of probability after logit{p_end}
{phang}{cmd:. regpred, command(logit foreign mpg weight) gen(xb) xb}{p_end}


{marker author}{...}
{title:Author}

{pstd}
Gorkem Aksaray, Trinity College Dublin.{p_end}
{p 4}Email: {browse "mailto:aksarayg@tcd.ie":aksarayg@tcd.ie}{p_end}
{p 4}Personal Website: {browse "https://sites.google.com/site/gorkemak/":sites.google.com/site/gorkemak}{p_end}
{p 4}GitHub: {browse "https://github.com/gaksaray/":github.com/gaksaray}{p_end}
