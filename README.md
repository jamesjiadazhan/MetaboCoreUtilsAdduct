# Metabolomics adduct mass (m/z) and monoisotopic mass calculator

**Website with guide, adduct table and help pages: https://jamesjiadazhan.github.io/MetaboCoreUtilsAdduct/**

`MetaboCoreUtilsAdduct` main functions:
- Calculate adduct m/z using monoisotopic mass and adduct type in a long or wide format.
- Calculate m/z to monoisotopic mass using m/z and adduct type.
- Calculate monoisotopic mass using chemical formula
- Calculate adduct chemical formula using adduct type and neutral chemical formula
- Infer adduct form  within the specified mass accuracy using monoisotopic mass and m/z

# Installation

The package can be installed with

```r
install.packages("devtools") #If you don't have "devtools" installed already
devtools::install_github("jamesjiadazhan/MetaboCoreUtilsAdduct") # Install the package from GitHub
```

The package is self-contained: it only uses packages that ship with R, so neither `MetaboCoreUtils` nor any other CRAN/Bioconductor package has to be installed or loaded.



## Currently supported adduct types:

### **Positive**
- #### Single charge (+1)
  - M+H
  - M+Na
  - M+2Na-H
  - M+K
  - M+H-H2O
  - M+H-2H2O
  - M+ACN+H
  - M+ACN+Na
  - M+ACN+NH4
  - M+ACN+K
  - 2M+ACN+H
  - M+FA+H
  - M+IsoProp+H
  - 2M+ACN+Na
  - M+H-Hexose-H2O
  - M+H-CH2O2
  - M+H-CO2
  - M+H-CH3OH
  - M+H-CO
  - M+H-NH3
  - 2M+H
  - 3M+H
  - M+Li
  - M+2Li-H
  - M+NH4
  - 2M+NH4
  - M+H+H2O
  - 2M+Na
  - M+CH3OH+H
  - 2M+K
  - M+2K-H
  - M+DMSO+H
  - M+2ACN+H
  - M+IsoProp+Na+H
- #### Double charge (+2)
  - M+2H    
  - M+H+NH4
  - M+H+Na
  - M+H+K
  - M+ACN+2H
  - M+2Na
  - M+2ACN+2H
  - M+3ACN+2H
- #### Triple charge (+3)
  - M+3H
  - M+2H+Na
  - M+H+2Na
  - M+3Na

### **Negative**
- #### Single charge (-1)
  - M-H-CH2O2
  - M-H-CO2
  - M-H-CH3OH
  - M-H-CO
  - M-H-H2O
  - M-H
  - 2M-H
  - 3M-H
  - M-H+H2O
  - M+Na-2H
  - M+Cl
  - M+K-2H
  - M+ACN-H
  - M+CHO2
  - 2M+CHO2
  - M+FA-H
  - 2M+FA-H
  - M+C2H3O2
  - 2M+C2H3O2
  - M+Hac-H
  - 2M+Hac-H
  - M-H+HCOONa
  - M-H+HCOOK
  - M+Br
  - M+TFA-H
- #### Double charge (-2)
  - M-2H
  - 2M-2H
- #### Triple charge (-3)
  - M-3H
  - 2M-3H

