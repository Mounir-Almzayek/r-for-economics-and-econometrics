# ---- 0.7 Import and clean economic data ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
raw_csv <- "country,year,inflation\nA,2023,5\nA,2024,\nB,2023,7\nB,2024,8"
data <- readr::read_csv(I(raw_csv), col_types = "cid", show_col_types = FALSE)
print(data)
print(readr::problems(data))
stopifnot(nrow(data)==4, nrow(readr::problems(data))==0, sum(is.na(data$inflation))==1)

# @scene 2
clean <- tidyr::drop_na(data, inflation)
print(c(before = nrow(data), after = nrow(clean), missing = sum(is.na(data$inflation))))
stopifnot(nrow(clean)==3)
print(clean)
