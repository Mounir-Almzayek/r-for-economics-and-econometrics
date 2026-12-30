# ---- 7.7 Forecast evaluation and scenarios ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
y <- datasets::AirPassengers
train <- window(y,end=c(1959,12))
 holdout <- window(y,start=c(1960,1))
err_base <- forecast::tsCV(train,forecast::snaive,h=1,initial=36)
err_ets <- forecast::tsCV(train,function(x,h) forecast::forecast(forecast::ets(x),h=h),h=1,initial=36)
valid <- is.finite(err_base)&is.finite(err_ets)
cv_rmse <- c(seasonal_naive=sqrt(mean(err_base[valid]^2)),ETS=sqrt(mean(err_ets[valid]^2)))
print(cv_rmse)
 stopifnot(sum(valid)>30,all(is.finite(cv_rmse)))

# @scene 2
chosen <- names(which.min(cv_rmse))
fit <- if(chosen=="ETS") forecast::forecast(forecast::ets(train),h=length(holdout)) else forecast::snaive(train,h=length(holdout))
errors <- as.numeric(holdout)-as.numeric(fit$mean)
denom <- mean(abs(diff(train,lag=12)))
mase <- if(denom>0) mean(abs(errors))/denom else NA_real_
coverage <- mean(as.numeric(holdout)>=fit$lower[,2]&as.numeric(holdout)<=fit$upper[,2])
print(c(model=chosen))
 print(c(MAE=mean(abs(errors)),RMSE=sqrt(mean(errors^2)),MASE=mase,interval95_coverage=coverage))
stopifnot(coverage>=0,coverage<=1,all(is.finite(errors)))
plot(fit,main="Chosen forecast and final holdout",ylab="Demand")
 lines(holdout,col="#C26C3B",lwd=2)
