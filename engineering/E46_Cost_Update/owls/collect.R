# Run via unit.sh after the queue. No fits or historical values in the builder.
options(stringsAsFactors=FALSE)
out <- "engineering/E46_Cost_Update/owls"
w <- "_local/tmp/e46"
jobs <- file.path(w,"jobs")
source(file.path(w,"code/engineering/E31_Engines/common_cycle.R"))
sha <- function(x) digest::digest(x,algo="sha256")
write <- function(d,name) write.csv(d,file.path(out,paste0(name,".csv")),row.names=FALSE,na="")
read <- function(p) jsonlite::fromJSON(p,simplifyVector=TRUE)
records <- lapply(list.files(jobs,pattern="^(pilot|grid|reference)-.*json$",full.names=TRUE),read)
stopifnot(length(records)==45L)
dirs <- list.dirs(jobs,recursive=FALSE)
logbook <- do.call(rbind,lapply(dirs,function(d) {
  if(!file.exists(file.path(d,"result.json"))) return(NULL)
  r <- read(file.path(d,"result.json"))
  s <- read.csv(file.path(d,"load.csv"))
  delta <- function(x) tail(x,1)-x[1]
  rule <- if(!is.null(r$rule)) r$rule else if(r$wrapper=="20261214-035859-4137003") "v1-preflight" else "v2-ba27ef6"
  stable <- rule=="v5-stable"
  pre_s <- pre_growth <- NA_real_
  if(stable && r$status=="accepted") {
    pre <- read.csv(file.path(d,"prestart.csv"))
    pre_s <- delta(pre$monotonic)
    pre_growth <- sum(pmax(diff(pre$app_swap),0))/2^20
    stopifnot(r$n==4000,r$rep %in% 2:3,r$method=="H",pre_s>=600,
              max(diff(pre$monotonic))<15,pre_growth<=4,tail(pre$app_swap,1)<512*2^20)
  }
  scans <- function(x) max(diff(x))*4096/2^20
  if(r$status=="accepted") stopifnot(scans(s$unit_pgscan_direct)<=16,scans(s$app_pgscan_direct)<=64,
     max(s$load)<64,max(s$cores)<=18,max(s$app_swap)<(if(stable) 512 else 256)*2^20,
     max(diff(s$app_swap))<=16*2^20,sum(pmax(diff(s$app_swap),0))<=64*2^20)
  if(r$status=="accepted") stopifnot(all(s$state=="OK"),!any(as.logical(s$stopped)),max(s$age)<=150,
      min(s$available)>=16*2^30,max(s$app_bytes)<=48*2^30,!any(s$unit_swap>0),
      delta(s$unit_high)==0,delta(s$app_high)==0,delta(s$unit_max)==0,delta(s$app_max)==0,
      delta(s$unit_oom)==0,delta(s$app_oom)==0)
  data.frame(job=r$job,rule=rule,status=r$status,reason=paste(r$reason,collapse=" + "),wrapper=r$wrapper,
    pid=r$pid,core=r$cpu,start_utc=r$started,end_utc=r$finished,samples=nrow(s),
    load_min=min(s$load),load_mean=mean(s$load),load_max=max(s$load),cores_max=max(s$cores),
    unit_peak_sample_MiB=max(s$unit_bytes)/2^20,app_max_GiB=max(s$app_bytes)/2^30,
    min_available_GiB=min(s$available)/2^30,app_swap_max_MiB=max(s$app_swap)/2^20,
    app_swap_growth_MiB=sum(pmax(diff(s$app_swap),0))/2^20,app_swap_step_MiB=max(0,diff(s$app_swap))/2^20,
    unit_swap_max_MiB=max(s$unit_swap)/2^20,unit_high=delta(s$unit_high),unit_max=delta(s$unit_max),
    unit_oom=delta(s$unit_oom),app_high=delta(s$app_high),app_max=delta(s$app_max),app_oom=delta(s$app_oom),
    app_max_scan_MiB=scans(s$app_pgscan_direct),unit_max_scan_MiB=scans(s$unit_pgscan_direct),
    unit_scan_direct=delta(s$unit_pgscan_direct),app_scan_direct=delta(s$app_pgscan_direct),
    unit_steal_direct=delta(s$unit_pgsteal_direct),app_steal_direct=delta(s$app_pgsteal_direct),
    host_stalls=delta(s$host_stall),prestart_seconds=pre_s,prestart_growth_MiB=pre_growth)
}))
write(logbook,"environment_fits")
valid <- Filter(function(r) r$status=="accepted" && r$mode!="reference",records)
measure <- function(r) {
  d <- file.path(jobs,r$job)
  a <- readRDS(file.path(d,"marks.rds"))
  s <- a$s
  m <- a$meta
  p <- a$phases
  h <- r$method=="H"
  size <- match(r$n,c(250,500,1000,2000,4000))
  stopifnot(m$seed==1000+r$rep,m$chain==(if(h) 2000 else 3000)+r$rep,
            m$n==r$n,m$method==r$method,m$rep==r$rep,
            identical(a$y,simulate_extreme(m$seed,m$n,"VS","Normal",.5)$y),
            m$y_sha256==sha(a$y),m$rng_sha256==sha(a$rng),nrow(s)==m$total,
            all(diff(as.vector(t(s)))>=0), m$cpu/m$wall>=.97,
            m$block_error_ms<1e-6,abs(m$loop_residual_s)<max(.02,m$loop_s*.005))
  if (r$mode=="grid") {
    stopifnot(m$total==if(h) 30000 else c(35,23,10,4,3)[size],
              m$burn==if(h) 10000 else c(5,3,2,1,1)[size])
  } else stopifnot(any(grepl("PASS identical",readLines(file.path(d,"R.log")))))
  if (h) stopifnot(m$eigen_s<=m$basis_s,m$basis_s+m$pilot_s<=m$setup_s,
                    all(a$q[1:200]==0),all(a$q[201:m$burn]==40),
                    all(a$q[(m$burn+1):m$total]==tail(a$q,1)),tail(a$q,1)>=4)
  idx <- 0L
  for(j in seq_len(nrow(p))) {
    k <- idx+seq_len(p$sweeps[j])
    starts <- if(idx==0L) s[1,1] else s[idx,ncol(s)]
    elapsed <- s[max(k),ncol(s)]-starts-if(idx==m$burn) m$refresh_s else 0
    times <- 1000*colMeans(s[k,-1,drop=FALSE]-s[k,-ncol(s),drop=FALSE])
    if(h) {
      times[8] <- times[8]+times[3]
      if(j==1) {times[8] <- times[8]+times[2]; times[2] <- 0}
      times <- times[-3]
    }
    times[length(times)] <- times[length(times)]+1000*elapsed/length(k)-sum(times)
    stopifnot(abs(1000*elapsed/length(k)-p$ms[j])<1e-6,
              max(abs(times-as.numeric(p[j,10:ncol(p)])))<1e-6,
              sum(a$q[k]>0)==p$line_calls[j],sum(a$q[k])==p$directions[j])
    idx <- max(k)
  }
  stopifnot(idx==m$total)
  m$job <- r$job
  p$job <- r$job
  list(meta=m,phases=p,mode=r$mode,ess=if(h && r$mode=="grid") read.csv(file.path(d,"optional_ess.csv")))
}
data <- lapply(valid,measure)
bind <- function(x,k) do.call(rbind,lapply(x,`[[`,k))
grid <- Filter(function(x) x$mode=="grid",data)
pilot <- Filter(function(x) x$mode=="pilot",data)
fits <- bind(grid,"meta")
stopifnot(length(unique(bind(pilot,"meta")$y_sha256))==1L,
          all(vapply(split(fits$y_sha256,list(fits$n,fits$rep),drop=TRUE),
                     function(x) length(unique(x))==1L,TRUE)))
write(fits,"fits")
write(bind(pilot,"meta"),"pilot")
write(bind(grid,"ess"),"optional_ess")
parts <- function(x,h) bind(Filter(function(a) (a$meta$method=="H")==h,x),"phases")
hp <- parts(grid,TRUE)
oz <- parts(grid,FALSE)
write(hp,"H_phases")
write(oz,"Onizuka_phases")
write(parts(pilot,TRUE),"pilot_H")
write(parts(pilot,FALSE),"pilot_Onizuka")
cat("PASS checks on",length(data),"timed fits and",nrow(logbook),"attempts\n")
