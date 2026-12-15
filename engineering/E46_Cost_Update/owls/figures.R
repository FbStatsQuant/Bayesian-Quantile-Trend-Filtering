# Drafts use the compact tables only. Cairo for consistent Unicode labels.
out <- "engineering/E46_Cost_Update/owls"
cost <- read.csv(file.path(out,"cost_scaling.csv"))
shares <- read.csv(file.path(out,"shares_pct.csv"))
sizes <- cost$n
labels <- format(sizes,trim=TRUE,big.mark=",")
ink <- "#17304A"
muted <- "#476078"
rule <- "#DBE4EB"
pal <- c("#006F76","#DC6436","#544391")
canvas <- function(name,w,h,fun) {
  for (ext in c("png","pdf")) {
    file <- file.path(out,paste0(name,".",ext))
    if(ext=="png") png(file,width=w,height=h,units="in",res=220,type="cairo",pointsize=11)
    else cairo_pdf(file,width=w,height=h,pointsize=11)
    par(family="sans",fg=ink,col=ink,col.axis=muted,col.lab=ink,las=1,xaxs="i",yaxs="i",
        tcl=0,mgp=c(2.1,.5,0),lend=1)
    fun()
    dev.off()
  }
}
canvas("scal_time",7.3,4.8,function(){
  par(mar=c(3.6,5,4.6,1.2))
  value <- unlist(cost[grep("[.](low|high)$",names(cost))])
  lower <- floor(log10(min(value,na.rm=TRUE)))
  upper <- ceiling(log10(max(value,na.rm=TRUE)))
  ticks <- 10^(lower:upper)
  plot(NA,xlim=2^c(-.20,4.20)*250,ylim=10^c(lower-.08,upper+.08),log="xy",
       axes=FALSE,xlab="Sample size  n",ylab="")
  abline(h=ticks,col=rule,lwd=.9)
  axis(1,at=sizes,labels=labels,col=NA)
  axis(2,at=ticks,labels=ifelse(ticks>=1000,paste0(ticks/1000," s"),paste0(ticks," ms")),col=NA)
  mtext("Time per retained Gibbs sweep",side=3,line=2.65,adj=0,font=2,cex=1.26)
  mtext("Owls, one core   •   Median and range   •   One Laplace and one HS fit at 4,000",
        side=3,line=1.25,adj=0,col=muted,cex=.86)
  for(i in 1:3) {
    prefix <- c("H","Lap","HS")[i]
    getx <- function(field) cost[[paste0(prefix,".",field)]]
    lo <- getx("low")
    hi <- getx("high")
    # Offset the two dense methods equally on the log axis for visibility.
    x <- sizes*2^c(0,-.042,.042)[i]
    lines(x,getx("median"),lwd=2.3,col=pal[i],lty=c(1,1,2)[i])
    multi <- which(getx("count")>1)
    segments(x[multi],lo[multi],x[multi],hi[multi],col=pal[i],lwd=1.4)
    for(y in list(lo,hi)) segments(x[multi]/1.023,y[multi],x[multi]*1.023,y[multi],col=pal[i],lwd=1.1)
    points(x,getx("median"),pch=c(21,22,24)[i],bg="white",cex=.64,col=pal[i],lwd=1.35)
  }
  legend("topleft",inset=c(.008,.01),bty="n",legend=c("H + P2","Laplace","Horseshoe"),
         col=pal,lty=c(1,1,2),lwd=2,pch=c(21,22,24),pt.bg="white",cex=.9)
})
canvas("scal_breakdown",10,5.7,function(){
  par(mfrow=c(1,2),oma=c(3.2,1,3.6,.3),mar=c(2.7,4.2,2.3,1.4))
  panel <- function(m,labels_y,keys,display,colors,heading) {
    bars <- sapply(seq_along(labels_y),function(i){
      z <- subset(shares,method==m[i] & n==sizes[ceiling(i/2)] &
                    phase==if(m[i]=="H" && i%%2==1) "burn" else "retained")
      z$median[match(keys,z$metric)]
    })
    # Normalise independent medians only for the displayed bar lengths.
    bars <- 100*sweep(bars,2,colSums(bars),"/")
    y <- rev(seq_along(labels_y)+floor((seq_along(labels_y)-1)/2)*.45)
    plot(NA,axes=FALSE,xlim=c(0,100),ylim=c(.37,max(y)+.65),xlab="",ylab="")
    abline(v=seq(0,100,25),col=rule)
    left <- rep(0,length(y))
    for(j in seq_along(keys)){
      right <- left+bars[j,]
      rect(left,y-.37,right,y+.37,col=colors[j],border=NA)
      show <- which(bars[j,]>=15)
      if(length(show)) text((left[show]+right[show])/2,y[show],paste0(round(bars[j,show]),"%"),
           cex=.76,font=2,col=if(j<=2) "white" else ink)
      left <- right
    }
    axis(1,at=seq(0,100,25),labels=paste0(seq(0,100,25),"%"),col=NA,cex.axis=.85)
    axis(2,at=y,labels=labels_y,col=NA,cex.axis=.82)
    mtext(heading,3,adj=0,font=2,line=1,cex=1)
    legend("bottomleft",inset=c(-.11,-.252),xpd=NA,fill=colors,border=NA,legend=display,
           bty="n",ncol=if(length(keys)==6) 3 else 2,cex=.82,x.intersp=.5)
  }
  panel(rep("H",10),paste(rep(labels,each=2),c("B","R")),
        c("move","lines","z","lambda","sigma","other"),
        c("P-MALA","Line draws","z","λ incl. ASIS","σ","Other"),
        c("#22476D","#007978","#F2C36B","#A6C6EC","#ECB3C1","#C9D2DA"),
        "H + P2     /     B  burn-in     R  retained")
  panel(rep(c("Lap","HS"),5),paste(rep(labels,each=2),c("L","H")),
        c("inverse","gaussian","assembly","other"),
        c("Dense inverse","Gaussian draw","Assembly","Other"),
        c("#544391","#B64E27","#F2C36B","#C9D2DA"),
        "Onizuka     /     L  Laplace     H  horseshoe")
  mtext("Where sweep time goes",side=3,outer=TRUE,adj=0,line=1.65,font=2,cex=1.25)
  mtext("Median shares scaled to 100% per bar. Both Onizuka series exclude warm-up. Setup is separate.",
        side=3,outer=TRUE,adj=0,line=.35,cex=.88,col=muted)
})
