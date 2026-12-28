# Create a Scala tuning file from a given scale

You mean you don't want to play around in R forever? This function lets
you export any scale you've defined in R as a .scl tuning file for use
in Scala or by any synth that can read .scl files.

A path for the location where you want to save the file must be
specified. If you want to save in your current working directory,
include `path=getwd()` in your function call.

In addition to saving the necessary tuning data, the function will
attempt to add as comments extra information that can be derived from
MCT functions, like the color number, degrees of freedom, number of
sign-vector zeroes, etc.

## Usage

``` r
writeSCL(
  x,
  path,
  filename,
  period = 2,
  arrangement = NULL,
  edo = 12,
  rounder = 10
)
```

## Arguments

- x:

  Numeric vector: the scale to export

- path:

  String specifying path where Scala file should be saved. No default
  and cannot be missing.

- filename:

  String (in quotation marks): what to name your Scala file. Defaults to
  using the name of `x` as the file name if you enter nothing.

- period:

  The frequency ratio at which your scale repeats; defaults to `2` which
  indicates an octave-repeating scale.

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

Invisible `NULL`

## Examples

``` r
neat_pentachord <- convert(c(0, 1, 4, 9, 11), 15, 12)
# \donttest{
writeSCL(neat_pentachord, path=tempdir(), "neat_pentachord.scl")
# }
```
