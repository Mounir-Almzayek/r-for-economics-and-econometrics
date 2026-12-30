# ---- 0.9 Visualize and describe data ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
prices <- data.frame(year=2019:2024, index=c(100,103,109,114,120,125))
print(ggplot2::ggplot(prices, ggplot2::aes(year,index)) + ggplot2::geom_line(colour="#176FBA", linewidth=1.2) + ggplot2::geom_point() + ggplot2::labs(x="Year",y="Price index (2019=100)") + ggplot2::theme_minimal())
print(prices)
stopifnot(prices$index[1]==100)

# @scene 2
print(summary(prices$index))
print(quantile(prices$index, c(.25,.5,.75)))
stopifnot(median(prices$index)==111.5)
boxplot(prices$index, col="#B9D7EF", ylab="Price index")
