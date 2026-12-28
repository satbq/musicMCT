test_that("make_offset_arrangement works", {
  v <- c(0, 1, 6)
  expect_equal(signvector(v, arrangement=make_offset_arrangement(v, arrangement="pastel")),
               c(0, 0, 0, 0, 0, 0))

  jd <- j(dia)
  expect_equal(signvector(jd, arrangement=make_offset_arrangement(jd)), 
               rep(0, 42))

  goal_dyad_arrangement <- matrix(c(-2, 2, -2/3), nrow=1)
  expect_equal(make_offset_arrangement(c(0, 4)), goal_dyad_arrangement)

  expect_warning(make_offset_arrangement(4))
})
