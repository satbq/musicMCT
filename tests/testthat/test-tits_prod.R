test_that("tits_prod works", {
  mos_3L4S <- realize_stepword(c(2, 1, 1, 2, 1, 2, 1))
  cmaj <- c(0, 2, 4, 5, 7, 9, 11)
  expect_equal(signvector(tits_prod(cmaj, mos_3L4S)), signvector(j(dia)))

  expect_true(same_hue(tits_prod(c(0, 4, 8), c(0, 4, 7)), c(0, 4, 7)))
  expect_true(same_hue(tits_prod(c(0, 4, 7), c(0, 4, 8)), c(0, 4, 7)))
  expect_true(same_hue(tits_prod(edoo(5, edo=15), c(0, 1, 4, 9, 11), edo=15), c(0, 1, 4, 9, 11), edo=15))

  washed_out <- saturate(1e-10, mos_3L4S)
  expect_error(tits_prod(cmaj, washed_out))
  expect_equal(howfree(tits_prod(cmaj, washed_out, rounder=12), rounder=12), 2)
})

test_that("tits_prod uses arrangements", {
  expect_equal(tits_prod(c(0, 4, 7), c(0, 3.5, 7), arr="mct"), c(0, 4, 7))
  expect_equal(tits_prod(c(0, 4, 7), c(0, 3.5, 7), arr="white"), c(0, 3.999995, 6.99999))
})
