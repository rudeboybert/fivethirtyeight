test_that("elasticity_by_state names every state", {
  d <- fivethirtyeight::elasticity_by_state
  expect_named(d, c("state", "state_name", "elasticity"))
  expect_setequal(d$state, c(state.abb, "DC"))
  expect_equal(d$state_name[match(state.abb, d$state)], state.name)
  expect_equal(d$state_name[d$state == "DC"], "District of Columbia")
  # Values from data-raw/political-elasticity-scores/elasticity-by-state.csv
  expect_equal(d$elasticity[d$state == "AK"], 1.16)
  expect_equal(d$elasticity[d$state_name == "Rhode Island"], 1.15)
})
