test_that("flying keeps the top household income bracket", {
  d <- fivethirtyeight::flying
  # Counts from data-raw/flying-etiquette-survey/flying-etiquette.csv
  expect_equal(sum(d$household_income %in% "$150,000+"), 115)
  expect_equal(sum(is.na(d$household_income)), 214)
})
