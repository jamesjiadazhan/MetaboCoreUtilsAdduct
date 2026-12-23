# Calculate mass-to-charge ratios from chemical formulas

`formula2mz` calculates the m/z values from a list of molecular formulas
and adduct definitions.

## Usage

``` r
formula2mz(formula, adduct = "M+H", standardize = TRUE)
```

## Arguments

- formula:

  `character` with one or more valid molecular formulas for which their
  adduct m/z shall be calculated.

- adduct:

  A character string indicating the adduct. Default is "M+H". If
  multiple adducts are provided, they should be provided as a vector,
  like c("M+H", "M+Na").

- standardize:

  `logical` whether to standardize the molecular formulas to the Hill
  notation system before calculating their mass.

## Value

A data frame with one row per element in `formula`, a column `mass` with
the monoisotopic mass and one column per adduct (named after the adduct)
with the m/z of `formula` for that adduct.

## Author

Roger Gine

## Examples

``` r
## Calculate m/z values of adducts of a list of formulas
formulas <- c("C6H12O6", "C9H11NO3", "C16H13ClN2O")
ads <- c("M+H", "M+Na", "2M+H")
formula2mz(formulas, ads)
#>                 mass      M+H     2M+H     M+Na
#> C6H12O6     180.0634 181.0707 361.1341 203.0526
#> C9H11NO3    181.0739 182.0812 363.1551 204.0631
#> C16H13N2OCl 284.0716 285.0789 569.1506 307.0609

## Use standardize = FALSE to keep formula unaltered
formula2mz("H12C6O6")
#>             mass      M+H
#> C6H12O6 180.0634 181.0707
formula2mz("H12C6O6", standardize = FALSE)
#>             mass      M+H
#> H12C6O6 180.0634 181.0707
```
