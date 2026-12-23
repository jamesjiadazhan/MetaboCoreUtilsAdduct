# Calculate mass-to-charge ratios from monoisotopic masses (wide format)

`mass2mz` calculates the mass-to-charge ratio from a monoisotopic mass
in the wide format.

## Usage

``` r
mass2mz(x, adduct = "M+H")
```

## Arguments

- x:

  A numeric vector of monoisotopic masses.

- adduct:

  A character string indicating the adduct. Default is "M+H". If
  multiple adducts are provided, they should be provided as a vector,
  like c("M+H", "M+Na").

## Value

A data frame with the column `mass` and one column per adduct with its
m/z.

## Examples

``` r
mass2mz(c(131.0946, 125.0147), c("M+H", "M+Na", "M-H"))
#>       mass      M+H     M+Na      M-H
#> 1 131.0946 132.1019 154.0838 130.0873
#> 2 125.0147 126.0220 148.0039 124.0074
```
