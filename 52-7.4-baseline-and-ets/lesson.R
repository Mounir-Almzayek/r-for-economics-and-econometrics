# ---- 7.4 Baseline and exponential smoothing ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
y <- datasets::AirPassengers
train <- window(y,end=c(1959,12)); test <- window(y,start=c(1960,1))
base <- forecast::snaive(train,h=length(test))
ets <- forecast::forecast(forecast::ets(train),h=length(test))
print(forecast::accuracy(base,test)); print(forecast::accuracy(ets,test))
stopifnot(length(base$mean)==length(test),end(train)[1]==1959,start(test)[1]==1960)

# @scene 2
plot(ets,main="ETS forecast and held-out demand",xlab="Year",ylab="Passengers (thousands)")
lines(test,col="#C26C3B",lwd=2); lines(base$mean,col="#14816C",lty=2,lwd=2)
print(head(data.frame(actual=as.numeric(test),ETS=as.numeric(ets$mean),seasonal_naive=as.numeric(base$mean))))
stopifnot(all(is.finite(ets$mean)))
