#' Reference numbers for scale structures
#'
#' As described on p. 28 of "Modal Color Theory," it's convenient to have a
#' systematic labeling system ("color numbers") to refer to the distinct colors
#' in the hyperplane arrangements. This serves a similar function to Forte's
#' set-class numbers in traditional pitch-class set theory. Color numbers
#' are defined with reference to a complete list of the possible sign vectors
#' for each cardinality, so they depend on the extensive prior computation
#' that is stored in the object `representative_signvectors`. (This is a large
#' file that cannot be included in the package musicMCT itself. It needs to be
#' downloaded separately, saved in your working directory, and loaded by entering
#' `representative_signvectors <- readRDS("representative_signvectors.rds")`.
#' Color numbers are currently only defined for scales with 7 or fewer notes.
#'
#' Note that the perfectly even "white" scale is number `0` for every cardinality
#' by definition.
#'
#' The function assumes that you don't need to be reminded of
#' the cardinality of the set you've entered.
#' That is, there's a color number 2 for every cardinality, so you can get
#' that value returned by entering a trichord, tetrachord, etc.
#'
#' @inheritParams tnprime
#' @inheritParams fpunique
#' @param arrangement Specifies which hyperplane arrangement to consider. By default (or by
#'   explicitly entering "mct") it supplies the standard "Modal Color Theory" arrangements 
#'   of [getarrangement()], but can be set to strings "white," "black", "gray", "roth", "infrared",
#'   "pastel", "rosy", "infrared", "ultraviolet," or "anaglyph", 
#'   giving the `arrangement`s of [make_white_arrangement()], 
#'   [make_black_arrangement()], [make_gray_arrangement()], [make_roth_arrangement()],
#'   [make_infrared_arrangement()], [make_pastel_arrangement()], [make_rosy_arrangement()],
#'   [make_infrared_arrangement()], [make_ultraviolet_arrangement()],
#'   or [make_anaglyph_arrangement()]. For other 
#'   arrangements, this parameter accepts explicit matrices.
#' @param signvector_list A list of signvectors to use as the reference by 
#'   which `colornum` assigns a value. Defaults to `NULL` and will attempt to
#'   use `representative_signvectors`, which needs to be downloaded and assigned
#'   separately from the package musicMCT. (If a named `arrangement` other than "mct"
#'   is chosen, the function attempts to replace a `NULL` signvector list with
#'   a corresponding object in the global environment. For instance, if `arrangement="pastel"`
#'   then the function tries to use `pastel_signvectors` for `signvector_list`.)
#'
#' @returns Single non-negative integer (the color number) if a `signvector_list`
#'   is specified or `representative_signvectors` is loaded; otherwise `NULL`
#' @examples
#' colornum(edoo(5))
#' colornum(c(0, 3, 7))
#' colornum(c(0, 2, 7))
#' colornum(c(0, 1, 3, 7))
#' colornum(c(0, 1, 3, 6, 10, 15, 21), edo=33)
#' colornum(c(0, 2, 4, 5, 7, 9, 11))
#' @export
colornum <- function(set, arrangement=NULL, signvector_list=NULL, edo=12, rounder=10) {
  if (evenness(set, edo=edo) < 10^(-rounder) ) { 
    return(0) 
  }

  if (is.null(signvector_list)) {
    if (exists("representative_signvectors") && is.null(arrangement)) {
      signvector_list <- get("representative_signvectors")
    } else if (inherits(arrangement, "character")) {
      sv_list_name <- paste0(arrangement, "_signvectors", collapse="")
      if (sv_list_name == "mct_signvectors") sv_list_name <- "representative_signvectors"
      if (sv_list_name == "white_signvectors") sv_list_name <- "offwhite_signvectors"
      if (exists(sv_list_name)) {
        signvector_list <- get(sv_list_name)
      }
    } else {
        return(NULL)
    }
  }

  card <- length(set)
  if (inherits(arrangement, "character")) {
    if (arrangement=="anaglyph") card <- card/2
  }
  signvec <- toString(signvector(set, arrangement, edo, rounder))

  which(signvector_list[[card]]==signvec)
}