# Get started with MetaboCoreUtilsAdduct

This guide uses leucine (C6H13NO2, 131.0946) and taurine (C2H7NO3S,
125.0147) to show the main functions.

``` r

library(MetaboCoreUtilsAdduct)

masses <- c(131.0946, 125.0147)
formulas <- c("C6H13NO2", "C2H7NO3S")
```

Adducts are written without brackets or charge, for example `"M+H"` or
`"M-H"`. See [Supported
adducts](https://jamesjiadazhan.github.io/MetaboCoreUtilsAdduct/articles/adducts.md)
for all names.

## From mass to m/z

[`mass2mz()`](https://jamesjiadazhan.github.io/MetaboCoreUtilsAdduct/reference/mass2mz.md)
combines every mass with every adduct. Columns follow the order of the
adduct table, not the order of your request, and unknown adducts are
ignored.

``` r

mass2mz(masses, c("M+H", "M+Na", "M+2H"))
```

    ##       mass      M+H     M+Na     M+2H
    ## 1 131.0946 132.1019 154.0838 66.55458
    ## 2 125.0147 126.0220 148.0039 63.51463

[`mass2mz_df()`](https://jamesjiadazhan.github.io/MetaboCoreUtilsAdduct/reference/mass2mz_df.md)
uses masses and adducts as pairs, so it fits columns of a data frame.
Unknown adducts give `NA`.

``` r

mass2mz_df(masses, c("M+Na", "M+H"))
```

    ##       mass adduct       mz
    ## 1 131.0946   M+Na 154.0838
    ## 2 125.0147    M+H 126.0220

If you have formulas instead of masses, use
[`formula2mz()`](https://jamesjiadazhan.github.io/MetaboCoreUtilsAdduct/reference/formula2mz.md).

``` r

formula2mz(formulas, c("M+H", "M-H"))
```

    ##              mass      M+H      M-H
    ## C6H13NO2 131.0946 132.1019 130.0874
    ## C2H7NO3S 125.0147 126.0219 124.0074

## From m/z to mass

``` r

mz <- c(132.1019, 126.0220)
mz2mass(mz, c("M+H", "M+Na"))
```

    ##           M+H     M+Na
    ## [1,] 131.0946 109.1127
    ## [2,] 125.0147 103.0328

``` r

mz2mass_df(mz, c("M+H", "M+Na"))
```

    ##         mz adduct adduct_mass
    ## 1 132.1019    M+H    131.0946
    ## 2 126.0220    M+H    125.0147
    ## 3 132.1019   M+Na    109.1127
    ## 4 126.0220   M+Na    103.0328

## Find the adduct of a known metabolite

[`adductForm()`](https://jamesjiadazhan.github.io/MetaboCoreUtilsAdduct/reference/adductForm.md)
returns every adduct that explains a mass and m/z within a tolerance in
ppm. Pairs without a match are not returned.

``` r

metabolites <- data.frame(
    name = c("Leucine", "Taurine"),
    mass = masses,
    mz = c(154.0838, 126.0220)
)
res <- adductForm(metabolites$mass, metabolites$mz,
                  ion_mode = "positive", mass_accuracy = 10)
merge(metabolites, res[, c("mass", "mz", "adduct", "ppm_error")],
      by = c("mass", "mz"))
```

    ##       mass       mz    name adduct ppm_error
    ## 1 125.0147 126.0220 Taurine    M+H 0.1904429
    ## 2 131.0946 154.0838 Leucine   M+Na 0.1297995

In negative mode, `M-H` and `2M-2H` have the same m/z, so both are
reported for the same peak.

``` r

as.data.frame(adductForm(131.0946, 130.0873, ion_mode = "negative"))[, c("adduct", "mz_calculation", "ppm_error")]
```

    ##   adduct mz_calculation ppm_error
    ## 1  2M-2H       130.0873 0.1844915
    ## 2    M-H       130.0873 0.1844915

## Get the formula of an adduct

`NA` means that the ion cannot be formed, such as the loss of CO2 from a
molecule with fewer than two oxygens.

``` r

adductFormula(formulas, c("M+H", "M+ACN+H", "M-H", "M-2H"))
```

    ##          M+H           M+ACN+H         M-2H           M-H          
    ## C6H13NO2 "[C6H14NO2]+" "[C8H17N2O2]+"  "[C6H11NO2]2-" "[C6H12NO2]-"
    ## C2H7NO3S "[C2H8NO3S]+" "[C4H11N2O3S]+" "[C2H5NO3S]2-" "[C2H6NO3S]-"

``` r

adductFormula("CH4O", "M+H-CO2")
```

    ##      M+H-CO2
    ## CH4O NA

## Work with chemical formulas

``` r

calculateMass(formulas)
```

    ## C6H13NO2 C2H7NO3S 
    ## 131.0946 125.0147

``` r

countElements("C6H12O6")
```

    ## $C6H12O6
    ##  C  H  O 
    ##  6 12  6

``` r

addElements("C6H12O6", "Na")
```

    ## [1] "C6H12O6Na"

``` r

subtractElements("C6H12O6", "H2O")
```

    ## [1] "C6H10O5"

``` r

multiplyElements("H2O", 3)
```

    ## [1] "H6O3"

``` r

containsElements("C6H12O6", "H2O")
```

    ## [1] TRUE

Heavy isotopes are written in brackets:

``` r

calculateMass("[13C3]C3H12O6")
```

    ## [13C3]C3H12O6 
    ##      183.0735
