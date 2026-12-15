# Build display tables from the checked, compact Owls CSVs alone.
out <- "engineering/E46_Cost_Update/owls"
input <- function(name) read.csv(file.path(out,paste0(name,".csv")))
write <- function(x,name) write.csv(x,file.path(out,paste0(name,".csv")),row.names=FALSE,na="")
h <- input("H_phases")
oz <- input("Onizuka_phases")
fits <- input("fits")
ns <- c(250,500,1000,2000,4000)
methods <- c("H","Lap","HS")
retained <- rbind(subset(h,phase=="retained",c(method,n,rep,ms)),
                  subset(oz,phase=="retained",c(method,n,rep,ms)))
rstats <- function(x) {
  if(!length(x)) return(c(median=NA,low=NA,high=NA,count=0))
  c(median=median(x),low=min(x),high=max(x),count=length(x))
}
cost <- do.call(rbind,lapply(ns,function(size) {
  vals <- lapply(methods,function(key) rstats(with(retained,ms[method==key & n==size])))
  names(vals) <- methods
  data.frame(n=size,as.list(unlist(vals)),Lap_ratio=unname(vals$Lap[1]/vals$H[1]),
             HS_ratio=unname(vals$HS[1]/vals$H[1]))
}))
write(cost,"cost_scaling")
fmt <- function(x,places=if(x<100) 2L else 1L) {
  if(is.na(x)) return("--")
  gsub(",","{,}",formatC(x,format="f",digits=places,big.mark=","),fixed=TRUE)
}
latex <- unlist(lapply(seq_len(nrow(cost)),function(i) {
  row <- cost[i,]
  entries <- vapply(methods,function(key) fmt(row[[paste0(key,".median")]]),"")
  ranges <- vapply(methods,function(key) {
    count <- row[[paste0(key,".count")]]
    if(count==0) return("--")
    if(count==1) return("$^{\\dagger}$")
    digits <- if(row[[paste0(key,".median")]]<100) 2L else 1L
    paste0("(",fmt(row[[paste0(key,".low")]],digits),"--",fmt(row[[paste0(key,".high")]],digits),")")
  },"")
  c(paste0(paste(c(fmt(row$n,0),entries,fmt(row$Lap_ratio,1),fmt(row$HS_ratio,1)),collapse=" & ")," \\\\"),
    paste0(" & ",paste(ranges,collapse=" & ")," & & \\\\"),
    if(i<nrow(cost)) "\\addlinespace")
}))
writeLines(latex,file.path(out,"cost_scaling_body.tex"))
# Keep component-wise medians unnormalised. Ranges are across replications.
summarise <- function(df,keys,cols) {
  groups <- split(df,df[keys],drop=TRUE)
  do.call(rbind,lapply(groups,function(x) {
    v <- sapply(cols,function(k) rstats(na.omit(x[[k]])))
    cbind(x[rep(1,length(cols)),keys,drop=FALSE],metric=cols,as.data.frame(t(v)))
  }))
}
h$lambda <- h$lambda+h$asis
h$asis <- NULL
shares <- function(d,cols) {
  d[cols] <- 100*d[cols]/d$ms
  stopifnot(max(abs(rowSums(d[cols])-100))<1e-6)
  summarise(d,c("method","n","phase"),cols)
}
pct <- rbind(shares(h,c("move","lines","z","lambda","sigma","other")),
             shares(oz,c("assembly","inverse","gaussian","other")))
write(pct,"shares_pct")
write(rbind(summarise(h,c("method","n","phase"),c("ms","q")),
            summarise(oz,c("method","n","phase"),"ms")),"sweep_summary")
write(summarise(fits,c("method","n"),c("load_s","kernel_s","setup_s","basis_s",
                                      "eigen_s","pilot_s","refresh_s","wall")),"setup_summary")
print(cost)
