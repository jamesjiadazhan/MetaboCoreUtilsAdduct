# Determine the adduct forms

This function determines the adduct forms given the provided
monoisotopic masses and m/z.

## Usage

``` r
adductForm(mass, mz, ion_mode = "positive", mass_accuracy = 10)
```

## Arguments

- mass:

  A numeric vector of monoisotopic masses.

- mz:

  A numeric vector of m/z values.

- ion_mode:

  A character string indicating the ion mode. Default is "positive".

- mass_accuracy:

  A numeric value indicating the mass accuracy in ppm. Default is 10.

## Value

A data frame with one row per match, with the mass, m/z, adduct, adduct
definition, calculated m/z and ppm error.

## Examples

``` r
adductForm(131.0946, 154.0838, ion_mode = "positive", mass_accuracy = 10)
#> # A tibble: 1 × 11
#>    mass    mz adduct mass_multi mass_add formula_add formula_sub charge positive
#>   <dbl> <dbl> <chr>       <dbl>    <dbl> <chr>       <chr>        <dbl> <lgl>   
#> 1  131.  154. M+Na            1     23.0 Na          C0               1 TRUE    
#> # ℹ 2 more variables: mz_calculation <dbl>, ppm_error <dbl>
```
