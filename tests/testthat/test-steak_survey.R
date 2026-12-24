test_that("steak_survey household income is an ordered factor", {
  x <- fivethirtyeight::steak_survey$hhold_income
  expect_s3_class(x, "ordered")
  expect_equal(levels(x), c(
    "$0 - $24,999", "$25,000 - $49,999", "$50,000 - $99,999",
    "$100,000 - $149,999", "$150,000+"
  ))
})
