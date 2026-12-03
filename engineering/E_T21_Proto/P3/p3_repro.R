# E-T21 P3 repro check: the P3-patched sampler must leave every existing hyper bit-identical to the 9f2476f sampler.
# Both preambles (everything above "# ---- Main") are evaluated into separate environments; the C++ kernel is loaded once (it is the same
# file for both). Short production-setting chains (n = 250, VS, data seed 1, 3000 sweeps, 1000 burn-in, warm 200, line rule on, ASIS
# "fixed", cap fix on) for hyper "fixed", "gamma_rate", "p1" and "p2" at the same chain seed; every field of the returned fit except the
# wall-clock "seconds" must be identical(). Then one short "p3" chain on the patched sampler (reported, not compared).
# Usage, from the run folder:  Rscript --vanilla p3_repro.R CODE ORIG     (CODE = the run snapshot's code/ folder, ORIG = the 9f2476f file)
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 2L)
code <- normalizePath(args[1], mustWork = TRUE); f_orig <- normalizePath(args[2], mustWork = TRUE)
sdir <- file.path(code, "method", "individual"); f_new <- file.path(sdir, "Individual_Sampler_PMALA_Augmented.R")
cat(sprintf("orig md5 %s | patched md5 %s\n", unname(tools::md5sum(f_orig)), unname(tools::md5sum(f_new))))
pre <- function(f) { l <- readLines(f); k <- grep("^# ---- Main", l); stopifnot(length(k) == 1L); parse(text = l[seq_len(k - 1L)]) }
old <- setwd(sdir)
envO <- new.env(parent = globalenv()); eval(pre(f_orig), envO)
envN <- new.env(parent = globalenv()); eval(pre(f_new), envN)
options(rcpp.cache.dir = Sys.getenv("R_USER_CACHE_DIR", unset = tempdir())); envN$load_prox_cpp(file.path(sdir, "prox_admm_metric.cpp")); setwd(old)
stopifnot(!any(grepl('"p3"', deparse(body(envO$gibbs_pmala_aug)), fixed = TRUE)), any(grepl('"p3"', deparse(body(envN$gibbs_pmala_aug)), fixed = TRUE)))
dat <- envN$simulate_data(1L, 250L, 0.5, "VS", "Normal"); y <- dat$y
run <- function(e, hyper, b0) {     # e: the preamble environment (its gibbs_pmala_aug and its settings)
  RNGkind("Mersenne-Twister", "Inversion", "Rejection"); set.seed(30011L)
  e$gibbs_pmala_aug(y, 0.5, order = 2L, a0 = 1, b0 = b0, a_sigma = .1, b_sigma = .1,
    gibbs_iter = 3000L, gibbs_burn = 1000L, delta_init = e$delta_init, lambda_init = NULL,
    adapt_target = e$adapt_target, adapt_gain = e$adapt_gain, adapt_kappa = e$adapt_kappa, delta_bounds = e$delta_bounds, control = e$tf_control,
    metric = e$metric, c_fixed = e$c_metric, rho = e$admm_rho, iters = e$admm_iter, mh = e$mh_correct, adapt = TRUE, init = e$theta_init, warm = 200L,
    gamma_warm = e$gamma_warm, prior_scale = "none", cmap = FALSE, kappa = e$kappa_metric, adapt_all = FALSE, K = e$K_theta,
    asis = TRUE, tol = e$admm_tol, asis_q = "fixed", block = 0L, block_mode = e$block_mode, verbose = FALSE,
    hyper = hyper, h_alpha = 1, h_beta = 1000, metric_sqrt = TRUE, line_q = 40L, line_c = 1.1, floor_kappa = 1e-4, rough = "none")
}
ok <- c()
for (cs in list(c("fixed", 1e-3), c("gamma_rate", 1e-3), c("p1", 1e-3), c("p2", 1))) {
  h <- cs[1]; b0 <- as.numeric(cs[2])
  fo <- run(envO, h, b0); fn <- run(envN, h, b0)
  nm <- setdiff(union(names(fo), names(fn)), "seconds")
  same <- vapply(nm, function(f) identical(fo[[f]], fn[[f]]), NA)
  ok[h] <- all(same) && identical(names(fo), names(fn))
  cat(sprintf("hyper %-10s | %d fields compared | identical %s%s | lambda~ %.4g q %d | %.0f s / %.0f s\n", h, length(nm), ok[h],
              if (all(same)) "" else paste0(" (differ: ", paste(nm[!same], collapse = ", "), ")"),
              fn$line_lambda_tilde, fn$line_q, fo$seconds, fn$seconds))
}
fp <- run(envN, "p3", 1e-3)
cat(sprintf("hyper p3 (patched only) | floor %.4g | min lambda / floor %.4f | floor share %.3f | lambda~ %.4g | q %d | b median %.4g | sigma~ %.4g | acc %.3f | %.0f s\n",
            fp$p4_floor, min(fp$lambda) / fp$p4_floor, mean(fp$lambda[1001:3000] < 1.01 * fp$p4_floor), fp$line_lambda_tilde, fp$line_q,
            median(fp$b[1001:3000]), fp$line_sigma_tilde, fp$acc_post, fp$seconds))
stopifnot(min(fp$lambda) >= fp$p4_floor)
if (!all(ok)) { cat("REPRO FAIL\n"); quit(status = 1L) } else cat("REPRO PASS: fixed, gamma_rate, p1, p2 bit-identical to 9f2476f\n")
