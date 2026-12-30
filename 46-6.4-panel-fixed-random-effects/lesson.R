# ---- 6.4 Panel data fixed and random effects ----
# Educational example: synthetic unless the lesson explicitly cites a data source.
set.seed(42)

# @scene 1
d <- expand.grid(country=factor(LETTERS[1:12]),year=2000:2019)
d$x <- rnorm(nrow(d))+as.integer(d$country)*.1
d$y <- 2*d$x+as.integer(d$country)+rnorm(nrow(d),sd=.5)
stopifnot(!anyDuplicated(d[c("country","year")]))
panel <- plm::pdata.frame(d,index=c("country","year"))
fe <- plm::plm(y~x,data=panel,model="within")
re <- plm::plm(y~x,data=panel,model="random")
print(rbind(FE=coef(fe),RE=coef(re)["x"]))
stopifnot(abs(coef(fe)["x"]-2)<.15)

# @scene 2
print(plm::phtest(fe,re))
barplot(c(FE=coef(fe)[["x"]],RE=coef(re)[["x"]]),col=c("#176FBA","#14816C"),ylab="Slope")
 abline(h=2,lty=2)
stopifnot(all(is.finite(coef(fe))))
