test_that("a document reproduces both hashed and raw chunk results", {
  test_dir <- tempfile("mixed-repro-")
  dir.create(test_dir)
  on.exit(unlink(test_dir, recursive = TRUE), add = TRUE)

  rmd <- file.path(test_dir, "test2.Rmd")
  expect_true(file.copy(testthat::test_path("testdata", "test2.Rmd"), rmd))

  check_document <- function() {
    reproducibleRchunks::isReproducible(
      rmd, engine = "rmarkdown", envir = new.env(), output_dir = test_dir
    )
  }

  expect_identical(suppressMessages(check_document()), NA)

  hashed <- jsonlite::unserializeJSON(readLines(file.path(
    test_dir, ".repro_test2.Rmd_unnamed-chunk-1.json"
  )))
  raw <- jsonlite::unserializeJSON(readLines(file.path(
    test_dir, ".repro_test2.Rmd_unnamed-chunk-2.json"
  )))
  expect_true(hashed$metadata$hashing)
  expect_false(raw$metadata$hashing)

  expect_true(check_document())
  expect_equal(
    reproducibleRchunks::get_reproducibility_summary(),
    data.frame(
      Chunk = c("unnamed-chunk-1", "unnamed-chunk-2"),
      Variable = c("zzz", "yyy"),
      Success = c(TRUE, TRUE)
    )
  )
})
