# One fresh process for each reference, validation or production fit.
options(warn=1)
argv <- commandArgs(TRUE)
stopifnot(length(argv)==7L)
method <- argv[1]
task <- list(n=as.integer(argv[2]), rep=as.integer(argv[3]), tau=.5)
task$seed <- 1000L + task$rep
total <- as.integer(argv[4])
burn <- as.integer(argv[5])
mode <- argv[6]
dest <- normalizePath(argv[7])
root <- normalizePath("_local/tmp/e46")
code <- file.path(root,"code")
dyn.load(file.path(root,"timer.so"))
native_clock <- getNativeSymbolInfo("e46_clock")$address
tick <- function() .Call(native_clock)
sha <- function(x) digest::digest(x,algo="sha256")
source(file.path(code,"engineering/E31_Engines/common_cycle.R"))
H <- method=="H"
meter <- new.env()
kernel_s <- NA_real_
begin <- tick()
if (H) {
  lines <- readLines(file.path(code,"engineering/E33_Air_Sampler/air_run.R"))
  cut <- grep("^# ---- Main",lines)
  stopifnot(length(cut)==1L)
  eval(parse(text=lines[seq_len(cut-1L)]),envir=globalenv())
  # Time the production loader's two sourceCpp calls together.
  loader <- as.list(body(air_load_H))
  pos <- which(vapply(loader,function(x) is.call(x) && identical(x[[1]],quote(load_prox_cpp)),TRUE))
  stopifnot(length(pos)==1L)
  loader[[pos]] <- substitute({
    t_kernel <- tick()
    ORIGINAL
    meter$kernel <- tick()-t_kernel
  },list(ORIGINAL=loader[[pos]]))
  body(air_load_H) <- as.call(loader)
  md5 <- air_load_H(code)
  kernel_s <- meter$kernel
  KAPPA <- 1e-3
  stopifnot(exists("pmala_move_sqrt"),exists("prox_box_metric"),exists("line_sweep_c"))
} else {
  source(file.path(code,"BQTF-function.R"))
  oz <- get(switch(method,Lap="BQTF.MCMC.Lap.multi",HS="BQTF.MCMC.HS.multi"))
  stopifnot(identical(solve,base::solve), identical(rinvgamma,MCMCpack::rinvgamma),
            !"package:Matrix" %in% search(), "Matrix" %in% loadedNamespaces())
}
load_s <- tick()-begin
# E39 FIX 12-10, after H has loaded its defaults.
n <- task$n
seed <- task$seed
tau <- as.numeric(task$tau)
order <- 2L
stopifnot(identical(n,task$n),identical(tau,.5),identical(seed,task$seed))
dat <- simulate_extreme(seed,n,"VS","Normal",tau)
y <- dat$y
if (H) stopifnot(identical(y,simulate_data(seed,n,tau,"VS","Normal")$y),
                 ell_n(n,order)==1e-3*n^2.5, air_prior_args("P2",n,order)$floor_kappa==1e-3)
chain <- (if (H) 2000L else 3000L) + task$rep
cat(utc(),method,n,seed,chain,sha(y),"load",load_s,"kernel",kernel_s,"\n")
print(sessionInfo())
cat("BLAS",extSoftVersion()[["BLAS"]],"LAPACK",La_version(),La_library(),"\n")

