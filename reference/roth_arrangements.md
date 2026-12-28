# Hyperplane arrangements for Rothenberg arrangements

The data file `roth_arrangements` represents the Rothenberg hyperplane
arrangements that
[`make_roth_arrangement()`](https://satbq.github.io/musicMCT/reference/make_roth_arrangement.md)
generates. Just like the file `arrangements`, for large computations
it's faster simply to call on precalculated data rather than to run
[`make_roth_arrangement()`](https://satbq.github.io/musicMCT/reference/make_roth_arrangement.md)
many thousands of times. Thus the object `roth_arrangements` saves the
matrices for scales of cardinality 1-24, to be called upon by
[`get_roth_arrangement()`](https://satbq.github.io/musicMCT/reference/make_roth_arrangement.md).

## Usage

``` r
roth_arrangements
```

## Format

`roth_arrangements` A list with 24 entries. The nth entry of the list
gives the defining matrix for n-note scales. Each matrix itself is an m
by (n+1) matrix, where m is the number of hyperplanes in the relevant
Rothenberg arrangement. (The value of m is given by the expression
\\\frac{1}{6}n^4 - \frac{5}{8}n^3 + \frac{11}{6}n^2 - \frac{5}{2}n\\
when n is even and by \\\frac{1}{6}n^4 - \frac{5}{8}n^3 +
\frac{11}{6}n^2 - \frac{19}{8}n\\ when n is odd.) The last column of the
matrix contains constants that translate the hyperplane away from the
origin.

## Source

The data in `roth_arrangements` can be recreated with the command
`sapply(1:24, make_roth_arrangement)`.
