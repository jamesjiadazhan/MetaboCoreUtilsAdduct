masses <- c(131.0946, 125.0147)

test_that("mass2mz returns the wide format", {
    res <- mass2mz(masses, c("M+Na", "M+H", "M+2H", "M+H-H2O"))
    expect_identical(names(res), c("mass", "M+H-H2O", "M+H", "M+Na", "M+2H"))
    expect_equal(res[["M+H"]], c(132.101876, 126.021976))
    expect_equal(res[["M+2H"]], c(66.554576, 63.514626))
})

test_that("mass2mz_df pairs masses and adducts", {
    res <- mass2mz_df(masses, c("M+Na", "M+H"))
    expect_equal(res, data.frame(mass = masses, adduct = c("M+Na", "M+H"),
                                 mz = c(154.08382, 126.021976)))
    expect_identical(mass2mz_df(100, "unknown")$mz, NA_real_)
})

test_that("mz2mass and mz2mass_df invert mass2mz", {
    mz <- mass2mz(masses, "M+2H")[["M+2H"]]
    expect_equal(mz2mass(mz, "M+2H")[, "M+2H"], masses)
    expect_equal(mz2mass_df(mz, "M+2H")$adduct_mass, masses)
})

test_that("formula based functions work", {
    f <- c("C6H13NO2", "C2H7NO3S")
    expect_equal(unname(calculateMass(f)), masses, tolerance = 1e-6)
    expect_equal(formula2mz(f)[["M+H"]], c(132.1019, 126.0219),
                 tolerance = 1e-6)
    expect_identical(as.vector(adductFormula(f, "M+H")),
                     c("[C6H14NO2]+", "[C2H8NO3S]+"))
})

test_that("adductForm finds, sorts and deduplicates matches", {
    res <- adductForm(c(masses, masses[1]), c(154.08382, 126.021976, 154.08382))
    expect_s3_class(res, "data.frame")
    expect_identical(res$mass, rev(masses))
    expect_identical(res$adduct, c("M+H", "M+Na"))
    neg <- adductForm(100, 98.992724, ion_mode = "negative")
    expect_setequal(neg$adduct, c("M-H", "2M-2H"))
})

test_that("the package is self-contained", {
    deps <- utils::packageDescription("MetaboCoreUtilsAdduct")$Imports
    expect_setequal(trimws(strsplit(deps, ",")[[1]]), c("utils", "stats"))
})

test_that("adductFormula supports negative and multiply charged adducts", {
    res <- adductFormula("C6H12O6", c("M-H", "M-2H", "2M-2H", "M+Cl", "M+2H",
                                      "M+ACN+H", "M+3Na", "2M+FA-H"))
    expect_identical(res["C6H12O6", "M-H"], "[C6H11O6]-")
    expect_identical(res["C6H12O6", "M-2H"], "[C6H10O6]2-")
    expect_identical(res["C6H12O6", "2M-2H"], "[C12H22O12]2-")
    expect_identical(res["C6H12O6", "M+Cl"], "[C6H12O6Cl]-")
    expect_identical(res["C6H12O6", "M+2H"], "[C6H14O6]2+")
    expect_identical(res["C6H12O6", "M+ACN+H"], "[C8H16NO6]+")
    expect_identical(res["C6H12O6", "M+3Na"], "[C6H12O6Na3]3+")
    expect_identical(res["C6H12O6", "2M+FA-H"], "[C13H25O14]-")
})

test_that("adductFormula returns NA for impossible ions and checks input", {
    expect_true(is.na(adductFormula("CH4", "M+H-NH3")[1, 1]))
    expect_error(adductFormula("C6H12O6", "unknown"), "No valid adducts")
    expect_error(suppressWarnings(adductFormula("Foo!", "M+H")),
                 "No valid formulas")
})

test_that("the ion formula of every adduct agrees with its m/z", {
    env <- new.env()
    utils::data("adduct_definition", package = "MetaboCoreUtilsAdduct",
                envir = env)
    def <- as.data.frame(env$adduct_definition)
    f <- "C20H40N4O20S2P2"
    ion <- adductFormula(f, def$name)[1, def$name]
    ion_mass <- calculateMass(gsub("^\\[|\\][0-9]*[+-]$", "", ion))
    mz <- (ion_mass - def$charge * 0.00054858) / abs(def$charge)
    expect_lt(max(abs(unname(mz) - unlist(mass2mz(calculateMass(f), def$name))[def$name])),
              0.001)
})

test_that("m/z of multiply charged dimers is divided by the charge", {
    m <- 180.0634
    res <- mass2mz(m, c("2M-2H", "2M-3H"))
    expect_equal(res[["2M-2H"]], (2 * m - 2 * 1.007276) / 2)
    expect_equal(res[["2M-3H"]], (2 * m - 3 * 1.007276) / 3)
    expect_equal(mz2mass(res[["2M-3H"]], "2M-3H")[[1]], m)
    expect_setequal(adductForm(m, m - 1.007276, "negative")$adduct,
                    c("M-H", "2M-2H"))
})
