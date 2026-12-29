# Inflect one scale with features of another

Named after mathematician Jacques Tits, the Tits product is an operation
that combines two faces of a hyperplane arrangement to produce a third.
One way to think about the product is that it takes the
[`signvector()`](https://satbq.github.io/musicMCT/reference/signvector.md)
of the first element (the `base`) and replaces any `0` values in that
sign vector with the entries of the sign vector for the second element
(the `tint`). This has the effect of infusing some properties of the
`tint` into the `base` face. The result is always a face that is
adjacent to the `base`. Obviously, this operation is not commutative
(i.e. reversing the roles of `base` and `tint` will usually produce a
different result). The origin (i.e., the "white" scale of
[`edoo()`](https://satbq.github.io/musicMCT/reference/edoo.md)) acts as
an identity element (on the right and left) in the monoid defiend by
this product.

Another way to think of the product is in terms of the
[`coord_to_edo()`](https://satbq.github.io/musicMCT/reference/coord_to_edo.md)
representations of the two input scales. The product is whatever face of
the hyperplane arrangement you end up on if you add an infinitesimal
amount of `tint`'s vector to `base`'s vector.

For more details on the Tits product, see Section 1.4.2 of Aguiar and
Mahajan (2017, [doi:10.1090/surv/226](https://doi.org/10.1090/surv/226)
).

## Usage

``` r
tits_prod(base, tint, arrangement = NULL, edo = 12, rounder = 10)
```

## Arguments

- base:

  Numeric vector representing the scale on the left side of the product
  (i.e., the one guaranteed to be close to the output).

- tint:

  Numeric vector representing the scale on the right side of the product
  (i.e., the one that potentially contributes only a few small features
  to the result)

- arrangement:

  Specifies which hyperplane arrangement to consider. By default (or by
  explicitly entering "mct") it supplies the standard "Modal Color
  Theory" arrangements of
  [`getarrangement()`](https://satbq.github.io/musicMCT/reference/makearrangement.md),
  but can be set to strings "white," "black", "gray", "roth",
  "infrared", "pastel", "rosy", "infrared", "ultraviolet," or
  "anaglyph", giving the `arrangement`s of
  [`make_white_arrangement()`](https://satbq.github.io/musicMCT/reference/make_white_arrangement.md),
  [`make_black_arrangement()`](https://satbq.github.io/musicMCT/reference/make_black_arrangement.md),
  [`make_gray_arrangement()`](https://satbq.github.io/musicMCT/reference/make_black_arrangement.md),
  [`make_roth_arrangement()`](https://satbq.github.io/musicMCT/reference/make_roth_arrangement.md),
  [`make_infrared_arrangement()`](https://satbq.github.io/musicMCT/reference/make_infrared_arrangement.md),
  [`make_pastel_arrangement()`](https://satbq.github.io/musicMCT/reference/make_white_arrangement.md),
  [`make_rosy_arrangement()`](https://satbq.github.io/musicMCT/reference/make_roth_arrangement.md),
  [`make_infrared_arrangement()`](https://satbq.github.io/musicMCT/reference/make_infrared_arrangement.md),
  [`make_ultraviolet_arrangement()`](https://satbq.github.io/musicMCT/reference/make_ultraviolet_arrangement.md),
  or
  [`make_anaglyph_arrangement()`](https://satbq.github.io/musicMCT/reference/make_anaglyph_arrangement.md).
  For other arrangements, this parameter accepts explicit matrices.

- edo:

  Number of unit steps in an octave. Defaults to `12`.

- rounder:

  Numeric (expected integer), defaults to `10`: number of decimal places
  to round to when testing for equality.

## Value

Numeric vector representing the new scale

## Examples

``` r
# We can think of pairwise well-formed scales as the Tits product of two of the 
# well-formed scales that their step words equivocate to. For instance:
cmaj <- c(0, 2, 4, 5, 7, 9, 11)
wf_3L4S <- realize_stepword(c(2, 1, 1, 2, 1, 2, 1))
prod_ab <- tits_prod(cmaj, wf_3L4S)
prod_ba <- tits_prod(wf_3L4S, cmaj)

rbind(signvector(j(dia)), signvector(prod_ab), signvector(prod_ba))
#>      [,1] [,2] [,3] [,4] [,5] [,6] [,7] [,8] [,9] [,10] [,11] [,12] [,13] [,14]
#> [1,]    1    1    1    0   -1   -1    1    0   -1     1     0    -1    -1     0
#> [2,]    1    1    1    0   -1   -1    1    0   -1     1     0    -1    -1     0
#> [3,]    1    1    1    0   -1   -1    1    0   -1     1     0    -1    -1     0
#>      [,15] [,16] [,17] [,18] [,19] [,20] [,21] [,22] [,23] [,24] [,25] [,26]
#> [1,]    -1     1     1     0     1     1     1     1     0    -1     0    -1
#> [2,]    -1     1     1     0     1     1     1     1     0    -1     0    -1
#> [3,]    -1     1     1     0     1     1     1     1     0    -1     0    -1
#>      [,27] [,28] [,29] [,30] [,31] [,32] [,33] [,34] [,35] [,36] [,37] [,38]
#> [1,]    -1     1    -1     0     1    -1     0     1     1    -1     0     0
#> [2,]    -1     1    -1     0     1    -1     0     1     1    -1     0     0
#> [3,]    -1     1    -1     0     1    -1     0     1     1    -1     0     0
#>      [,39] [,40] [,41] [,42]
#> [1,]    -1    -1     0     1
#> [2,]    -1    -1     0     1
#> [3,]    -1    -1     0     1

# In the above example, the two input scales commute precisely because of the way
# PWF scales are defined. In general, the product is not commutative:
mmin <- c(0, 2, 3, 5, 7, 9, 11)

prod_Mm <- tits_prod(cmaj, mmin)
prod_mM <- tits_prod(mmin, cmaj)
rbind(signvector(prod_Mm), signvector(prod_mM))
#>      [,1] [,2] [,3] [,4] [,5] [,6] [,7] [,8] [,9] [,10] [,11] [,12] [,13] [,14]
#> [1,]    1    1    1    0   -1   -1    0   -1   -1     0     0    -1    -1     0
#> [2,]    1    1   -1    0   -1   -1    0   -1   -1     0     0    -1    -1     0
#>      [,15] [,16] [,17] [,18] [,19] [,20] [,21] [,22] [,23] [,24] [,25] [,26]
#> [1,]     0     1     1     1     1     1     1     1    -1    -1    -1    -1
#> [2,]     0     1     1     1     1     1     1    -1    -1    -1    -1    -1
#>      [,27] [,28] [,29] [,30] [,31] [,32] [,33] [,34] [,35] [,36] [,37] [,38]
#> [1,]    -1     1     0     1     1     0     1     1     1    -1     0     0
#> [2,]    -1     1     0     1     1     0     1     1     1    -1     0     0
#>      [,39] [,40] [,41] [,42]
#> [1,]     0     1     1     1
#> [2,]     0     1     1     1
```
