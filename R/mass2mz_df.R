#' @title Calculate mass-to-charge ratio from a formula
#'
#' @description
#'
#' `mass2mz_df` calculates the mass-to-charge ratio from a formula.
#'
#' @param mass A numeric vector of monoisotopic masses.
#' @param adduct A character string indicating the adduct. Default is "M+H".
#'
#' @return A data frame with the mass, adduct, and mz.
#' @export


mass2mz_df <- function(mass, adduct = "M+H") {
    # create a dataframe with the mass and adduct columns
    res <- data.frame(mass = mass, adduct = adduct)
    rownames(res) <- NULL
    res$adduct <- as.character(res$adduct)

    # look up the definition of each adduct (NA for unknown adducts)
    adduct_definition <- .adduct_definition()
    idx <- match(res$adduct, adduct_definition$name)

    res$mz <- res$mass * adduct_definition$mass_multi[idx] +
        adduct_definition$mass_add[idx]

    return(res)
}
