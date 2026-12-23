# Calculate monoisotopic masses from mass-to-charge ratios (wide format)

`mz2mass` calculates the monoisotopic mass from a mass-to-charge ratio
in the wide format.

## Usage

``` r
mz2mass(x, adduct = "M+H")
```

## Arguments

- x:

  A numeric vector of mass-to-charge ratios.

- adduct:

  A character string indicating the adduct. Default is "M+H". If
  multiple adducts are provided, they should be provided as a vector,
  like c("M+H", "M+Na").

## Value

A numeric matrix with one row per m/z and one column per adduct.

## Examples

``` r
mz2mass(c(132.1019, 126.0220), c("M+H", "M+Na"))
#>           M+H     M+Na
#> [1,] 131.0946 109.1127
#> [2,] 125.0147 103.0328
```
