# ---- 0.2 Variables, types and operators ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
quantity <- 100L
price <- 12
cost <- 850
revenue <- quantity * price
profit <- revenue - cost
print(c(revenue = revenue, cost = cost, profit = profit))
stopifnot(profit == 350)
barplot(c(revenue, cost, profit), names.arg = c("Revenue", "Cost", "Profit"), col = c("#176FBA", "#A8B6C7", "#14816C"), ylab = "Currency units")

# @scene 2
print(c(quantity = typeof(quantity), price = typeof(price), label = typeof("Retail")))
profitable <- profit > 0
print(profitable)
stopifnot(is.logical(profitable), profitable)
