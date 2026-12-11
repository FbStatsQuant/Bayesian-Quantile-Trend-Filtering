f <- "applications/Air Quality/S08_2018-06-15.csv"
x <- read.csv(f, check.names=FALSE, na.strings=c("N/A","NA"))
t <- as.POSIXct(x$TimeStamp, format="%m/%d/%Y %H:%M:%S", tz="UTC")
grid <- seq(as.POSIXct("2018-06-15 13:10:00", tz="UTC"), by=1, length.out=7200)
m <- match(grid, t)
out <- data.frame(time=format(grid, "%H:%M:%S"),
                  sec=seq_len(7200)-1,
                  d_pid=x[["d PID (counts)"]][m],
                  j_pid=x[["j PID (counts)"]][m])
out$missing_d <- as.integer(is.na(out$d_pid)); out$missing_j <- as.integer(is.na(out$j_pid))
write.csv(out, "_local/tmp/air_plots/spod_s08_2018-06-15_1310-1510_1hz.csv", row.names=FALSE)
r <- rle(out$missing_d); e <- cumsum(r$lengths); s <- e - r$lengths + 1
cat("rows:", nrow(out), " observed d:", sum(!out$missing_d), " observed j:", sum(!out$missing_j), "\n")
for (i in which(r$values==1)) cat("gap d:", out$time[s[i]], "-", out$time[e[i]], "(", r$lengths[i], "s)\n")
cat("dup timestamps in file:", sum(duplicated(t[!is.na(t)])), "\n")
print(summary(out$d_pid)); print(summary(out$j_pid)); cat("cor d,j:", cor(out$d_pid,out$j_pid,use="complete"), "\n")
png("_local/tmp/air_plots/spod_chunk.png", width=1500, height=850, res=130)
par(mfrow=c(2,1), mar=c(4,4.5,2.2,1))
h <- 13+10/60 + out$sec/3600
for (s_ in c("d","j")) { y <- out[[paste0(s_,"_pid")]]
  plot(h, y, type="l", lwd=0.4, col=if (s_=="d") "grey20" else "darkorange3", xlab="hour (June 15, 2018)", ylab="PID counts",
       main=sprintf("SPod S08 sensor %s, raw 1 Hz, 13:10-15:10 (observed %s of 7,200)", s_, format(sum(!is.na(y)), big.mark=",")))
  if (any(is.na(y))) rug(h[is.na(y)], col="red") }
dev.off()
