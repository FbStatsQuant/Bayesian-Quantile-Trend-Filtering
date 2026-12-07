# E30 joint runner (12-06): one joint chain (all levels) per manifest row, in the style of engineering/E_T21_Harness/harness_run.R.
# Usage (from the run folder):  Rscript --vanilla joint_run.R CODE MANIFEST OUT INDEX
#   CODE     = run snapshot code/ built by engineering/E30_Joint/sampler/stage_code.sh (H, the H01 kernel, the box kernel, the E30 files,
#              the old joint sampler and the paper's generator)
#   MANIFEST = CSV, one row per task: task,arm,sampler,baseline,n,noise,levels,data_seed,chain,iter,burn,thin
#              arm      : a harness_priors.R entry (P2, P1, G, G5, ...) for sampler "e30"; "OLD" for sampler "old"
#              sampler  : "e30" = gibbs_joint_floored with the E30 settings (spec section 2) | "old" = method/joint gibbs_joint_pmala with the
#                         settings of the published October 7 joint run (Gamma(1, b0), b0 = 1e-2 on VS and 1e-3 on S, capped metric, no line
#                         draws, delta adapted throughout, lambda0 = m) -- the current paper joint, as comparator
#              levels   : tau values separated by ";" (e.g. 0.90;0.93;0.96;0.97;0.98;0.99)
#              thin     : keep every thin-th retained sweep for the stored traces (the estimates use every retained sweep)
#   INDEX    = 1-based row of the manifest (= SLURM_ARRAY_TASK_ID)
# Per chain it saves: per-level posterior mean, 2.5% / 97.5% quantiles and the QGRID tail grid (pooled bands by mixture-CDF inversion in
# joint_read.R), MSE / MAD / coverage / band width against the truth, crossing metrics (posterior means and every retained draw), the
# minimum gap over every sweep after the warm-up, traces for split-R-hat and bulk / tail ESS (lambda_j, sigma_j, loglik_j, theta_j at 41
# indices), acceptance, support rejections, IPM share, line counts, numerical counters, seconds. A failure is saved as a result.
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 4L)
code <- normalizePath(args[1], mustWork = TRUE); man <- read.csv(args[2], stringsAsFactors = FALSE, colClasses = c(levels = "character"))
out <- args[3]; idx <- as.integer(args[4])
stopifnot(idx >= 1L, idx <= nrow(man)); task <- as.list(man[idx, ])
if (!(task$chain %in% 0:3)) stop("chain must be 0-3 (lambda starts mu_c ell_n, c = 0..3); got chain ", task$chain)   # E32 F3
dir.create(out, showWarnings = FALSE, recursive = TRUE)
f_out <- file.path(out, paste0(task$task, ".rds")); if (file.exists(f_out)) quit(status = 0L)
here <- dirname(normalizePath(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE))))
source(file.path(here, "harness_priors.R"))                                    # the harness prior table (copied beside this runner)
source(file.path(code, "method", "joint", "Joint_Sampler_Floored.R")); info <- e30_setup(code)
# (coda is not needed: diagnostics are computed in joint_read.R)
QGRID <- seq(.0025, .9975, by = .0025)                                         # full grid (Sol review 3 #5): pooled bands are inverted on a dense grid everywhere
LAMBDA_MULT <- c(1.01, 10, 100, 1000)                                          # dispersed lambda starts mu_c ell_n, chains 0-3 (spec section 2)
taus <- as.numeric(strsplit(task$levels, ";", fixed = TRUE)[[1]]); J <- length(taus); stopifnot(J >= 1L, all(diff(taus) > 0))
# data: the paper's generator (as harness_run.R); y does not depend on tau, the truth has one column per level
defs <- parse(file.path(code, "experiments", "interior_quantiles", "individual_nots_20261003", "source", "Individual_Sampler_PMALA_Augmented.R"), keep.source = FALSE)
gen <- Filter(function(e) is.call(e) && identical(e[[1L]], quote(`<-`)) && identical(e[[2L]], quote(simulate_data)), as.list(defs))
stopifnot(length(gen) == 1L); genv <- new.env(parent = globalenv()); eval(gen[[1L]], genv)
dd <- lapply(taus, function(t) genv$simulate_data(seed = task$data_seed, n = task$n, tau = t, baseline_id = task$baseline, noise_id = task$noise))
y <- dd[[1]]$y; stopifnot(all(vapply(dd, function(d) identical(d$y, y), TRUE))); truth <- vapply(dd, `[[`, numeric(task$n), "truth")
# brief section 6: the joint sampler's own generator must equal the paper's (checked on every task)
jl <- readLines(file.path(code, "method", "joint", "Joint_Sampler_PMALA_Augmented.R")); jenv <- new.env(parent = globalenv())
jgen <- Filter(function(e) is.call(e) && identical(e[[1L]], quote(`<-`)) && identical(e[[2L]], quote(simulate_data)), as.list(parse(text = jl, keep.source = FALSE)))
eval(jgen[[1L]], jenv); jd <- jenv$simulate_data(task$data_seed, task$n, taus, task$baseline, task$noise)
stopifnot(identical(jd$y, y), isTRUE(all.equal(unname(jd$truth), unname(truth), tolerance = 1e-10)))
n <- length(y); order <- 2L; ell <- ell_n(n, order)
# Projection mixing gate (HQ R2 ruling 12-07; VALIDATION_PLAN D1b): 8 FIXED unit vectors outside every possible line span, read from a file
# computed once (never re-decomposed here: H-2, eigenvectors are BLAS-dependent). Only n = 500 has a file; other n stop until one is made.
# Provenance is checked by a CONTENT digest (md5 of the values written as %.17g, one per line, LF), which does not depend on the file's line
# endings (Git stores LF, a Windows checkout may hold CRLF; Sol review 8).
PROJ_DIGEST <- c(`500` = "e462cde6890215c84dfe64359211ca12")
proj_digest <- function(P) { tf <- tempfile(); con <- file(tf, "wb"); writeLines(sprintf("%.17g", as.numeric(P)), con, sep = "
"); close(con); unname(tools::md5sum(tf)) }
pf <- file.path(here, "projections", sprintf("proj_n%d.csv", n))
if (!file.exists(pf) || is.na(PROJ_DIGEST[as.character(n)])) stop("no registered projection file for n = ", n, " (", pf, ")")
PROJ <- as.matrix(read.csv(pf))
if (!identical(dim(PROJ), c(n, 8L)) || proj_digest(PROJ) != PROJ_DIGEST[[as.character(n)]]) stop("projection file for n = ", n, " is not the registered one (", pf, ")")
chain_seed <- 50001L + 1000L * task$data_seed + 7L * (match(task$baseline, c("VS", "S")) * 10L + match(task$noise, c("Normal", "Beta", "Mixed"))) +
  100000L * task$chain                                                         # same for every arm (paired)
RNGkind("Mersenne-Twister", "Inversion", "Rejection"); set.seed(chain_seed)
iter <- as.integer(task$iter); burn <- as.integer(task$burn); thin <- as.integer(task$thin)
t0 <- proc.time()[["elapsed"]]
fit <- tryCatch({
  if (task$sampler == "e30") {
    stopifnot(task$arm %in% names(harness_priors)); pr <- harness_priors[[task$arm]]
    if (!identical(pr$rough, "none")) stop("arm ", task$arm, " needs M1 (rough = '", pr$rough, "'), deferred in the joint sampler (HQ R2)")
    fargs <- c(list(y, taus, order = order, a_sigma = .1, b_sigma = .1, gibbs_iter = iter, gibbs_burn = burn, delta_init = 0.2,
      lambda_init = LAMBDA_MULT[task$chain + 1L] * ell, warm = 200L, gamma_warm = 1e4, kappa = 3, iters = 150L, adapt_all = FALSE, asis = TRUE,
      asis_q = "fixed", metric_sqrt = TRUE, line_q = 40L, line_c = 1.1, z_mode = "noclamp", z_guard = "stop", keep_every = 1L), pr$args(n, order))
    # E32 (HQ 12-07): production refuses the capped-metric path (metric_sqrt = FALSE); it exists only for the old-joint regression test (r) and
    # inherits the old joint's noise/norm mismatch (E32 R2). The OLD comparator arm (sampler "old") is the old code itself, not this path.
    if (sum(names(fargs) == "metric_sqrt") != 1L || !isTRUE(fargs$metric_sqrt)) stop("metric_sqrt = FALSE (the capped regression path) is refused in production runs")
    do.call(gibbs_joint_floored, fargs)
  } else if (task$sampler == "old") {
    stopifnot(task$arm == "OLD"); b0_old <- c(VS = 1e-2, S = 1e-3)[[task$baseline]]
    olde <- new.env(parent = globalenv()); ma <- grep("^# ---- Main", jl); old_wd <- setwd(file.path(code, "method", "joint"))
    eval(parse(text = jl[seq_len(ma - 1L)]), envir = olde); setwd(old_wd)
    olde$gibbs_joint_pmala(y, taus, order, 1, b0_old, .1, .1, iter, burn, 0.2, NULL, .5, 1, .6, c(1e-8, 100), metric = "curv", c_fixed = 0, rho = NULL,
      iters = 150L, mh = TRUE, adapt = TRUE, warm = 200L, gamma_warm = 1e4, kappa = 3, adapt_all = TRUE, K = 1L, asis = TRUE, tol = 0, zeta_scale = 1,
      ctrl = olde$box_ctrl, asis_q = "auto", verbose = FALSE)
  } else stop("unknown sampler ", task$sampler)
}, error = function(e) e)
secs <- proc.time()[["elapsed"]] - t0
res <- list(task = task, taus = taus, chain_seed = chain_seed, ell = ell, info = info, y = y, truth = truth, seconds = secs, host = Sys.info()[["nodename"]])
if (inherits(fit, "error")) { res$error <- conditionMessage(fit)
} else {
  post <- seq.int(burn + 1L, iter); th <- fit$theta; keep <- dim(th)[1]; stopifnot(keep == iter - burn)
  est <- apply(th, c(2, 3), mean); lo <- apply(th, c(2, 3), quantile, probs = .025, type = 7); hi <- apply(th, c(2, 3), quantile, probs = .975, type = 7)
  qgrid <- apply(th, c(2, 3), quantile, probs = QGRID, names = FALSE, type = 7)              # length(QGRID) x n x J
  dgap <- if (J > 1L) min(vapply(seq_len(J - 1L), function(j) min(th[, , j + 1L] - th[, , j]), 0)) else NA_real_   # one adjacent pair at a time
  cross_draws <- if (J > 1L) vapply(seq_len(J - 1L), function(j) mean(apply(th[, , j + 1L] < th[, , j], 1L, any)), 0) else numeric(0)
  tix <- unique(as.integer(round(seq(1, n, length.out = 41)))); ks <- seq.int(thin, keep, by = thin)
  ll <- vapply(seq_len(J), function(j) { sg <- fit$sigma[post, j]
    chk <- apply(th[, , j], 1L, function(v) { u <- y - v; sum(u * (taus[j] - (u < 0))) }); -chk / sg - n * log(sg) }, numeric(keep))
  res <- c(res, list(error = NA_character_, est = est, lo = lo, hi = hi, qgrid = qgrid, qgrid_probs = QGRID,
    mse = colMeans((est - truth)^2), mad = colMeans(abs(est - truth)), coverage = colMeans(truth >= lo & truth <= hi), mciw = colMeans(hi - lo),
    crossing_est = crossing_metrics_e30(est), min_gap_draws = dgap, share_draws_crossing = cross_draws,
    min_gap_sweeps = if (J > 1L && !is.null(fit$min_gap)) min(fit$min_gap[seq.int(201L, iter)]) else NA_real_,
    lambda_post = fit$lambda[post, , drop = FALSE], U_post = fit$SD[post, , drop = FALSE], proj_post = vapply(seq_len(J), function(j) th[, , j] %*% PROJ, matrix(0, keep, 8L)), proj_digest = proj_digest(PROJ), sigma_post = fit$sigma[post, , drop = FALSE], loglik_post = ll,
    theta_idx = tix, theta_trace = th[ks, tix, , drop = FALSE], lambda_burn = fit$lambda[seq(1L, burn, by = 10L), , drop = FALSE],
    acc_post = fit$acc_post, outside_post = fit$outside_post, ipm_post = fit$ipm_post, asis_moved_post = fit$asis_moved_post, delta_final = fit$delta_final,
    line_q = fit$line_q %||% NA, line_lambda_tilde = fit$line_lambda_tilde %||% NA, n_line_round = fit$n_line_round %||% NA, n_line_single = fit$n_line_single %||% NA,
    n_z_guard = fit$n_z_guard %||% NA, n_z_outside_harness_clamp = fit$n_z_outside_harness_clamp %||% NA, n_sigma_guard = fit$n_sigma_guard,
    seconds_sampler = fit$seconds %||% NA_real_, seconds_warm = fit$seconds_warm %||% NA_real_, seconds_burn = fit$seconds_burn %||% NA_real_, share_below_1.01ell = colMeans(fit$lambda[post, , drop = FALSE] < 1.01 * ell), nonfinite = !all(is.finite(c(est, lo, hi, qgrid, fit$lambda[post, ], fit$sigma[post, ], fit$SD[post, ], ll, truth)))))
}
saveRDS(res, paste0(f_out, ".tmp")); file.rename(paste0(f_out, ".tmp"), f_out)
cat(sprintf("%s | %s/%s %s %s n%d seed %d ch %d | %.0f s | %s\n", task$task, task$sampler, task$arm, task$baseline, task$noise, n, task$data_seed, task$chain, secs,
  if (!is.na(res$error)) paste("ERROR:", res$error) else sprintf("mse %s | min gap %.3g | acc %s", paste(sprintf("%.4f", res$mse), collapse = "/"),
    res$min_gap_draws, paste(sprintf("%.2f", res$acc_post), collapse = "/"))))
