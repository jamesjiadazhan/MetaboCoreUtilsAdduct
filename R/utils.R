#' Load the adduct definitions shipped with this package
#'
#' The table is read into a private environment, so the functions work without
#' the package being attached and leave the user's workspace untouched.
#'
#' @return `data.frame` with the adduct definitions.
#' @noRd
.adduct_definition <- function() {
    env <- new.env(parent = emptyenv())
    utils::data("adduct_definition", package = "MetaboCoreUtilsAdduct",
                envir = env)
    as.data.frame(as.list(env$adduct_definition), stringsAsFactors = FALSE)
}

#' Select adduct definitions by name, in the order of the definition table
#'
#' @param adduct `character` with adduct names.
#' @return `data.frame` with the matching rows (unknown names are ignored).
#' @noRd
.select_adducts <- function(adduct) {
    def <- .adduct_definition()
    def <- def[def$name %in% adduct, , drop = FALSE]
    rownames(def) <- NULL
    def
}
