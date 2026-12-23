# Source-tree runs (testthat::test_local) validate vignettes/bibliography.bib,
# whereas installed/tarball checks (R CMD check) validate built inst/doc/tame.html.
test_that("vignettes/bibliography.bib uses DOIs instead of jstatsoft.org URLs", {
  bib_path <- testthat::test_path("..", "..", "vignettes", "bibliography.bib")
  testthat::skip_if_not(
    file.exists(bib_path),
    "vignettes/bibliography.bib is not available in installed package checks."
  )

  bib_lines <- readLines(bib_path, warn = FALSE)
  expect_false(any(grepl("jstatsoft\\.org", bib_lines, ignore.case = TRUE)))

  bib_text <- paste(bib_lines, collapse = "\n")
  entries <- unlist(strsplit(bib_text, "(?m)(?=^\\s*@)", perl = TRUE))
  jss_entries <- entries[grepl("Journal of Statistical Software", entries, ignore.case = TRUE)]

  expect_gt(length(jss_entries), 0)
  for (entry in jss_entries) {
    expect_match(
      entry,
      "doi\\s*=\\s*[\"{]10\\.18637/jss\\.v[0-9]{3}\\.[ic][0-9]{2}[\"}]",
      ignore.case = TRUE
    )
  }
})

test_that("built inst/doc/tame.html uses JSS DOI links instead of jstatsoft.org URLs", {
  doc_path <- system.file("doc", "tame.html", package = "fivethirtyeight")
  testthat::skip_if_not(
    nzchar(doc_path) && file.exists(doc_path),
    "Built inst/doc/tame.html is not available in source-only or --no-build-vignettes checks."
  )

  html_text <- paste(readLines(doc_path, warn = FALSE), collapse = "\n")
  expect_false(grepl("jstatsoft\\.org", html_text, ignore.case = TRUE))
  expect_match(html_text, "10\\.18637/jss\\.v040\\.i03", ignore.case = TRUE)
  expect_match(html_text, "10\\.18637/jss\\.v059\\.i10", ignore.case = TRUE)
})
