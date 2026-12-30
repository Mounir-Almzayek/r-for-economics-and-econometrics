# ---- 8.3 Capstone: forecasting an actual macro indicator ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
d <- read.csv("data/wdi-1985-2023.csv",na.strings="NA")
can <- subset(d,iso2c=="CA"); can <- can[order(can$year),]
stopifnot(all(diff(can$year)==1),all(is.finite(can$inflation)))
y <- ts(can$inflation,start=min(can$year),frequency=1)
train <- window(y,end=2019); test <- window(y,start=2020)
p_naive <- forecast::naive(train,h=length(test))
p_ets <- forecast::forecast(forecast::ets(train),h=length(test))
p_arima <- forecast::forecast(forecast::auto.arima(train,seasonal=FALSE),h=length(test))
# Model selection on rolling training data only.
e1 <- forecast::tsCV(train,forecast::naive,h=1,initial=15)
e2 <- forecast::tsCV(train,function(x,h) forecast::forecast(forecast::ets(x),h=h),h=1,initial=15)
e3 <- forecast::tsCV(train,function(x,h) forecast::forecast(forecast::auto.arima(x,seasonal=FALSE),h=h),h=1,initial=15)
ok <- is.finite(e1)&is.finite(e2)&is.finite(e3); stopifnot(sum(ok)>5)
cv <- c(naive=sqrt(mean(e1[ok]^2)),ETS=sqrt(mean(e2[ok]^2)),ARIMA=sqrt(mean(e3[ok]^2)))
print(cv); chosen <- names(which.min(cv)); print(chosen)

# @scene 2
models <- list(naive=p_naive,ETS=p_ets,ARIMA=p_arima)
perf <- t(vapply(models,function(f) {
 e <- as.numeric(test)-as.numeric(f$mean)
 den <- mean(abs(diff(train)))
 c(MAE=mean(abs(e)),RMSE=sqrt(mean(e^2)),MASE=if(den>0)mean(abs(e))/den else NA_real_,
 coverage95=mean(as.numeric(test)>=f$lower[,2]&as.numeric(test)<=f$upper[,2]))
},numeric(4)))
print(perf); stopifnot(all(is.finite(perf)),length(test)==4)
best <- models[[chosen]]
plot(best,main=paste("Canada inflation forecast:",chosen),ylab="Annual inflation (%)"); lines(test,col="#C26C3B",lwd=2)
print(data.frame(year=2020:2023,actual=as.numeric(test),forecast=as.numeric(best$mean),lower95=best$lower[,2],upper95=best$upper[,2]))
