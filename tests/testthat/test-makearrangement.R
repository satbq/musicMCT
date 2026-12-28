test_that("makearrangement works", {
  goal_matrix <- matrix(c(-1, -2, -1,
                          2, 1, -1,
                          -1, 1, 2,
                          0, -1, -1), nrow=3)
  expect_equal(makearrangement(3), goal_matrix)

  expect_identical(makearrangement(1), integer(0))

  dyad_arrangement <- matrix(c(-2, 2, -1), nrow=1)
  expect_equal(makearrangement(2), dyad_arrangement)
})

test_that("makearrangement gives right dims", {
  random_size <- sample(3:20, 1)
  random_arrangement <- makearrangement(random_size)
  num_rows <- function(n) {
    if (n%%2 == 0) { return((n^3)/8)
    } else {
      return((n^3 - n)/8)
    }
  }
  expect_equal(dim(random_arrangement)[2], random_size+1)
  expect_equal(dim(random_arrangement)[1], num_rows(random_size))
})
