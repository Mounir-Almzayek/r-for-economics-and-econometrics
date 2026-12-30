# ---- 0.3 Vectors, indexing and missing values ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
prices <- c(100, 103, 105, NA, 110, 112)
months <- seq_along(prices)
print(prices[c(1, 3, 5)])
print(prices[!is.na(prices) & prices > 105])
stopifnot(identical(prices[c(1,3,5)], c(100,105,110)))
plot(months, prices, type = "b", xlab = "Month", ylab = "Price index", col = "#176FBA", pch = 19)

# @scene 2
print(is.na(prices))
print(c(observed = sum(!is.na(prices)), missing = sum(is.na(prices)), mean = mean(prices, na.rm = TRUE)))
stopifnot(sum(is.na(prices)) == 1, is.na(mean(prices)))
