# E45c (Felipe 12-11): the 50-min window 13:20:00-14:09:59 = rows sec 600-3599 of the committed E45 file (sha 73279b96...), written verbatim
# (same columns; sec keeps the E45 numbering). Asserts 0 missing seconds for sensor d. Usage (from data/): Rscript --vanilla e45c_subset.R
x <- read.csv("spod_s08_2018-06-15_1310-1510_1hz.csv", colClasses = c(time = "character"))
stopifnot(unname(tools::sha256sum("spod_s08_2018-06-15_1310-1510_1hz.csv")) == "73279b96f9f4fdb012ae0de655d95b006dae88989364fa64fe9f14956b713239")
s <- x[x$sec >= 600 & x$sec <= 3599, ]
stopifnot(nrow(s) == 3000L, s$time[1] == "13:20:00", s$time[3000] == "14:09:59", sum(s$missing_d) == 0L, !anyNA(s$d_pid))
write.csv(s, "spod_s08_2018-06-15_1320-1410_1hz.csv", row.names = FALSE)
cat("sha256", tools::sha256sum("spod_s08_2018-06-15_1320-1410_1hz.csv"), "\n")
