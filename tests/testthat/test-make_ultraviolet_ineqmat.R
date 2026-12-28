test_that("make_ultraviolet_arrangement works", {
  expect_equal(dim(make_ultraviolet_arrangement(5)), 
               dim(make_white_arrangement(5)))

  expect_snapshot(make_ultraviolet_arrangement(8))
})
