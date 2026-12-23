# MetaboCoreUtilsAdduct

Convert between monoisotopic masses, chemical formulas and adduct m/z values for metabolomics data in R. The package covers 75 positive and negative adducts and only needs packages that ship with R.

## Installation

```r
install.packages("devtools") # if not installed already
devtools::install_github("jamesjiadazhan/MetaboCoreUtilsAdduct")
```

## Quick example

```r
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
|---|---|---|
| Masses | m/z for every adduct (wide table) | [`mass2mz()`](reference/mass2mz.html) |
| Pairs of mass and adduct | m/z for each pair (long table) | [`mass2mz_df()`](reference/mass2mz_df.html) |
| Chemical formulas | m/z for every adduct | [`formula2mz()`](reference/formula2mz.html) |
| m/z values | Masses (wide table) | [`mz2mass()`](reference/mz2mass.html) |
| m/z values | Masses (long table) | [`mz2mass_df()`](reference/mz2mass_df.html) |
| Mass and m/z | The matching adducts | [`adductForm()`](reference/adductForm.html) |
| Chemical formulas | Ion formulas | [`adductFormula()`](reference/adductFormula.html) |
| Chemical formulas | Monoisotopic masses | [`calculateMass()`](reference/calculateMass.html) |

## Citation

If you use MetaboCoreUtilsAdduct, please cite both papers:

1. Zhan J, Weinberg J, Crandall WJ, et al. MSMICA: computational metabolite identification in untargeted metabolomics by integrating MS, retention time, and biological evidence. *bioRxiv* 2026 (preprint). https://doi.org/10.64898/2026.08.15.744986
2. Rainer J, Vicini A, Salzer L, et al. A Modular and Expandable Ecosystem for Metabolomics Data Annotation in R. *Metabolites* 2022, 12, 173. https://doi.org/10.3390/metabo12020173

Run `citation("MetaboCoreUtilsAdduct")` in R for the full references and BibTeX entries.

## Learn more

- [Get started](articles/MetaboCoreUtilsAdduct.html): a walk through the main functions
- [Supported adducts](articles/adducts.html): names, formulas and masses of all adducts
- [Reference](reference/index.html): help pages of all functions

The chemical formula functions are adapted from [MetaboCoreUtils](https://github.com/rformassspectrometry/MetaboCoreUtils).
