# Banded-vs-pinned Onizuka validation: one chain per call. For NOTS; NOT YET RUN (written under the PC no-execution rule).
# Usage (from the run folder):  Rscript --vanilla code/E31_Engines/banded_validate_run.R CODE MANIFEST OUT INDEX
#   CODE     = the run snapshot code/ directory: E31_Engines/ (this folder) and Extreme_Onizuka/source/BQTF-function.R (pinned)
#   MANIFEST = CSV, one row per task: task,impl,prior,baseline,n,tau,noise,data_seed,chain,iter,burn (banded_validate_manifest.csv)
#   INDEX    = 1-based row of the manifest (= SLURM_ARRAY_TASK_ID)
# impl "pinned": the authors' BQTF-function.R, hash-checked against the pinned SHA-256, evaluated from its text with ONE change in
#   memory: the final `return(th.pos)` of the two MCMC samplers becomes `return(structure(th.pos, sigma2 = sig.pos))`, so that sigma^2
#   (computed by the pinned sampler but not returned) is available for the comparison. No random number and no conditional is touched.
#   The file on disk is not modified.
# impl "banded": BQTF-function_banded.R, aux_shape = 0.5 (the pinned shape), draw = "chol", extras = TRUE.
# MCMC seed = data_seed + 1000 + 1e6 * chain (+ 5e5 for banded): independent streams for every chain and for the two arms.
# Settings as the cycle (HQ 12-04): X = 1..n, TForder = 2, 8,000 sweeps, 2,000 burn-in, sig.init = c(1, 1) = IG(1, 1) on sigma^2.
options(warn = 1)
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 4L)
code <- normalizePath(args[1], mustWork = TRUE); man <- read.csv(args[2], stringsAsFactors = FALSE)
out <- args[3]; idx <- as.integer(args[4])
stopifnot(!is.na(idx), idx >= 1L, idx <= nrow(man))
task <- as.list(man[idx, ]); dir.create(out, showWarnings = FALSE, recursive = TRUE)
f_out <- file.path(out, paste0(task$task, ".rds")); if (file.exists(f_out)) quit(status = 0L)
stopifnot(task$impl %in% c("pinned", "banded"), task$prior %in% c("lap", "hs"), task$iter > task$burn)
source(file.path(code, "E31_Engines", "common_cycle.R"))        # simulate_extreme, tau_label

new_env <- function() {
  env <- new.env(parent = globalenv())
  env$library <- function(package, ...) {
    pkg <- as.character(substitute(package))
    if (pkg == "Bessel" && !requireNamespace(pkg, quietly = TRUE)) return(invisible(NULL))
    suppressPackageStartupMessages(base::library(pkg, character.only = TRUE))
  }
  env
}
pinned_file <- file.path(code, "Extreme_Onizuka", "source", "BQTF-function.R")
sha <- strsplit(system2("sha256sum", shQuote(pinned_file), stdout = TRUE), " ", fixed = TRUE)[[1]][1]
stopifnot(startsWith(sha, "58e073e2"), endsWith(sha, "3553"))           # the pinned file, unchanged
if (task$impl == "pinned") {
  lines <- readLines(pinned_file, warn = FALSE)
  ret <- which(trimws(lines) == "return(th.pos)")
  stopifnot(length(ret) == 2L, all(ret %in% c(155L, 291L)))              # the two MCMC samplers, nothing else
  lines[ret] <- sub("return(th.pos)", "return(structure(th.pos, sigma2 = sig.pos))", lines[ret], fixed = TRUE)
  env <- new_env(); eval(parse(text = lines), envir = env)
} else {
  env <- new_env(); sys.source(file.path(code, "E31_Engines", "BQTF-function_banded.R"), envir = env)
}

n <- as.integer(task$n); tau <- task$tau
dat <- simulate_extreme(task$data_seed, n, task$baseline, task$noise, tau)
truth <- as.numeric(dat$truth[, tau_label(tau)])
fname <- c(lap = "BQTF.MCMC.Lap.multi", hs = "BQTF.MCMC.HS.multi")[[task$prior]]
seed <- as.integer(task$data_seed + 1000L + 1000000L * task$chain + if (task$impl == "banded") 500000L else 0L)
set.seed(seed)
t0 <- proc.time()[["elapsed"]]
extra <- NULL
if (task$impl == "banded") {
  extra <- env[[paste0(fname, ".banded")]](X = seq_len(n), Y = dat$y, TForder = 2L, pp = tau, mc = task$iter, sparse = FALSE,
             sig.init = c(1, 1), aux_shape = 0.5, draw = "chol", extras = TRUE)
  th <- extra$theta; sig <- extra$sigma2
} else {
  th <- env[[fname]](X = seq_len(n), Y = dat$y, TForder = 2L, pp = tau, mc = task$iter, sparse = FALSE, sig.init = c(1, 1))
  sig <- attr(th, "sigma2"); attr(th, "sigma2") <- NULL
}
seconds <- proc.time()[["elapsed"]] - t0
stopifnot(is.matrix(th), identical(dim(th), c(as.integer(task$iter), n)), length(sig) == task$iter, all(sig > 0))
keep <- seq.int(task$burn + 1L, task$iter)
post <- th[keep, , drop = FALSE]; stopifnot(all(is.finite(post)))
est <- colMeans(post); psd <- apply(post, 2, sd)
q <- apply(post, 2, stats::quantile, probs = c(0.025, 0.975)); lo <- q[1, ]; hi <- q[2, ]
coords <- unique(as.integer(round(seq(1, n, length.out = 41L))))
ess41 <- as.numeric(coda::effectiveSize(coda::mcmc(post[, coords, drop = FALSE])))
sg <- sig[keep]
res <- list(task = task, seed = seed, sha_pinned = sha, est = est, psd = psd, lo = lo, hi = hi, coords = coords, ess41 = ess41,
  sigma2 = sg, mse = mean((est - truth)^2), coverage = mean(truth >= lo & truth <= hi), mciw = mean(hi - lo),
  ess_min = min(ess41), ess_median = stats::median(ess41),
  sigma2_mean = mean(sg), sigma2_sd = sd(sg), sigma2_ess = as.numeric(coda::effectiveSize(coda::mcmc(sg))),
  seconds = seconds,
  w_floor_mean = if (is.null(extra)) NA_real_ else mean(extra$w_floor[keep]),
  w_floor_max = if (is.null(extra)) NA_real_ else max(extra$w_floor[keep]),
  host = Sys.info()[["nodename"]], finished_utc = utc())
tmp <- paste0(f_out, ".tmp-", Sys.getpid()); saveRDS(res, tmp); stopifnot(file.rename(tmp, f_out))
cat(sprintf("BANDED_VALIDATE_DONE %s | mse %.6f cov %.3f mciw %.4f sigma2 %.4f | ess_min %.0f | %.0fs\n", task$task, res$mse, res$coverage,
            res$mciw, res$sigma2_mean, res$ess_min, seconds))
