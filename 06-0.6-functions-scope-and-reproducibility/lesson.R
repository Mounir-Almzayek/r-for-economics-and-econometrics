# ---- 0.6 Functions, scope and reproducibility ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
growth_pct <- function(previous, current) {
  stopifnot(is.numeric(previous), is.numeric(current), length(previous)==1L, length(current)==1L,
            is.finite(previous), is.finite(current), previous != 0)
  100 * (current / previous - 1)
}
print(growth_pct(100, 110))
stopifnot(isTRUE(all.equal(growth_pct(100,110), 10)), inherits(try(growth_pct(0,10), silent=TRUE),"try-error"))

# @scene 2
set.seed(42)
draw1 <- rnorm(4, 5, 1)
set.seed(42)
draw2 <- rnorm(4, 5, 1)
print(round(draw1, 3))
stopifnot(identical(draw1, draw2))
