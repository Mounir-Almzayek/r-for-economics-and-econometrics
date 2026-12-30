# ---- 0.5 Conditions, loops and vectorization ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
inflation <- c(2, 5, 10, 14)
band <- character(length(inflation))
for (i in seq_along(inflation)) {
  if (inflation[i] >= 10) band[i] <- "High" else band[i] <- "Lower"
}
print(band)
vectorized <- ifelse(inflation >= 10, "High", "Lower")
stopifnot(identical(band, vectorized))

# @scene 2
print(data.frame(inflation, band = vectorized))
barplot(inflation, names.arg = 1:4, col = ifelse(band == "High", "#CC713A", "#176FBA"), ylab = "Inflation (%)")
abline(h = 10, lty = 2)
stopifnot(sum(band == "High") == 2)
