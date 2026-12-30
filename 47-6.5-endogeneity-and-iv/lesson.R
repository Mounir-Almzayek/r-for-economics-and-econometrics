# ---- 6.5 Endogeneity and instrumental variables ----
# Educational example: synthetic unless the lesson explicitly cites a data source.
set.seed(42)

# @scene 1
n <- 1000
z <- rnorm(n); u <- rnorm(n); price <- 2*z+u+rnorm(n)
demand <- -1.5*price+2*u+rnorm(n)
d <- data.frame(demand,price,z)
ols <- lm(demand~price,data=d)
iv <- fixest::feols(demand~1|price~z,data=d)
print(coef(ols)); print(coef(iv)); print(fixest::fitstat(iv,~ivf1))
stopifnot(abs(coef(iv)[["fit_price"]]+1.5)<.2)

# @scene 2
values <- c(OLS=coef(ols)[["price"]],IV=coef(iv)[["fit_price"]],truth=-1.5)
print(values)
stopifnot(abs(values["IV"]-values["truth"])<abs(values["OLS"]-values["truth"]))
barplot(values,col=c("#A8B6C7","#176FBA","#14816C"),ylab="Price coefficient")
