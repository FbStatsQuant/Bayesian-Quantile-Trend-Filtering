# From the repository root: Rscript --vanilla paper/figures/make_scalability.R
# Adapted from engineering/E46_Cost_Update/owls/figures.R. Only the retained
# phase enters these plots, as in Table 4. Use the unrounded summaries.
script <- sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value=TRUE))
out <- dirname(normalizePath(script))
src <- file.path(out, "../../engineering/E46_Cost_Update/owls")
cost <- read.csv(file.path(src, "cost_scaling.csv"))
shares <- subset(read.csv(file.path(src, "shares_pct.csv")), phase=="retained")
sizes <- cost$n
labels <- format(sizes, trim=TRUE)
stopifnot(all(sizes==250*2^(0:4)), all(cost$H.count==3),
          all(cost$Lap.count==c(3,3,3,2,1)), all(cost$HS.count==cost$Lap.count))
ink <- "#303b48"
grid <- "#d1d7dd"
blue <- "#1463a3"
orange <- "#c34b07"
green <- "#007b64"

canvas <- function(file, w, h, draw) {
  # Opaque PDF pages can share a manuscript page without transparency groups.
  grDevices::pdf(file.path(out, file), width=w/72, height=h/72, pointsize=11,
                 family="Helvetica", useDingbats=FALSE, title="")
  on.exit(dev.off())
  par(mar=rep(0,4), xaxs="i", yaxs="i", lend=1, col=ink)
  plot.new()
  plot.window(c(0,w), c(0,h))
  draw()
}

canvas("scal_time.pdf", 390, 208, function() {
  X <- function(n) 68 + 76*log2(n/250)
  Y <- function(ms) 39 + 163*log(ms/3)/log(30000/3)
  ticks <- c(5,20,100,500,2000,10000,30000)
  segments(52,Y(ticks),388,Y(ticks),col=grid,lwd=.7)
  text(47,Y(ticks),format(ticks,trim=TRUE),adj=c(1,.5))
  text(7,120,"Time per sweep (ms)",srt=90)
  text(X(sizes),26,labels)
  text(220,8,expression(paste("Sample size  ",italic(n))))
  cols <- c(green,blue,orange)
  symbols <- c(21,22,24)
  types <- c(1,1,2)
  for(i in 1:3) {
    field <- function(s) cost[[paste0(c("H","Lap","HS")[i],".",s)]]
    # Equal offsets either side of the log tick separate the two dense fits.
    x <- X(sizes)+c(0,-4.5,4.5)[i]
    y <- Y(field("median"))
    lines(x,y,lty=types[i],lwd=1.65,col=cols[i])
    k <- which(field("count")>1)
    lo <- Y(field("low")[k])
    hi <- Y(field("high")[k])
    segments(x[k],lo,x[k],hi,col=cols[i],lwd=1.3)
    for (end in list(lo,hi)) segments(x[k]-3.4,end,x[k]+3.4,end,col=cols[i],lwd=1)
    points(x,y,pch=symbols[i],cex=.78,col=cols[i],bg="white",lwd=1.5)
  }
  rect(52,163,160,207,col="white",border=NA)
  legend(51,204,legend=c("Bayesian-PMALA","Laplace","Horseshoe"),
         col=cols,lwd=1.65,lty=types,pch=symbols,pt.bg="white",pt.cex=.85,
         bty="n",bg="white",text.col=ink,y.intersp=1.05,cex=.96)
})

# Each component is the median of its within-fit shares. Rescale only for
# the stacked bars, since component medians need not sum to exactly 100.
components <- function(method, keys) {
  bars <- vapply(sizes,function(size) {
    d <- shares[shares$method==method & shares$n==size,]
    stopifnot(setequal(d$metric,keys), !anyDuplicated(d$metric))
    d$median[match(keys,d$metric)]
  },numeric(length(keys)))
  stopifnot(all(abs(colSums(bars)-100)<1))
  100*sweep(bars,2,colSums(bars),"/")
}

canvas("scal_breakdown.pdf",468,197,function() {
  Y <- function(p) 64+1.26*p
  ticks <- seq(0,100,25)
  text(7,127,"Share of sweep time (%)",srt=90)
  text(33,Y(ticks),ticks,adj=c(1,.5))
  text(251,36,expression(paste("Sample size  ",italic(n))))
  for(left in c(39,261)) {
    segments(left,Y(ticks),left+205,Y(ticks),col=grid,lwd=.8)
    text(left+seq(20.5,184.5,41),52,labels,cex=.96)
  }
  bar <- function(x,half,mat,cols) {
    bottom <- rep(0,length(x))
    for (i in seq_len(nrow(mat))) {
      top <- bottom+mat[i,]
      rect(x-half,Y(bottom),x+half,Y(top),col=cols[i],border=NA)
      bottom <- top
    }
  }
  key <- function(x,y,col,lab) {
    rect(x,y-3.7,x+7.4,y+3.7,col=col,border=NA)
    text(x+11,y,lab,adj=c(0,.5),cex=.95)
  }
  pm <- c("#214d75", "#13877e", "#f1bd5d", "#97bddb", "#a76991", "#c7cdd4")
  oz <- c("#57488a", "#bb5120", "#f1bd5d", "#c7cdd4")
  bar(39+seq(20.5,184.5,41),13,
      components("H",c("move","lines","lambda","z","sigma","other")),pm)
  keys <- c("inverse","gaussian","assembly","other")
  for (i in 1:2) bar(261+seq(20.5,184.5,41)+c(-8,8)[i],7,
                    components(c("Lap","HS")[i],keys),oz)
  key(39,21,pm[1],"P-MALA move")
  key(128,21,pm[2],"Line draws")
  key(198,21,pm[3],expression(lambda))
  key(39,7,pm[4],expression(italic(z)))
  key(128,7,pm[5],expression(sigma))
  key(198,7,pm[6],"Other")
  key(261,21,oz[1],"Dense inverse")
  key(363,21,oz[2],"Gaussian draw")
  key(261,7,oz[3],"Matrix assembly")
  key(363,7,oz[4],"Other")
})
