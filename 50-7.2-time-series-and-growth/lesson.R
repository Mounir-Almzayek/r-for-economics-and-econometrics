# ---- 7.2 Time series, trend, seasonality and growth ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
y <- datasets::AirPassengers
print(start(y)); print(end(y)); print(frequency(y)); stopifnot(frequency(y)==12,length(y)==144)
plot(y,col="#176FBA",main="Monthly international air passengers",ylab="Thousands")

# @scene 2
decomp <- stl(log(y),s.window="periodic")
growth <- 100*(as.numeric(y[-1])/as.numeric(y[-length(y)])-1)
print(head(growth,6)); print(head(100*diff(log(y)),6))
stopifnot(length(growth)==143)
plot(decomp,col="#176FBA")
