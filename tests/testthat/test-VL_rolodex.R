test_that("vl_rolodex sorts results correctly", {
  expect_equal(strtoi(names(vl_rolodex(c(0, 1, 6)))), 
               c(0, 1, 11, 5, 7, 2, 4, 6, 8, 10, 3, 9))
  expect_equal(strtoi(names(vl_rolodex(c(0, 1, 6), reorder=FALSE))), 
               c(1:11, 0))
  expect_equal(strtoi(names(vl_rolodex(c(0, 2, 4), edo=7))),
               c(0, 2, 5, 3, 4, 1, 6))
})

test_that("vl_rolodex handles ties correctly", {
  tie_matrix <- matrix(c(0, -3, 3, -3, 3, 0), ncol=3)
  expect_equal(vl_rolodex(c(0, 3, 6))$"6",
               tie_matrix)

  expect_true(inherits(vl_rolodex(c(0, 3, 6))$"6", "matrix"))
  expect_false(inherits(vl_rolodex(c(0, 3, 6), no_ties=TRUE)$"6", "matrix"))
})

test_that("vl_rolodex method param works", {
  tie_matrix <- matrix(c(-4, -3, 0, -1, -2, 3, 1, 2), byrow=TRUE, nrow=2)
  expect_equal(vl_rolodex(c(0, 1, 4, 6), method="taxicab")$"4", 
               tie_matrix)
  expect_equal(vl_rolodex(c(0, 1, 4, 6), method="euclidean")$"4", 
               c(-2, 3, 1, 2))
})

test_that("vl_rolodex preserves matrices when every entry ties", {
  unison_res <- vl_rolodex(c(0, 0, 0))
  expect_length(unison_res, 12)
  expect_true(all(vapply(unison_res, is.matrix, logical(1))))
  expect_true(all(vapply(unison_res, function(x) identical(dim(x), c(3L, 3L)), logical(1))))
  expect_equal(unison_res$"0", matrix(0, nrow=3, ncol=3))
  expect_equal(unison_res$"1", matrix(1, nrow=3, ncol=3))
  expect_equal(unison_res$"11", matrix(-1, nrow=3, ncol=3))
  expect_false(any(vapply(vl_rolodex(c(0, 0, 0), no_ties=TRUE), is.matrix, logical(1))))

  to_unison <- vl_rolodex(c(0, 4, 7), c(0, 0, 0))
  expect_true(all(vapply(to_unison, function(x) is.matrix(x) && identical(dim(x), c(3L, 3L)), logical(1))))
  expect_equal(to_unison$"4", matrix(c(4, 0, -3), nrow=3, ncol=3, byrow=TRUE))
})

test_that("vl_rolodex output format as intended", {
  expect_snapshot(vl_rolodex(c(0, 2, 3, 5, 7, 9, 11)))
  expect_snapshot(vl_rolodex(c(0, 4, 7, 10), c(0, 0, 4, 7)))
})