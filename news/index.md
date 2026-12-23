# Changelog

## MetaboCoreUtilsAdduct 1.13.3

- `citation("MetaboCoreUtilsAdduct")` lists the MSMICA and
  MetaboCoreUtils papers.

## MetaboCoreUtilsAdduct 1.13.2

- New package website with a guide, a table of all adducts and help
  pages.
- Help pages for the `adduct_definition` and `isotope_definition` data
  sets, and examples for all functions.

## MetaboCoreUtilsAdduct 1.13.1

- Correct the m/z of `2M-2H` and `2M-3H`, which was not divided by the
  charge. As `M-H` and `2M-2H` have the same m/z,
  [`adductForm()`](https://jamesjiadazhan.github.io/MetaboCoreUtilsAdduct/reference/adductForm.md)
  now reports both.

## MetaboCoreUtilsAdduct 1.13.0

- [`adductFormula()`](https://jamesjiadazhan.github.io/MetaboCoreUtilsAdduct/reference/adductFormula.md)
  supports negative adducts, which failed before.
- [`adductFormula()`](https://jamesjiadazhan.github.io/MetaboCoreUtilsAdduct/reference/adductFormula.md)
  names the result columns after the adducts.
- Correct the chemical formulas of 23 adducts, mostly missing solvent
  molecules.

## MetaboCoreUtilsAdduct 1.12.1

- The package only needs packages that ship with R. `dplyr` and `tidyr`
  no longer have to be loaded.
- Functions no longer create `adduct_definition` in the workspace.
