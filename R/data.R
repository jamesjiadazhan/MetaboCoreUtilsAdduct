#' Adduct definitions
#'
#' Definitions of all adducts supported by the package. The m/z of an adduct is
#' `mass * mass_multi + mass_add`.
#'
#' @format A data frame with one row per adduct and the columns:
#' \describe{
#'   \item{name}{Name of the adduct, e.g. `"M+H"`.}
#'   \item{mass_multi}{Number of molecules divided by the absolute charge.}
#'   \item{mass_add}{Mass shift divided by the absolute charge.}
#'   \item{formula_add}{Chemical formula that is added (`"C0"` for none).}
#'   \item{formula_sub}{Chemical formula that is removed (`"C0"` for none).}
#'   \item{charge}{Charge of the ion.}
#'   \item{positive}{`TRUE` for positive and `FALSE` for negative ion mode.}
#' }
#' @examples
#' data(adduct_definition)
#' head(as.data.frame(adduct_definition))
#' @keywords datasets
#' @name adduct_definition
#' @docType data
NULL

#' Isotope definitions
#'
#' Exact masses and natural abundances of the isotopes of each element.
#'
#' @format A data frame with one row per isotope and the columns:
#' \describe{
#'   \item{element}{Symbol of the element.}
#'   \item{isotope}{Name of the isotope, e.g. `"H1"`.}
#'   \item{exact_mass}{Exact mass of the isotope.}
#'   \item{rel_abundance}{Natural abundance in percent.}
#' }
#' @examples
#' data(isotope_definition)
#' head(isotope_definition)
#' @keywords datasets
#' @name isotope_definition
#' @docType data
NULL
