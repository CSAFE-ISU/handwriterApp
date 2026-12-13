testthat::test_that("the app loads the bundled HTML pages at startup", {
  original_options <- options("shiny.maxRequestSize")
  app <- tryCatch(handwriterApp(), finally = options(original_options))
  testthat::expect_s3_class(app, "shiny.appobj")
})
