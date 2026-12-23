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
    expect_identical(neg$adduct, "M-H")
})

test_that("the package is self-contained", {
    deps <- utils::packageDescription("MetaboCoreUtilsAdduct")$Imports
    expect_setequal(trimws(strsplit(deps, ",")[[1]]), c("utils", "stats"))
})
