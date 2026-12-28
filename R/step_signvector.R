#' Specify a scale's step pattern with a sign vector
#'
#' Rather than calculate the full sign vector from the "modal color" hyperplane
#' arrangement, sometimes it's advantageous to use a sign vector that reflects
#' only the pairwise comparisons on a scale's steps. This function does that.
#'
#' @inheritParams signvector
#' @returns A vectors of signs, `-1`, `0`, and `1`, corresponding to the step-related
#'   hyperplanes in the defined `arrangement`.
#' @examples
#' step_signvector(sc(7, 35)) # Half the length of a full sign vector for heptachords:
#' signvector(sc(7, 35))
#'
#' @export
step_signvector <- function(set, arrangement=NULL, edo=12, rounder=10) {
  card <- length(set)

  arrangement <- choose_arrangement(set, arrangement)

  step_rows <- arrangement[get_relevant_rows(1, arrangement=arrangement), ]
  signvector(set, arrangement=step_rows, edo=edo, rounder=rounder)
}
