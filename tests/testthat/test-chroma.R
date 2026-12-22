test_that("chroma works", {
  pyth_lydian <- sort(((0:6)*j(5))%%12)
  expect_equal(chroma(pyth_lydian), j(a))
  expect_equal(chroma(pyth_lydian, g=1), chroma(pyth_lydian, g=2))

  expect_equal(length(chroma(j(dia))), 3)

  carey25 <- c(0, 3, 7, 12, 15, 21)
  expect_equal(chroma(carey25, edo=25), c(1, 2, 3))

  expect_equal(length(chroma(c(0, 4, 8))), 0)
  expect_equal(length(chroma(edoo(7))), 0)
})
