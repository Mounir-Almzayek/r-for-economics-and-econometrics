# ---- 0.4 Lists, factors and data frames ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
market <- data.frame(region = factor(c("A","B","A","B")), month = c(1,1,2,2), price = c(10,12,11,13))
str(market)
print(market)
stopifnot(nrow(market)==4, is.factor(market$region))

# @scene 2
region_a <- market[market$region == "A", ]
report <- list(data = region_a, average = mean(region_a$price))
print(report)
stopifnot(report$average == 10.5)
boxplot(price ~ region, data = market, col = "#B9D7EF", ylab = "Price")
