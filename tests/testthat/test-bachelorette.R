test_that("bachelorette elimination and date columns preserve factor labels", {
  expect_equal(nrow(bachelorette), 887)
  expect_equal(ncol(bachelorette), 23)
  expect_type(bachelorette$show, "character")
  expect_type(bachelorette$season, "integer")
  expect_type(bachelorette$contestant, "character")

  elim_cols <- grep("^elimination_", names(bachelorette), value = TRUE)
  date_cols <- grep("^dates_", names(bachelorette), value = TRUE)
  expect_length(elim_cols, 10)
  expect_length(date_cols, 10)

  valid_elims <- c("E", "ED", "EF", "EQ", "EU", "R", "R1", "W")
  for (col in elim_cols) {
    expect_s3_class(bachelorette[[col]], "factor")
    expect_true(all(levels(bachelorette[[col]]) %in% valid_elims))
  }

  for (col in date_cols) {
    expect_s3_class(bachelorette[[col]], "factor")
    expect_true(all(grepl("^D[0-9]+(, D[0-9]+)*$", levels(bachelorette[[col]]))))
  }
})

test_that("bachelorette season 13 encodings match FiveThirtyEight source", {
  s13 <- bachelorette[bachelorette$show == "Bachelorette" & bachelorette$season == 13, ]
  expect_equal(nrow(s13), 31)

  bryan <- s13[s13$contestant == "13_BRYAN_A", ]
  expect_equal(as.character(bryan$elimination_1), "R1")
  expect_equal(as.character(bryan$elimination_10), "W")
  expect_equal(as.character(bryan$dates_3), "D6")

  night1_elims <- c(
    "13_BLAKE_K", "13_GRANT_H", "13_JEDIDIAH_B", "13_KYLE_S",
    "13_MICHAEL_B", "13_MILTON_L", "13_MOHIT_S", "13_ROB_H"
  )
  night1_rows <- s13[s13$contestant %in% night1_elims, ]
  expect_equal(nrow(night1_rows), length(night1_elims))
  expect_true(all(as.character(night1_rows$elimination_1) == "E"))
})

test_that("bachelorette matches filtered raw CSV when source tree is present", {
  csv_path <- testthat::test_path("..", "..", "data-raw", "bachelorette", "bachelorette.csv")
  testthat::skip_if_not(
    file.exists(csv_path),
    "data-raw/bachelorette/bachelorette.csv is not available in installed package checks."
  )

  raw <- utils::read.csv(csv_path, stringsAsFactors = FALSE, na.strings = "", check.names = FALSE)
  names(raw) <- tolower(gsub("-", "_", names(raw)))
  raw <- raw[raw$season != "SEASON", ]

  expect_equal(nrow(bachelorette), nrow(raw))
  expect_equal(bachelorette$show, raw$show)
  expect_equal(bachelorette$season, as.integer(raw$season))
  expect_equal(bachelorette$contestant, raw$contestant)

  for (col in grep("^(elimination|dates)_", names(bachelorette), value = TRUE)) {
    expect_equal(as.character(bachelorette[[col]]), raw[[col]])
  }
})
