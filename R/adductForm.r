#' @title Determine the adduct forms
#' 
#' @description
#' This function determines the adduct forms given the provided monoisotopic masses and m/z.
#'
#' @param mass A numeric vector of monoisotopic masses.
#' @param mz A numeric vector of m/z values.
#' @param ion_mode A character string indicating the ion mode. Default is "positive".
#' @param mass_accuracy A numeric value indicating the mass accuracy in ppm. Default is 10.
#'
#' @return A data frame with one row per match, with the mass, m/z, adduct, adduct
#'   definition, calculated m/z and ppm error.
#' @examples
#' adductForm(131.0946, 154.0838, ion_mode = "positive", mass_accuracy = 10)
#' @export
adductForm = function(mass, mz, ion_mode="positive", mass_accuracy=10){
    adduct_definition <- .adduct_definition()

    # keep only the adducts of the requested ion mode
    if (ion_mode == "positive"){
        adduct_definition <- adduct_definition[adduct_definition$positive == TRUE,]
    } else {
        adduct_definition <- adduct_definition[adduct_definition$positive == FALSE,]
    }
    # results are sorted by adduct name
    adduct_definition <- adduct_definition[order(adduct_definition$name),]

    # unique (mass, mz) pairs sorted by mass and mz. Exact comparison of
    # neighbours is used as unique() on a data frame compares only 15 digits
    mass_mz <- data.frame(mass = mass, mz = mz)
    mass_mz <- mass_mz[order(mass_mz$mass, mass_mz$mz),]
    n <- nrow(mass_mz)
    if (n > 1) {
        same <- function(x) {
            a <- x[-1]
            b <- x[-n]
            (is.na(a) & is.na(b)) | (!is.na(a) & !is.na(b) & a == b)
        }
        mass_mz <- mass_mz[c(TRUE, !(same(mass_mz$mass) & same(mass_mz$mz))),]
        n <- nrow(mass_mz)
    }

    # combine each (mass, mz) pair with each adduct
    i <- rep(seq_len(n), each = nrow(adduct_definition))
    j <- rep(seq_len(nrow(adduct_definition)), times = n)
    res <- data.frame(
        mass = mass_mz$mass[i],
        mz = mass_mz$mz[i],
        adduct = adduct_definition$name[j],
        adduct_definition[j, names(adduct_definition) != "name"],
        row.names = NULL
    )

    # calculate the mz value using each row's mass and adduct definition
    res$mz_calculation <- (res$mass * res$mass_multi) + res$mass_add

    # calculate the ppm error between the calculated mz and the provided mz
    res$ppm_error <- abs(((res$mz_calculation - res$mz) / res$mz) * 1e6)

    # keep only the rows where the ppm error is within the mass_accuracy (ppm, default is 10)
    res <- res[res$ppm_error <= mass_accuracy,]
    rownames(res) <- NULL

    # keep the tibble class returned by previous versions; without the tibble
    # package loaded the result behaves as a regular data frame
    class(res) <- c("tbl_df", "tbl", "data.frame")
    return(res)
}
