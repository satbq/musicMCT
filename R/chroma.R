#' Measure variation within generic intervals
#'
#' @description
#' A "chroma" of a scale is a difference between two intervals in the scale that have the
#' same generic size. The classic example of a chroma is the chromatic semitone, which is the
#' difference in size between a major third and a minor third in the diatonic scale. (Thanks to the
#' fact that the diatonic scale satisfies `iswellformed()`, the chromatic semitone is also the
#' difference between major and minor seconds, and the difference between perfect and augmented
#' fourths.) Jay Rahn and Norman Carey simply call such a value a "difference" -- see Carey (2002, 5;
#' \doi{doi:10.1215/00222909-46-1-2-1}) -- but it is useful to have a more distinct name for these
#' intervals, so I prefer to call them chromas. A chroma is generally not an interval *within* a scale.
#' Rather, it is an interval that shows up in the voice-leadings between scales, e.g. as a chromatic
#' semitone is the distance of the inflection from F to F-sharp when one modulates from C major
#' to G major. (This will generally be distinct from the size of the step from E to F in most
#' tunings of the diatonic scale.) Therefore, chromas are very relevant to functions such as `vlsig()`
#' and `clampitt_q()`. The maximum number of distinct chromas that an n-note scale can have is
#' simply the number of hyperplanes in the MCT hyperplane arrangement for n-note
#' scales given by `makearrangement()`.
#'
#' A g-chroma is a chroma formed from the difference of two intervals of generic size g in the scale.
#' For instance, 1-chromas are the differences between step sizes in a scale. The 1-chromas for 
#' the 12tet harmonic minor scale are 1 and 2, since 1 separates the minor second from the major second 
#' and 2 separated the minor second from the augmented second. But harmonic minor has only a single 
#' 2-chroma, 1, since the only thirds in harmonic minor are major and minor thirds.
#'
#' @inheritParams tnprime
#' @param g Which generic interval to measure chromas for? Defaults to `NULL`, in which case
#'   all a scale's chromas are returned. Otherwise must be a single positive integer smaller than
#'   the cardinality of the scale.
#'
#' @returns Numeric vector of the chroma sizes
#'
#' @examples
#' harmonic_minor <- c(0, 2, 3, 5, 7, 8, 11)
#' chroma(harmonic_minor, g=1)
#' chroma(harmonic_minor, g=2)
#'
#' chroma(j(dia))
#'
#' # Carey 2007, p. 97, gives the following scale as an example of strong 4-valence in 25edo:
#' carey25 <- c(0, 3, 7, 12, 15, 21)
#' spectrumcount(carey25, edo=25)
#' chroma(carey25, edo=25, g=1)
#' chroma(carey25, edo=25, g=2)
#' chroma(carey25, edo=25, g=3)
#'
#' @export
chroma <- function(set, g=NULL, edo=12, rounder=10) {
  card <- length(set)
  modes <- sim(set, goal=NULL, edo=edo, rounder=rounder)[-1,]
  
  g_diffs <- function(i) sort(fpunique(abs(as.vector(outer(modes[i, ], modes[i, ], `-`)))))[-1]

  if (!is.null(g)) {
    res <- g_diffs(g)
  } else {
    res <- sort(fpunique(as.vector(unlist(sapply(1:(card-1), g_diffs))), rounder=rounder))
  }

  res
}