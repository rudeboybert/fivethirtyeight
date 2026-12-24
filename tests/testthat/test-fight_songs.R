# Expected values from data-raw/fight-songs/fight-songs.csv

test_that("fight_songs keeps the conference names", {
  d <- fivethirtyeight::fight_songs
  expect_type(d$conference, "character")
  expect_equal(d$conference[d$school == "Baylor"], "Big 12")
  expect_equal(
    sort(unique(d$conference)),
    c("ACC", "Big 12", "Big Ten", "Independent", "Pac-12", "SEC")
  )
})

test_that("fight_songs codes unknown student writers as NA", {
  d <- fivethirtyeight::fight_songs
  expect_equal(
    d$school[is.na(d$student_writer)],
    c("Colorado", "Mississippi", "North Carolina")
  )
  expect_true(d$student_writer[d$school == "Georgia Tech"])
  expect_false(d$student_writer[d$school == "Boston College"])
})
