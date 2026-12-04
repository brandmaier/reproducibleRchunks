test_that("a missing baseline variable fails the reproducibility check", {
  test_dir <- tempfile("missing-variable-")
  dir.create(test_dir)
  on.exit(unlink(test_dir, recursive = TRUE), add = TRUE)
  rmd <- file.path(test_dir, "missing-variable.Rmd")

  write_document <- function(code) {
    writeLines(c(
      "---",
      "output: html_document",
      "---",
      "",
      "```{reproducibleR results}",
      code,
      "```"
    ), rmd)
  }

  check_document <- function() {
    reproducibleRchunks::isReproducible(
      rmd, engine = "rmarkdown", envir = new.env()
    )
  }

  write_document(c("removed <- 10", "stable <- 20"))
  expect_identical(suppressMessages(check_document()), NA)

  write_document("stable <- 20")
  expect_false(check_document())

  summary <- reproducibleRchunks::get_reproducibility_summary()
  expect_equal(nrow(summary), 2L)
  expect_identical(
    setNames(summary$Success, summary$Variable)[c("removed", "stable")],
    c(removed = FALSE, stable = TRUE)
  )
  expect_equal(reproducibleRchunks::get_num_reproducibility_errors(), 1)
})
