# Run with Rscript --vanilla paper/figures/make_interior_ratios.R from the repository root.
script <- sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE))
out <- dirname(normalizePath(script))
d <- read.csv(file.path(out, "../../engineering/E39_Production/results_3242470/compare_vs_s.csv"))
stopifnot(nrow(d)==90,all(table(d$baseline,d$n,d$tau,d$noise)==1))
colours <- c(LAP="#1463a3", HS="#c34b07", ADMM="#007b64")
grey <- "#414954"
noises <- c("Normal","Beta","Mixed")
symbols <- c(16,17,15)
levels <- sort(unique(d$tau))
sets <- sort(unique(d$n))
g <- do.call(rbind,lapply(names(colours), function(m) {
  v <- d[[paste0("ratio_ours_",m)]]
  stopifnot(isTRUE(all.equal(v,d$ours_MSE / d[[paste0(m,"_MSE")]])))
  data.frame(d[,1:4],method=m,value=v)
}))
stopifnot(nrow(g)==270, sum(g$value<0.09)==4)
drawplot <- function() {
 par(mar=rep(0,4),xaxs="i",yaxs="i",family="sans",lend=1)
 plot.new()
 plot.window(xlim=c(0,720),ylim=c(0,504))
 x <- c(58,289,520)
 w <- 196
 h <- 161
 bottom <- c(275,64)
 Y <- function(v) h*log(v/.086)/log(2.19/.086)
 lab <- function(x,y,z,...) text(x,y,z,...)
 lab(6,486,"MSE ratio",font=2,adj=c(0,.5),cex=1.10,col=grey)
 for (j in 1:3) {
   xp <- c(116,207,313)[j]
   segments(xp,486,xp+15,486,col=colours[j],lwd=4)
   lab(xp+22,486,c("Laplace","Horseshoe","ADMM")[j],adj=c(0,.5),cex=1.04,col=grey)
   xp <- c(428,526,597)[j]
   points(xp,486,pch=symbols[j],cex=1.13,col=grey)
   lab(xp+11,486,c("Gaussian","Beta","Mixed normal")[j],adj=c(0,.5),cex=1.04,col=grey)
 }
 for (j in 1:3) {
   lab(x[j]+w/2,455,c(expression(italic(n)==500),expression(italic(n)==1000),expression(italic(n)==2000))[j],col="#202936",cex=1.2)
   for (i in 1:2) {
     sig <- c("VS","S")[i]
     p <- subset(g,n==sets[j] & baseline==sig)
     x0 <- x[j]; y0 <- bottom[i]
     X <- function(k) x0+w*(k-.5)/5
     if (j==1) lab(9,y0+h*.51,sig,cex=1.11,font=2,col="#202936")
     for (band in c(2,4)) rect(X(band-.5),y0+Y(.1),X(band+.5),y0+Y(2),col="#f1f4f7",border=NA)
     for (v in c(.1,.25,.5,1,2)) {
       yp <- y0+Y(v)
       segments(x0,yp,x0+w,yp,lwd=if(v==1)1.4 else .7,col=if(v==1)"#606b77" else "#d1d7dd")
       if (j==1) lab(x0-6,yp,as.character(v),adj=c(1,.5),cex=.98,col=grey,font=if(v==1)2 else 1)
     }
     for(k in 1:5) lab(X(k),y0-if(i==1)28 else 13,sprintf("%.2f",levels[k]),col=grey,cex=.99)
     xx <- X(match(p$tau,levels))+(match(p$method,names(colours))-2)*12.2+(match(p$noise,noises)-2)*4.1
     yy <- y0+Y(p$value)
     ok <- p$value>=.09
     points(xx[ok],yy[ok],col=colours[p$method[ok]],pch=symbols[match(p$noise[ok],noises)],cex=.82)
     for(k in which(!ok)) {
       stopifnot(p$method[k]=="ADMM",p$noise[k]=="Beta")
       arrows(xx[k],y0+7,xx[k],y0-2,length=.045,angle=30,lwd=1.2,col=colours[3])
       lab(xx[k],y0-11,sprintf("%.4f",p$value[k]),cex=.82,col=colours[3])
     }
   }
 }
 lab(386,22,expression(paste("Quantile level  ",tau)),col=grey,cex=1.15)
}
cairo_pdf(file.path(out, "interior_ratios.pdf"),width=10,height=7,pointsize=12)
drawplot()
dev.off()
