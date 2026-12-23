# MetaboCoreUtilsAdduct

Convert between monoisotopic masses, chemical formulas and adduct m/z
values for metabolomics data in R. The package covers 75 positive and
negative adducts and only needs packages that ship with R.

## Installation

``` r

install.packages("devtools") # if not installed already
devtools::install_github("jamesjiadazhan/MetaboCoreUtilsAdduct")
```

## Quick example

``` r

library(MetaboCoreUtilsAdduct)

# m/z of leucine as two adducts
mass2mz(131.0946, c("M+H", "M+Na"))

# which adduct explains this m/z?
adductForm(mass = 131.0946, mz = 154.0838, ion_mode = "positive")

# chemical formula of an adduct
adductFormula("C6H13NO2", "M-H")
```

## Which function do I need?

| I have | I want | Function |
|----|----|----|
| Masses | m/z for every adduct (wide table) | [`mass2mz()`](https://jamesjiadazhan.github.io/MetaboCoreUtilsAdduct/reference/mass2mz.md) |
| Pairs of mass and adduct | m/z for each pair (long table) | [`mass2mz_df()`](https://jamesjiadazhan.github.io/MetaboCoreUtilsAdduct/reference/mass2mz_df.md) |
| Chemical formulas | m/z for every adduct | [`formula2mz()`](https://jamesjiadazhan.github.io/MetaboCoreUtilsAdduct/reference/formula2mz.md) |
| m/z values | Masses (wide table) | [`mz2mass()`](https://jamesjiadazhan.github.io/MetaboCoreUtilsAdduct/reference/mz2mass.md) |
| m/z values | Masses (long table) | [`mz2mass_df()`](https://jamesjiadazhan.github.io/MetaboCoreUtilsAdduct/reference/mz2mass_df.md) |
| Mass and m/z | The matching adducts | [`adductForm()`](https://jamesjiadazhan.github.io/MetaboCoreUtilsAdduct/reference/adductForm.md) |
| Chemical formulas | Ion formulas | [`adductFormula()`](https://jamesjiadazhan.github.io/MetaboCoreUtilsAdduct/reference/adductFormula.md) |
| Chemical formulas | Monoisotopic masses | [`calculateMass()`](https://jamesjiadazhan.github.io/MetaboCoreUtilsAdduct/reference/calculateMass.md) |

## Citation

If you use MetaboCoreUtilsAdduct, please cite both papers:

1.  Zhan J, Weinberg J, Crandall WJ, et al. MSMICA: computational
    metabolite identification in untargeted metabolomics by integrating
    MS, retention time, and biological evidence. *bioRxiv* 2026
    (preprint). <https://doi.org/10.64898/2026.08.15.744986>
2.  Rainer J, Vicini A, Salzer L, et al. A Modular and Expandable
    Ecosystem for Metabolomics Data Annotation in R. *Metabolites* 2022,
    12, 173. <https://doi.org/10.3390/metabo12020173>

Run `citation("MetaboCoreUtilsAdduct")` in R for the full references and
BibTeX entries.

## Learn more

- [Get
  started](https://jamesjiadazhan.github.io/MetaboCoreUtilsAdduct/articles/MetaboCoreUtilsAdduct.md):
  a walk through the main functions
- [Supported
  adducts](https://jamesjiadazhan.github.io/MetaboCoreUtilsAdduct/articles/adducts.md):
  names, formulas and masses of all adducts
- [Reference](https://jamesjiadazhan.github.io/MetaboCoreUtilsAdduct/reference/index.md):
  help pages of all functions

The chemical formula functions are adapted from
[MetaboCoreUtils](https://github.com/rformassspectrometry/MetaboCoreUtils).
