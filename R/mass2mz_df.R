#' @title Calculate mass-to-charge ratios for pairs of mass and adduct
#'
#' @description
#'
#' `mass2mz_df` calculates the mass-to-charge ratio for each pair of
#' monoisotopic mass and adduct and returns the result in the long format.
#'
#' @param mass A numeric vector of monoisotopic masses.
#' @param adduct A character vector with the adduct of each mass. Default is "M+H". Unknown adducts give `NA`.
#'
#' @return A data frame with the mass, adduct, and mz.
#' @examples
#' mass2mz_df(c(131.0946, 125.0147), c("M+Na", "M+H"))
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
