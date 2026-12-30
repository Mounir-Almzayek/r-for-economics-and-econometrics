# ---- 7.5 ARIMA and SARIMA ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
y <- datasets::AirPassengers
train <- window(y,end=c(1959,12)); test <- window(y,start=c(1960,1))
model <- forecast::auto.arima(train,seasonal=TRUE,stepwise=TRUE,approximation=FALSE)
print(model); pred <- forecast::forecast(model,h=length(test))
print(forecast::accuracy(pred,test))
stopifnot(length(pred$mean)==length(test),all(is.finite(pred$mean)))

# @scene 2
forecast::checkresiduals(model,plot=FALSE)
plot(pred,main="SARIMA forecast",ylab="Monthly demand"); lines(test,col="#C26C3B",lwd=2)
print(head(data.frame(actual=as.numeric(test),forecast=as.numeric(pred$mean))))
stopifnot(all(is.finite(resid(model))))
