# Translate a hyperplane arrangement to a new center

By default, the various hyperplane arrangements of musicMCT treat the
"white" perfectly even scale as their center. (It is the point where all
the hyperplanes of the MCT, white, and black arrangements intersect, and
although the Rothenberg arrangements do not pass through the scale by
definition, it is still a center of symmetry for them.) This function
let you construct hyperplane arrangements that have been shifted to
treat any other set as their center. (Details on why you might want this
to come.)

## Usage

``` r
make_offset_arrangement(set, arrangement = NULL, edo = 12)
```

## Arguments

- set:

  Numeric vector of pitch-classes in the set intended to be the center
  of the new arrangement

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

## Value

A matrix with the same shape as the ones that define the standard
arrangement of type `arrangement`

## See also

[`makearrangement()`](https://satbq.github.io/musicMCT/reference/makearrangement.md)
for modal color theory arrangements;
[`make_white_arrangement()`](https://satbq.github.io/musicMCT/reference/make_white_arrangement.md),
[`make_black_arrangement()`](https://satbq.github.io/musicMCT/reference/make_black_arrangement.md),
and
[`make_roth_arrangement()`](https://satbq.github.io/musicMCT/reference/make_roth_arrangement.md)
for other relevant arrangements.

## Examples

``` r
# When used for the sign vector with any central arrangement, the
# input `set` will have a sign vector of all 0s:
viennese_trichord <- c(0, 1, 6)
signvector(viennese_trichord, arrangement=make_offset_arrangement(viennese_trichord))
#> [1] 0 0 0

# Where does melodic minor lie in relation to major?
major <- c(0, 2, 4, 5, 7, 9, 11)
melmin <- c(0, 2, 3, 5, 7, 9, 11)
signvector(melmin, arrangement=make_offset_arrangement(major, arrangement="white"))
#>  [1]  0 -1  0  0  0  0 -1  0  0  0  0  1  1  1  1  0  0  0  0  0  0
```
