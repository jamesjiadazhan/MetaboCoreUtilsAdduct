# Calculate mass-to-charge ratios for pairs of mass and adduct

`mass2mz_df` calculates the mass-to-charge ratio for each pair of
monoisotopic mass and adduct and returns the result in the long format.

## Usage

``` r
mass2mz_df(mass, adduct = "M+H")
```

## Arguments

- mass:

  A numeric vector of monoisotopic masses.

- adduct:

  A character vector with the adduct of each mass. Default is "M+H".
  Unknown adducts give `NA`.

## Value

A data frame with the mass, adduct, and mz.

## Examples

``` r
mass2mz_df(c(131.0946, 125.0147), c("M+Na", "M+H"))
#>       mass adduct       mz
#> 1 131.0946   M+Na 154.0838
#> 2 125.0147    M+H 126.0220
```
