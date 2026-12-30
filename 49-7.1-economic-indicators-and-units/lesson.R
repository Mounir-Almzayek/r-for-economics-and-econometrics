# ---- 7.1 Official economic indicators and units ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
d <- read.csv("data/wdi-1985-2023.csv",na.strings="NA")
stopifnot(!anyDuplicated(d[c("iso2c","year")]),all(d$year %in% 1985:2023))
print(head(d,4)); print(colSums(is.na(d)))
print(subset(d,year==2023,select=c(country,gdp_growth,inflation,unemployment,exchange)))

# @scene 2
can <- subset(d,iso2c=="CA"); can <- can[order(can$year),]
par(mfrow=c(2,1),mar=c(4,4,2,1))
plot(can$year,can$cpi,type="l",col="#176FBA",xlab="Year",ylab="CPI (2010=100)")
plot(can$year,can$inflation,type="l",col="#14816C",xlab="Year",ylab="Inflation (%)"); par(mfrow=c(1,1))
print(tail(can[c("year","cpi","inflation")],5)); stopifnot(all(diff(can$year)==1))
