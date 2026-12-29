#' Combine a scale with a small influence from another scale
#'
#' Represents `base` and `tint` as vectors from the "white" origin (`edoo()`)
#' of MCT space. Adds a small nudge to `base`'s vector by scaling down `tint`.
#' For internal use of `tits_prod()`.
#'
#' @inheritParams tits_prod
#' @param tiny A small numeric value, not too small
#'
#' @returns Numeric vector representing a new scale
#'
#' @noRd
tits_internal <- function(base, tint, tiny=0.1, edo=12) {
  coord_from_edo(coord_to_edo(base, edo=edo) + tiny*coord_to_edo(tint, edo=edo), edo=edo)
}

#' Inflect one scale with features of another
#'
#' @description
#' Named after mathematician Jacques Tits, the Tits product is an operation
#' that combines two faces of a hyperplane arrangement to produce a third.
#' One way to think about the product is that it takes the `signvector()` of
#' the first element (the `base`) and replaces any `0` values in that sign vector
#' with the entries of the sign vector for the second element (the `tint`). This has
#' the effect of infusing some properties of the `tint` into the `base` face. The
#' result is always a face that is adjacent to the `base`. Obviously, this operation
#' is not commutative (i.e. reversing the roles of `base` and `tint` will usually produce
#' a different result). The origin (i.e., the "white" scale of `edoo()`) acts as an
#' identity element (on the right and left) in the monoid defiend by this product.
#'
#' Another way to think of the product is in terms of the `coord_to_edo()` representations
#' of the two input scales. The product is whatever face of the hyperplane arrangement
#' you end up on if you add an infinitesimal amount of `tint`'s vector to `base`'s 
#' vector.
#'
#' For more details on the Tits product, see Section 1.4.2 of Aguiar and Mahajan (2017, 
#' \doi{doi:10.1090/surv/226}).
#'
#' @param base Numeric vector representing the scale on the left side of the product (i.e., the 
#'  one guaranteed to be close to the output).
#' @param tint Numeric vector representing the scale on the right side of the product (i.e., 
#'  the one that potentially contributes only a few small features to the result)
#' @inheritParams signvector
#'
#' @returns Numeric vector representing the new scale
#'
#' @examples
#' # We can think of pairwise well-formed scales as the Tits product of two of the 
#' # well-formed scales that their step words equivocate to. For instance:
#' cmaj <- c(0, 2, 4, 5, 7, 9, 11)
#' wf_3L4S <- realize_stepword(c(2, 1, 1, 2, 1, 2, 1))
#' prod_ab <- tits_prod(cmaj, wf_3L4S)
#' prod_ba <- tits_prod(wf_3L4S, cmaj)
#'
#' rbind(signvector(j(dia)), signvector(prod_ab), signvector(prod_ba))
#'
#' # In the above example, the two input scales commute precisely because of the way
#' # PWF scales are defined. In general, the product is not commutative:
#' mmin <- c(0, 2, 3, 5, 7, 9, 11)
#'
#' prod_Mm <- tits_prod(cmaj, mmin)
#' prod_mM <- tits_prod(mmin, cmaj)
#' rbind(signvector(prod_Mm), signvector(prod_mM))
#'
#' @export
tits_prod <- tits <- function(base, tint, arrangement=NULL, edo=12, rounder=10) {
  card <- length(base)
  if (length(tint) != card) {
    stop("base and tint must have the same cardinality")
  }  
  
  tiny <- 10^(-1*rounder/2)
  arrangement <- choose_arrangement(base, arrangement)
  
  res <- tits_internal(base=base, tint=tint, tiny=tiny, edo=edo)
  
  base_sv <- signvector(base, arrangement=arrangement, edo=edo, rounder=rounder)
  tint_sv <- signvector(tint, arrangement=arrangement, edo=edo, rounder=rounder)
  base_zeroes <- which(base_sv==0)
  
  goal_sv <- base_sv
  goal_sv[base_zeroes] <- tint_sv[base_zeroes]
  
  res_sv <- signvector(res, arrangement=arrangement, edo=edo, rounder=rounder)
  res_str_sv <- toString(res_sv)
  goal_str_sv <- toString(goal_sv)
  base_str_sv <- toString(base_sv)
  
  if (base_str_sv == goal_str_sv) {
    return(base)
  }
  
  if (res_str_sv == goal_str_sv) {
    return(res)
  } else {
    saturation_options <- 10^(-c(1:5))
	goal_sets <- sapply(saturation_options, saturate, set=tint, edo=edo)
	goal_sets <- apply(goal_sets, 2, tits_internal, base=base, edo=edo) 
	goal_str_svs <- apply(apply(goal_sets, 2, signvector, arrangement=arrangement, edo=edo, rounder=rounder), 2, toString)
	goal_match <- which(goal_str_svs == goal_str_sv)
	
	if (length(goal_match) < 1) {
	  stop("Failed to compute a suitable product. Try varying tint.")
	}
	return(goal_sets[, goal_match[1]])
  }  
}