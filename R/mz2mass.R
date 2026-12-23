#' @title Calculate monoisotopic masses from mass-to-charge ratios (wide format)
#'
#' @description
#'
#' `mz2mass` calculates the monoisotopic mass from a mass-to-charge ratio in the wide format.
#'
#' @param x A numeric vector of mass-to-charge ratios.
#' @param adduct A character string indicating the adduct. Default is "M+H". If multiple adducts are provided, they should be provided as a vector, like c("M+H", "M+Na").
#'
#' @return A numeric matrix with one row per m/z and one column per adduct.
#' @examples
#' mz2mass(c(132.1019, 126.0220), c("M+H", "M+Na"))
#' @export

mz2mass <- function(x, adduct = "M+H") {

    # use the adduct definition in the package
    adduct_definition <- .select_adducts(adduct)

    # calculate the adduct mass in a wide format
    res <- outer(x, adduct_definition$mass_add, "-") / rep(adduct_definition$mass_multi, each = length(x))

    colnames(res) <- adduct_definition$name

    return(res)
}
