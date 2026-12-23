# Calculate a table of adduct (ionic) formulas

`adductFormula` calculates the chemical formulas for the specified
adducts of provided chemical formulas.

## Usage

``` r
adductFormula(formulas, adduct = "M+H", standardize = TRUE)
```

## Arguments

- formulas:

  `character` with molecular formulas for which adduct formulas should
  be calculated.

- adduct:

  `character` with the name(s) of the adduct(s) to use, e.g. `"M+H"` or
  `c("M+H", "M+Na")`. See the `adduct_definition` data set
  (`data(adduct_definition)`) for all available adducts.

- standardize:

  `logical(1)` whether to standardize the molecular formulas to the Hill
  notation system before calculating their mass.

## Value

`character` matrix with *formula* rows and *adducts* columns (named
after the adducts, in the order of `adduct_definition`) containing all
ion formulas. In case an ion can't be generated (eg. \[M-NH3+H\]+ in a
molecule that doesn't have nitrogen), a NA is returned instead.

## Author

Roger Gine

## Examples

``` r

# Calculate the ion formulas of glucose with adducts M+H, M+Na and M+K
adductFormula("C6H12O6", c("M+H", "M+Na", "M+K"))
#>         M+H          M+Na           M+K          
#> C6H12O6 "[C6H13O6]+" "[C6H12O6Na]+" "[C6H12O6K]+"

# > "[C6H13O6]+" "[C6H12O6Na]+" "[C6H12O6K]+"

# Negative and multiply charged adducts
adductFormula("C6H12O6", c("M-H", "M-2H", "2M+FA-H"))
#>         M-2H          M-H          2M+FA-H       
#> C6H12O6 "[C6H10O6]2-" "[C6H11O6]-" "[C13H25O14]-"
```