# Add monotone marks to the actual parsed loop. Record direction counts inside
# the executed branch, immediately after each successful C++ line sweep.
mark_loop <- function(fn) {
  b <- as.list(body(fn))
  i <- which(vapply(b,function(x) is.call(x) && identical(x[[1]],quote(`for`)) &&
                      identical(x[[2]],as.name(if(H) "it" else "k")),TRUE))
  stopifnot(length(i)==1L)
  loop <- b[[i]]
  st <- as.list(loop[[4]])[-1]
  txt <- vapply(st,function(x) paste(deparse(x),collapse=" "),"")
  at <- function(s) {
    j <- grep(s,txt,fixed=TRUE)
    if(length(j)!=1L) stop("nonunique anchor ",s)
    j
  }
  if (H) {
    j <- at("line_sweep_c(")
    st[[j]][[3]] <- substitute({ORIGINAL; .q[it] <- ncol(LB$U)},list(ORIGINAL=st[[j]][[3]]))
    pos <- c(1L,j,at("n_acc <-"),at("z <- draw_z("),which(startsWith(txt,"SD <- sum(")),
             at("if (asis &&"),at("draw_sigma("),at("if (adapt && it > warm"),at("line_lam_tilde <- median"))
    stopifnot(length(pos)==9L)
  } else {
    # October split of solve(precision), with the same expression and order.
    j <- at("A <- solve(")
    p <- st[[j]][[3]][[2]]
    st[[j]] <- substitute({.Pm <- P; .stamp[k,2L] <- tick(); A <- solve(.Pm)},list(P=p))
    pos <- c(1L,j,at("A <- (t(A) + A)/2"),at("th.pos[k, ] <- th"))
  }
  stopifnot(all(diff(pos)>0))
  marked <- list(as.name("{"))
  for (a in seq_along(st)) {
    m <- match(a,pos)
    if (!is.na(m) && (H || m!=2L))
      marked <- c(marked,list(substitute(.stamp[INDEX,M] <- tick(),list(INDEX=loop[[2]],M=m))))
    marked <- c(marked,st[a])
  }
  end <- if (H) quote({
    if(it==gibbs_burn) meter$refresh <- tick()-.stamp[it,9L]
    if(it==warm || it==gibbs_burn || it%%1000L==0L)
      cat(utc(),it,"sweeps",round(tick()-.stamp[1,1],3),"s\n")
  }) else quote(.stamp[k,5L] <- tick())
  loop[[4]] <- as.call(c(marked,list(end)))
  b[[i]] <- substitute({
    .stamp <- matrix(0,total,NC)
    .q <- integer(total)
    LOOP
    meter$marks <- .stamp
    meter$q <- .q
  },list(LOOP=loop,NC=if(H) 9L else 5L))
  body(fn) <- as.call(b)
  fn
}
if (mode!="reference") {
  if (H) {
    instrument_H()
    eigen <- function(x,...) {
      force(x)
      t <- tick()
      ans <- base::eigen(x,...)
      meter$eig <- c(meter$eig,tick()-t)
      ans
    }
    orig_basis <- line_basis
    line_basis <- function(...) {
      t <- tick()
      ans <- orig_basis(...)
      meter$basis <- c(meter$basis,tick()-t)
      ans
    }
    orig_pilot <- pilot_fit
    pilot_fit <- function(...) {
      t <- tick()
      ans <- orig_pilot(...)
      meter$pilot <- tick()-t
      ans
    }
    gibbs_pmala_aug <- mark_loop(gibbs_pmala_aug)
  } else oz <- mark_loop(oz)
}
invisible(gc())
set.seed(chain)
writeLines(as.character(Sys.getpid()),file.path(dest,"ready"))
while (!file.exists(file.path(dest,"go"))) Sys.sleep(.1)
cpu0 <- proc.time()
t0 <- tick()
if (H) {
  run <- air_fit(y,as.numeric(task$tau),"P2",0L,total,burn,chain,1.1)
  fit <- run$fit
  if (inherits(fit,"error")) stop(fit)
} else {
  fit <- oz(X=dat$x,Y=y,TForder=order,pp=tau,mc=total,sparse=TRUE,sig.init=c(1,1))
}
wall <- tick()-t0
cpu <- sum((proc.time()-cpu0)[1:2])
rng <- .Random.seed
writeLines(utc(),file.path(dest,"done"))
cat(utc(),"wall",wall,"cpu",cpu,"\n")
print(grep("blas|lapack",unique(sub("^.* +/","/",readLines("/proc/self/maps"))),value=TRUE))
if (H) {
  loop_s <- fit$seconds
  fit$seconds <- NULL
  stopifnot(identical(dim(fit$theta),c(total-burn,n)),all(is.finite(colMeans(fit$theta))),
    all(is.finite(fit$sigma)),all(is.finite(fit$lambda)),all(fit$lambda>=run$ell),
    fit$line_q_burn==40L,fit$line_q==line_q_rule(n,order,fit$line_lambda_tilde,1.1),
    fit$line_q>0L,fit$hyper=="p2",fit$floor_kappa==.001,run$ell==.001*n^2.5,
    !fit$adapt_all,fit$metric_sqrt)
} else stopifnot(identical(dim(fit),c(total,n)),all(is.finite(fit)))
if (mode=="reference") {
  saveRDS(list(fit=fit,rng=rng,y=y),file.path(dest,"reference.rds"))
  quit(save="no")
}
if (mode=="pilot") {
  ref <- readRDS(file.path(root,paste0("reference-",method,".rds")))
  stopifnot(identical(fit,ref$fit),identical(rng,ref$rng),identical(y,ref$y))
  cat("PASS identical draws, fit (except seconds), RNG and data\n")
}
s <- meter$marks
stopifnot(all(is.finite(s)),all(diff(as.vector(t(s)))>=0))
ms <- (s[,-1]-s[,-ncol(s)])*1000
if (H) {
  colnames(ms) <- c("move","lines","accounting","z","lambda","asis","sigma","other")
  stopifnot(length(meter$eig)==1L,length(meter$basis)==3L,nrow(air_tm$lb)==3L,
    meter$eig<=meter$basis[1],identical(meter$q,c(integer(200),rep(40L,burn-200L),rep(fit$line_q,total-burn))))
  # The skipped warm-up branch and its timestamp belong to overhead.
  ms[1:200,"accounting"] <- ms[1:200,"accounting"]+ms[1:200,"lines"]
  ms[1:200,"lines"] <- 0
  ms[,"other"] <- ms[,"other"]+ms[,"accounting"]
  ms <- ms[,colnames(ms)!="accounting"]
  window <- list(warm=1:200,burn=201:burn,retained=(burn+1L):total)
} else {
  colnames(ms) <- c("assembly","inverse","gaussian","other")
  window <- list(warm=seq_len(burn),retained=(burn+1L):total)
  loop_s <- s[total,5]-s[1,1]
  meter$refresh <- 0
}
sweep <- 1000*(s[,ncol(s)]-s[,1])
block_error <- max(abs(rowSums(ms)-sweep))
stopifnot(all(ms>=0),block_error<1e-6)
# Include inter-sweep overhead, exclude the one-off rule and basis refresh.
gap <- c(0,1000*(s[-1,1]-s[-total,ncol(s)]))
gap[burn+1] <- gap[burn+1]-1000*meter$refresh
stopifnot(all(gap>=-1e-6))
ms[,"other"] <- ms[,"other"]+gap
sweep <- sweep+gap
resid <- loop_s-sum(sweep)/1000-meter$refresh
stopifnot(abs(resid)<max(.02,.005*loop_s))
phases <- do.call(rbind,lapply(names(window),function(label) {
  idx <- window[[label]]
  z <- colMeans(ms[idx,,drop=FALSE])
  stopifnot(abs(sum(z)-mean(sweep[idx]))<1e-6)
  data.frame(method,n,rep=task$rep,phase=label,sweeps=length(idx),ms=mean(sweep[idx]),
             line_calls=sum(meter$q[idx]>0),directions=sum(meter$q[idx]),q=unique(meter$q[idx]),as.list(z))
}))
meta <- data.frame(method,n,rep=task$rep,seed,chain,total,burn,load_s,kernel_s,
  setup_s=s[1,1]-t0,basis_s=if(H) meter$basis[1] else NA,eigen_s=if(H) meter$eig else NA,
  pilot_s=if(H) meter$pilot else NA,refresh_s=meter$refresh,loop_s,wall,cpu,
  block_error_ms=block_error,loop_residual_s=resid,y_sha256=sha(y),rng_sha256=sha(rng))
print(phases)
print(meta)
write.csv(meta,file.path(dest,"fit.csv"),row.names=FALSE)
write.csv(phases,file.path(dest,"phases.csv"),row.names=FALSE)
saveRDS(list(s=s,q=meter$q,y=y,rng=rng,meta=meta,phases=phases,
             e33=if(H) run$timing),file.path(dest,"marks.rds"))
cat("PASS component sums and counts\n")
# Optional diagnostics, outside every fit clock. Keep only a small fixed grid.
if (H && mode=="grid") {
  idx <- unique(round(seq(1,n,length.out=41)))
  ess_l <- as.numeric(coda::effectiveSize(fit$lambda[(burn+1L):total]))
  ess_t <- median(as.numeric(coda::effectiveSize(fit$theta[,idx,drop=FALSE])))
  write.csv(data.frame(n,rep=task$rep,wall,lambda_ess=ess_l,trend_ess=ess_t,
                       lambda_per_s=ess_l/wall,trend_per_s=ess_t/wall),
            file.path(dest,"optional_ess.csv"),row.names=FALSE)
}
