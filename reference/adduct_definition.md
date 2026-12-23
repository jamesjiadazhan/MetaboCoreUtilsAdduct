# Adduct definitions

Definitions of all adducts supported by the package. The m/z of an
adduct is `mass * mass_multi + mass_add`.

## Format

A data frame with one row per adduct and the columns:

- name:

  Name of the adduct, e.g. `"M+H"`.

- mass_multi:

  Number of molecules divided by the absolute charge.

- mass_add:

  Mass shift divided by the absolute charge.

- formula_add:

  Chemical formula that is added (`"C0"` for none).

- formula_sub:

  Chemical formula that is removed (`"C0"` for none).

- charge:

  Charge of the ion.

- positive:

  `TRUE` for positive and `FALSE` for negative ion mode.

## Examples

``` r
data(adduct_definition)
head(as.data.frame(adduct_definition))
#>             name mass_multi   mass_add formula_add formula_sub charge positive
#> 1 M+H-Hexose-H2O          1 -161.04555           H     C6H10O5      1     TRUE
#> 2      M+H-CH2O2          1  -44.99820           H       CH2O2      1     TRUE
#> 3        M+H-CO2          1  -42.98255           H         CO2      1     TRUE
#> 4       M+H-2H2O          1  -35.01385           H        H4O2      1     TRUE
#> 5      M+H-CH3OH          1  -31.01894           H       CH3OH      1     TRUE
#> 6         M+H-CO          1  -26.98764           H          CO      1     TRUE
```
