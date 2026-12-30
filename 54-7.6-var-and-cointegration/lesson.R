# ---- 7.6 VAR and cointegration ----
# Educational example: synthetic unless the lesson explicitly cites a data source.
set.seed(42)

# @scene 1
n <- 180
z <- matrix(0,n,2); colnames(z) <- c("growth","inflation")
for(i in 2:n) z[i,] <- c(.45*z[i-1,1]+.15*z[i-1,2],.1*z[i-1,1]+.4*z[i-1,2])+rnorm(2,sd=.7)
train <- z[1:160,]
sel <- vars::VARselect(train,lag.max=4,type="const"); print(sel$selection)
fit <- vars::VAR(train,p=as.integer(sel$selection["SC(n)"]),type="const")
print(vars::roots(fit)); print(head(predict(fit,n.ahead=20)$fcst$growth))
stopifnot(all(vars::roots(fit)<1),length(predict(fit,n.ahead=20)$fcst)==2)

# @scene 2
trend <- cumsum(rnorm(160))
coin <- cbind(level1=trend+rnorm(160,sd=.4),level2=trend+rnorm(160,sd=.4))
jo <- urca::ca.jo(coin,type="trace",ecdet="const",K=2)
print(summary(jo))
vecm <- vars::vec2var(jo,r=1)
print(head(predict(vecm,n.ahead=4)$fcst$level1))
matplot(coin,type="l",lty=1,col=c("#176FBA","#14816C"),xlab="Period",ylab="Synthetic level"); legend("topleft",colnames(coin),lty=1,col=c("#176FBA","#14816C"),bty="n")
