# Isotope definitions

Exact masses and natural abundances of the isotopes of each element.

## Format

A data frame with one row per isotope and the columns:

- element:

  Symbol of the element.

- isotope:

  Name of the isotope, e.g. `"H1"`.

- exact_mass:

  Exact mass of the isotope.

- rel_abundance:

  Natural abundance in percent.

## Examples

``` r
data(isotope_definition)
head(isotope_definition)
#>   element isotope exact_mass rel_abundance
#> 1       H      H1   1.007825     99.988500
#> 2       H      H2   2.014102      0.011500
#> 3      He     He3   3.016029      0.000137
#> 4      He     He4   4.002603     99.999863
#> 5      Li     Li6   6.015123      7.590000
#> 6      Li     Li7   7.016005     92.410000
```
