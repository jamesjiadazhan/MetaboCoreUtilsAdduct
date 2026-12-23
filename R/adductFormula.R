#' @title Calculate a table of adduct (ionic) formulas
#'
#' @description
#'
#' `adductFormula` calculates the chemical formulas for the specified adducts
#' of provided chemical formulas.
#'
#' @param formulas `character` with molecular formulas for which adduct
#'     formulas should be calculated.
#'
#' @param adduct `character` with the name(s) of the adduct(s) to use, e.g.
#'   `"M+H"` or `c("M+H", "M+Na")`. See the `adduct_definition` data set
#'   (`data(adduct_definition)`) for all available adducts.
#'
#' @param standardize `logical(1)` whether to standardize the molecular formulas
#'   to the Hill notation system before calculating their mass.
#'
#' @return `character` matrix with *formula* rows and *adducts* columns (named
#'   after the adducts, in the order of `adduct_definition`)
#'   containing all ion formulas. In case an ion can't be generated (eg.
#'   \[M-NH3+H\]+ in a molecule that doesn't have nitrogen), a NA is returned
#'   instead.
#'
#' @author Roger Gine
#'
#' @examples
#'
#' # Calculate the ion formulas of glucose with adducts M+H, M+Na and M+K
#' adductFormula("C6H12O6", c("M+H", "M+Na", "M+K"))
#'
#' # > "[C6H13O6]+" "[C6H12O6Na]+" "[C6H12O6K]+"
#'
#' # Negative and multiply charged adducts
#' adductFormula("C6H12O6", c("M-H", "M-2H", "2M+FA-H"))
#'
#' @export
adductFormula <- function(formulas, adduct = "M+H", standardize = TRUE) {
    adduct <- .select_adducts(adduct)
    if (nrow(adduct) == 0) stop("No valid adducts")

    if (standardize) {
        formulas <- unlist(lapply(formulas, standardizeFormula))
        formulas <- formulas[!is.na(formulas) & formulas != ""]
        if (length(formulas) == 0) stop("No valid formulas")
    }

    # number of molecules in the ion, e.g. 2 for "2M+H" and 1 for "M+H"
    n_mol <- sub("^([0-9]*)M.*$", "\\1", adduct$name)
    n_mol <- as.integer(ifelse(n_mol == "", "1", n_mol))

    # charge suffix, e.g. "+", "2+", "-" or "3-"
    charge <- abs(adduct$charge)
    suffix <- paste0(ifelse(charge == 1, "", charge),
                     ifelse(adduct$positive, "+", "-"))

    ion_formula <- function(formula, i) {
        if (n_mol[i] != 1)
            formula <- multiplyElements(formula, n_mol[i])
        if (adduct$formula_add[i] != "C0")
            formula <- addElements(formula, adduct$formula_add[i])
        if (adduct$formula_sub[i] != "C0")
            formula <- subtractElements(formula, adduct$formula_sub[i])
        if (is.na(formula)) return(NA_character_)
        paste0("[", formula, "]", suffix[i])
    }

    res <- matrix(NA_character_, nrow = length(formulas), ncol = nrow(adduct),
                  dimnames = list(unname(formulas), adduct$name))
    for (r in seq_along(formulas))
        for (i in seq_len(nrow(adduct)))
            res[r, i] <- ion_formula(formulas[[r]], i)
    res
}
