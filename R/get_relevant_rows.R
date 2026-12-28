#' What generic intervals are implicated in a hyperplane?
#'
#' Given a row of an arrangement's matrix (i.e. a normal vector a hyperplane), identify
#' which generic intervals are involved in the comparisons that hyperplane
#' defines.
#'
#' @param row A vector representing a hyperplane's normal vector
#' @param card Integer indicating the size of the scales under study
#'
#' @returns A numeric vector (usually 1 or 2 values) of generic intervals
#'
#' @noRd
affected_generic_intervals <- function(row, card) {
    row <- utils::head(row, -1) # Ignore last column, which doesn't affect generic intervals.
    negative_positions <- which(row < 0)
    postitive_positions <- which(row > 0)
    reference_pitch <- negative_positions[1]
    res <- postitive_positions - reference_pitch
    res <- abs(sapply(res, signed_interval_class, edo=card))
    sort(unique(res))
}

#' Which hyperplanes affect a given generic interval?
#'
#' Given an `arrangement` (i.e. a matrix representing a hyperplane arrangement via
#' its normal vectors),
#' this function tells us which of those hyperplanes affect a specific generic
#' interval size. (One specific application of this is is [step_signvector()],
#' which pays attention only to the comparisons between step sizes in a scale.)
#'
#' @param generic_intervals A vector of one or more integers representing
#'   generic intervals that can be found within the scale. Unisons are `0`,
#'   generic steps are `1`, etc.
#' @param arrangement The matrix of hyperplane normal vectors that you want to search.
#'
#' @returns Vector of integers indicating the relevant hyperplanes from `arrangement`
#' @examples
#' heptachord_arrangement <- getarrangement(7)
#' heptachord_step_comparisons <- get_relevant_rows(1, heptachord_arrangement)
#'
#' # Create an arrangement that attends only to the quality of (024) trichordal
#' # subsets in a heptachord.
#' heptachord_triads <- get_relevant_rows(c(0, 2, 4), heptachord_arrangement)
#' triads_in_7_arrangement <- heptachord_arrangement[heptachord_triads,]
#' 
#' # Now, the following two heptachords have different colors
#' # but the same pattern of (024) trichordal subsets, so their signvector
#' # using triads_in_7_arrangement is identical:
#' heptachord_1 <- convert(c(0, 1, 3, 6, 8, 12, 13), 17, 12)
#' heptachord_2 <- convert(c(0, 1, 3, 5, 7, 10, 11), 14, 12)
#' colornum(heptachord_1) == colornum(heptachord_2)
#' sv_1 <- signvector(heptachord_1, arrangement=triads_in_7_arrangement)
#' sv_2 <- signvector(heptachord_2, arrangement=triads_in_7_arrangement)
#' isTRUE(all.equal(sv_1, sv_2))
#' subset_varieties(c(0, 2, 4), heptachord_1, unique=FALSE)
#' subset_varieties(c(0, 2, 4), heptachord_2, unique=FALSE)
#' # Both have identical qualities for triads on scale degree 3, 5, and 7,
#' # which you can see by comparing columns 3, 5, and 7 in the two
#' # matrices above.
#' 
#' @export
get_relevant_rows <- function(generic_intervals, arrangement) {
  generic_intervals <- generic_intervals[generic_intervals > 0]
  card <- length(arrangement[1,]) - 1
  generic_intervals <- abs(sapply(generic_intervals, signed_interval_class, edo=card))

  row_generics <- apply(arrangement, 1, affected_generic_intervals, card=card)
  check_row <- function(row, generic_interval) generic_interval %in% row
  check_generic <- function(generic_interval) {
    list_of_checks <- lapply(row_generics, check_row, generic_interval=generic_interval)
    return(which(unlist(list_of_checks)==TRUE))
  }

  res <- sapply(generic_intervals, check_generic)
  sort(unique(as.vector(res)))
}