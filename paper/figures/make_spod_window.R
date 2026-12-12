# Run Rscript --vanilla paper/figures/make_spod_window.R from the repository root.
script <- sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value=TRUE))
out <- dirname(normalizePath(script))
read_fits <- function(job, n, missing) {
  path <- file.path(out, "../../engineering/E45_SPod_1Hz_Window",
                    paste0("results_", job), "fits.csv.gz")
  d <- read.csv(path)
  stopifnot(nrow(d)==n, sum(!d$observed)==missing, all(diff(d$sec)==1L))
  d$minute <- d$sec/60  # minutes from 13:10 for both files
  d$y[!d$observed] <- NA_real_
  d
}
short <- read_fits(3265072, 3000L, 0L)
long <- read_fits(3248670, 7200L, 120L)
stopifnot(identical(short$y, long$y[601:3600]), short$sec[which.max(short$y)]==1753)
# Check the contribution of the two four-minute close-ups to the loss difference.
loss <- function(fit) {
  u <- long$y - fit
  u * (0.05 - (u < 0))
}
delta <- loss(long$H_t05_fit) - loss(long$ADMM_t05_fit)
near <- with(long, (minute >= 28 & minute < 32) | (minute >= 61 & minute < 65))
stopifnot(sum(near)==480, round(100*sum(delta[near])/sum(delta,na.rm=TRUE))==36)
ink <- "#263544"; grey <- "#414954"; grid <- "#DBE1E6"
data_col <- "#858E98"; pm <- "#125D98"; band <- "#8BC5EA"; admm <- "#BF4908"
clock <- function(x) sprintf("%02d:%02d", 13+(x+10)%/%60, (x+10)%%60)

draw <- function(d, levels, file, two_hours=FALSE) {
  height <- 63 + 182*length(levels)
  cairo_pdf(file.path(out, file), width=10, height=height/72, pointsize=13)
  on.exit(dev.off())
  par(mar=rep(0,4), xaxs="i", yaxs="i", family="sans", lend="butt", col=ink)
  plot.new()
  plot.window(c(0,720),c(0,height))
  label <- function(x,y,s,...) text(x,y,s,adj=c(0,.5),col=grey,...)
  key <- function(x,name,colour,lty=1) {
    segments(x,height-14,x+23,height-14,col=colour,lwd=2.4,lty=lty)
    label(x+29,height-14,name)
  }
  key(14,"PID reading",data_col)
  key(167,"Posterior mean",pm)
  rect(354,height-20,376,height-8,col=band,border=NA)
  label(382,height-14,"95% pointwise interval")
  key(589,"ADMM",admm,"43")
  label(9,height-45,"PID counts",font=2)
  text(251,height-45,if(two_hours) "Two hours" else "50 minutes",font=2)
  text(581,height-45,"Fitted baselines near the peaks",font=2)
  for (j in seq_along(levels)) {
    q <- levels[j]
    bottom <- 29+(length(levels)-j)*182
    get_curve <- function(method,what) d[[sprintf("%s_t%02d_%s",method,q,what)]]
    m <- get_curve("H","fit"); a <- get_curve("ADMM","fit")
    lo <- get_curve("H","lo"); hi <- get_curve("H","hi")
    panel <- function(x0,w,xlim,xt,detail=FALSE,yticks=TRUE) {
      ylim <- if (detail) c(1380,1555) else c(1360,1925)
      yt <- if (detail) seq(1400,1550,50) else seq(1400,1900,100)
      X <- function(x) x0+w*(x-xlim[1])/diff(xlim)
      Y <- function(y) bottom+143*(y-ylim[1])/diff(ylim)
      ix <- which(d$minute >= xlim[1] & d$minute <= xlim[2])
      xx <- X(d$minute[ix])
      segments(x0,Y(yt),x0+w,Y(yt),col=grid,lwd=.75)
      if (yticks) text(x0-7,Y(yt),yt,adj=c(1,.5),col=grey,cex=.93)
      segments(X(xt),bottom-4,X(xt),bottom,col=grey)
      text(X(xt),bottom-16,clock(xt),cex=.92,col=grey)
      clip(x0,x0+w,bottom,bottom+143)
      if (!detail) {
        lines(xx,Y(d$y[ix]),col=data_col,lwd=.85)
        if (two_hours) {
          gap <- which(!d$observed[ix])
          segments(xx[gap],bottom,xx[gap],bottom+5,col=ink,lwd=.65)
        }
      }
      polygon(c(xx,rev(xx)),Y(c(lo[ix],rev(hi[ix]))),border=NA,col=band)
      lines(xx,Y(m[ix]),col=pm,lwd=if(detail) 1.9 else 1.65)
      lines(xx,Y(a[ix]),col=admm,lwd=1.85,lty="43")
      clip(0,720,0,height)
    }
    if (two_hours) {
      panel(44,350,c(0,120),seq(0,120,30))
      panel(467,112,c(28,32),c(29,31),TRUE)
      panel(595,112,c(61,65),c(62,64),TRUE,FALSE)
    } else {
      panel(44,350,c(10,60),seq(10,60,10))
      panel(467,234,c(28,32),seq(28,32,2),TRUE)
    }
    label(51,bottom+119,bquote(tau == .(sprintf("%.2f",q/100))),cex=1.06)
  }
}
draw(short,c(1,5),"spod_window.pdf")
draw(short,10,"spod_window_t10.pdf")
draw(long,5,"spod_two_hours.pdf",TRUE)
