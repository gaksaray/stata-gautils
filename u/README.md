# uniqueby

`uniqueby` is a Stata module to report number of unique values by group. It displays and stores the number of unique values of a variable for each group specified in `by()` option.

For example,
```stata
sysuse auto
uniqueby mpg, by(foreign)
```
displays:
```
Number of unique values of mpg is 21
       17 unique values of mpg if foreign = 0 (Domestic)
       13 unique values of mpg if foreign = 1 (Foreign)
```
and saves:
```
scalars:
              r(r_by1) =  13
              r(N_by1) =  22
              r(r_by0) =  17
              r(N_by0) =  52
                  r(r) =  21
                  r(N) =  74
```
