# ---- 0.8 Transform and join data ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
gdp <- data.frame(country=c("A","A","B"), year=c(2023,2024,2023), gdp=c(100,108,120))
cpi <- data.frame(country=c("A","A","B"), year=c(2023,2024,2023), cpi=c(101,107,110))
stopifnot(!anyDuplicated(gdp[c("country","year")]), !anyDuplicated(cpi[c("country","year")]))
joined <- dplyr::left_join(gdp, cpi, by=c("country","year"), relationship="one-to-one")
print(joined)
stopifnot(nrow(joined)==3)

# @scene 2
summary_table <- joined |> dplyr::group_by(country) |> dplyr::summarise(mean_gdp=mean(gdp), mean_cpi=mean(cpi), .groups="drop")
print(summary_table)
stopifnot(summary_table$mean_gdp[summary_table$country=="A"]==104)
print(tidyr::pivot_longer(joined, cols=c(gdp,cpi), names_to="indicator"))