## Below are examples of the functions in the MetaboCoreUtilsAdduct package. Leucine and taurine are used in the examples
![image](https://github.com/jamesjiadazhan/MetaboCoreUtilsAdduct/assets/108076575/0cc99bee-8796-4361-8254-351648d2b72d)
![image](https://github.com/jamesjiadazhan/MetaboCoreUtilsAdduct/assets/108076575/8c15e33e-0bc3-41c0-94bc-8dd8bbf4d3a2)



### mass2mz_df(): calculate adduct m/z in the long format
Masses and adducts are used as pairs (no combinations are calculated), which works best for data frames. The result has the columns `mass`, `adduct` and `mz`. Unknown adducts give `NA`.

```r
masses <- c(131.0946, 125.0147)
adducts <- c("M+Na", "M+H")
mass2mz_df(masses, adducts)
```

```
      mass adduct       mz
1 131.0946   M+Na 154.0838
2 125.0147    M+H 126.0220
```

### mass2mz(): calculate adduct m/z in the wide format
Every mass is combined with every adduct, giving one column per adduct. Columns follow the order of `adduct_definition`, not the order in which the adducts were requested, and unknown adducts are ignored.

```r
masses <- c(131.0946, 125.0147)
adducts <- c("M+Na", "M+H", "M+2H", "M+H-H2O")
mass2mz(masses, adducts)
```

```
      mass  M+H-H2O      M+H     M+Na     M+2H
1 131.0946 114.0913 132.1019 154.0838 66.55458
2 125.0147 108.0114 126.0220 148.0039 63.51463
```

### mz2mass(): calculate monoisotopic mass from m/z in the wide format
```r
mz <- c(132.1019, 126.0220)
mz2mass(mz, c("M+H", "M+Na"))
```

```
          M+H     M+Na
[1,] 131.0946 109.1127
[2,] 125.0147 103.0328
```

### mz2mass_df(): calculate monoisotopic mass from m/z in the long format
Every m/z is combined with every adduct, giving one row per combination.

```r
mz <- c(132.1019, 126.0220)
mz2mass_df(mz, c("M+H", "M+Na"))
```

```
        mz adduct adduct_mass
1 132.1019    M+H    131.0946
2 126.0220    M+H    125.0147
3 132.1019   M+Na    109.1127
4 126.0220   M+Na    103.0328
```

### calculateMass(): calculate monoisotopic mass from a chemical formula
```r
formulas <- c("C6H13NO2", "C2H7NO3S")
calculateMass(formulas)
```

```
C6H13NO2 C2H7NO3S 
131.0946 125.0147
```

### formula2mz(): calculate m/z from a chemical formula and adduct type
```r
formulas <- c("C6H13NO2", "C2H7NO3S")
formula2mz(formulas, c("M+H", "M-H"))
```

```
             mass      M+H      M-H
C6H13NO2 131.0946 132.1019 130.0874
C2H7NO3S 125.0147 126.0219 124.0074
```

### adductFormula(): get the chemical formula of an adduct
Returns a matrix with one row per formula and one column per adduct, named after the adduct. Positive, negative, multiply charged and multimer adducts are supported. `NA` is returned if an ion cannot be formed, such as the loss of NH3 from a molecule without nitrogen. This helps to distinguish neutral monoisotopic masses from "adduct monoisotopic masses" (M+ vs. M+H).

```r
formulas <- c("C6H13NO2", "C2H7NO3S")
adductFormula(formulas, c("M+H", "M+ACN+H", "M-H", "M-2H"))
```

```
         M+H           M+ACN+H         M-2H           M-H          
C6H13NO2 "[C6H14NO2]+" "[C8H17N2O2]+"  "[C6H11NO2]2-" "[C6H12NO2]-"
C2H7NO3S "[C2H8NO3S]+" "[C4H11N2O3S]+" "[C2H5NO3S]2-" "[C2H6NO3S]-"
```

### adductForm(): find the adducts that explain a monoisotopic mass and m/z
This is useful when a result table reports only the m/z of a metabolite and not its adduct. `ion_mode` is `"positive"` or `"negative"`, and `mass_accuracy` is the tolerance in ppm. Pairs without a matching adduct are not returned. `M-H` and `2M-2H` have the same m/z, so both are reported for the same peak.

```r
metabolites <- data.frame(
    name = c("Leucine", "Taurine"),
    mass = c(131.0946, 125.0147),
    mz = c(154.0838, 126.0220)
)
res <- adductForm(metabolites$mass, metabolites$mz, ion_mode = "positive", mass_accuracy = 10)

# add the result to the original table
merge(metabolites, res[, c("mass", "mz", "adduct", "ppm_error")], by = c("mass", "mz"))
```

```
      mass       mz    name adduct ppm_error
1 125.0147 126.0220 Taurine    M+H 0.1904429
2 131.0946 154.0838 Leucine   M+Na 0.1297995
```

### Working with chemical formulas
```r
standardizeFormula("O6C6H12")
countElements("C6H12O6")
pasteElements(c(C = 6, H = 12, O = 6))
addElements("C6H12O6", "Na")
subtractElements("C6H12O6", "H2O")
multiplyElements("H2O", 3)
containsElements("C6H12O6", "H2O")
```

```
  O6C6H12 
"C6H12O6" 
$C6H12O6
 C  H  O 
 6 12  6 

[1] "C6H12O6"
[1] "C6H12O6Na"
[1] "C6H10O5"
[1] "H6O3"
[1] TRUE
```

### Adduct definitions
All adducts are stored in the `adduct_definition` table:

```r
data(adduct_definition)
head(as.data.frame(adduct_definition))
```

```
            name mass_multi   mass_add formula_add formula_sub charge positive
1 M+H-Hexose-H2O          1 -161.04555           H     C6H10O5      1     TRUE
2      M+H-CH2O2          1  -44.99820           H       CH2O2      1     TRUE
3        M+H-CO2          1  -42.98255           H         CO2      1     TRUE
4       M+H-2H2O          1  -35.01385           H        H4O2      1     TRUE
5      M+H-CH3OH          1  -31.01894           H       CH3OH      1     TRUE
6         M+H-CO          1  -26.98764           H          CO      1     TRUE
```

## Citation

If you use MetaboCoreUtilsAdduct, please cite both papers:

1. Zhan J, Weinberg J, Crandall WJ, et al. MSMICA: computational metabolite identification in untargeted metabolomics by integrating MS, retention time, and biological evidence. *bioRxiv* 2026 (preprint). https://doi.org/10.64898/2026.08.15.744986
2. Rainer J, Vicini A, Salzer L, et al. A Modular and Expandable Ecosystem for Metabolomics Data Annotation in R. *Metabolites* 2022, 12, 173. https://doi.org/10.3390/metabo12020173

Run `citation("MetaboCoreUtilsAdduct")` in R for the full references and BibTeX entries.

## Previous version

Version 1.12.0, from before the package became self-contained, is kept in the [`archive/v1.12.0`](https://github.com/jamesjiadazhan/MetaboCoreUtilsAdduct/tree/archive/v1.12.0) branch. It needs `dplyr` and `tidyr` to be installed and loaded, and its `Imports` (`MsCoreUtils`, `BiocParallel`) to be installed:

```r
devtools::install_github("jamesjiadazhan/MetaboCoreUtilsAdduct", ref = "archive/v1.12.0")
```

References:
- https://fiehnlab.ucdavis.edu/staff/kind/metabolomics/ms-adduct-calculator/
- https://github.com/rformassspectrometry/MetaboCoreUtils
