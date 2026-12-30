# ---- 6.3 Categorical variables and interactions ----
# Educational example: synthetic unless the lesson explicitly cites a data source.
set.seed(42)

# @scene 1
n <- 160
d <- data.frame(region=factor(rep(c("Urban","Rural"),each=n/2)),price=runif(n,5,20))
d$sales <- 40-1.1*d$price+ifelse(d$region=="Urban",8-.4*d$price,0)+rnorm(n,sd=2)
fit <- lm(sales~price*region,data=d)
print(levels(d$region))
 print(coef(fit))
 print(head(model.matrix(fit),4))
stopifnot(qr(model.matrix(fit),LAPACK=FALSE)$rank==ncol(model.matrix(fit)))

# @scene 2
grid <- expand.grid(price=seq(5,20,length.out=30),region=levels(d$region))
 grid$y <- predict(fit,newdata=grid)
print(ggplot2::ggplot(grid,ggplot2::aes(price,y,colour=region))+ggplot2::geom_line(linewidth=1.2)+ggplot2::labs(y="Predicted sales")+ggplot2::theme_minimal())
print(head(grid))
 stopifnot(all(is.finite(grid$y)))
