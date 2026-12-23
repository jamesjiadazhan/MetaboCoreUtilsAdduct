# Calculate monoisotopic masses from mass-to-charge ratios (long format)

`mz2mass_df` calculates the monoisotopic mass from a mass-to-charge
ratio in the long format.

## Usage

``` r
mz2mass_df(x, adduct = "M+H")
```

## Arguments

- x:

  A numeric vector of mass-to-charge ratios.

- adduct:

  A character string indicating the adduct. Default is "M+H". If
  multiple adducts are provided, they should be provided as a vector,
  like c("M+H", "M+Na").

## Value

A data frame with the mz, adduct, and adduct_mass.

## Examples

``` r
mz2mass_df(c(132.1019, 126.0220), c("M+H", "M+Na"))
#>         mz adduct adduct_mass
#> 1 132.1019    M+H    131.0946
#> 2 126.0220    M+H    125.0147
#> 3 132.1019   M+Na    109.1127
#> 4 126.0220   M+Na    103.0328
```
