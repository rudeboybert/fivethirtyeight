test_that("college_grad_students percentiles are not swapped", {
  d <- fivethirtyeight::college_grad_students
  expect_true(all(d$grad_p25th <= d$grad_median))
  expect_true(all(d$grad_median <= d$grad_p75th))
  # Values from data-raw/college-majors/grad-students.csv
  x <- d[d$major_code == 5601, ]
  expect_equal(c(x$grad_p25th, x$grad_p75th), c(53000, 110000))
})
