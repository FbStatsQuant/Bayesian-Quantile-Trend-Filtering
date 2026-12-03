# E-T21 SF-RP repro check: the RP-patched sampler must leave every existing hyper bit-identical to the 9f2476f sampler.
# As engineering/E_T21_Proto/P3/p3_repro.R: both preambles (everything above "# ---- Main") are evaluated into separate environments;
# the C++ kernel is loaded once (the same file for both: the snapshot's kernel, H01-patched at 73256b9; ED head 12-03). Short production-setting chains (n = 250, VS, data seed 1, 3000 sweeps,
# 1000 burn-in, warm 200, line rule on, ASIS "fixed", cap fix on) for hyper "fixed", "gamma_rate", "p1" and "p2" at the same chain seed,
# sigma learned, and once more for "fixed" and "p2" with sigma_fixed (the fixed-sigma comparator path); every field of the returned fit
# except the wall-clock "seconds" must be identical(). Then one short "rp" chain (sigma fixed) on the patched sampler: reported, not compared.
# Usage, from the run folder:  Rscript --vanilla rp_repro.R CODE ORIG     (CODE = the run snapshot's code/ folder, ORIG = the 9f2476f file)
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 2L)
code <- normalizePath(args[1], mustWork = TRUE); f_orig <- normalizePath(args[2], mustWork = TRUE)
sdir <- file.path(code, "method", "individual"); f_new <- file.path(sdir, "Individual_Sampler_PMALA_Augmented.R")
cat(sprintf("orig md5 %s | patched md5 %s\n", unname(tools::md5sum(f_orig)), unname(tools::md5sum(f_new))))
f_cpp <- file.path(sdir, "prox_admm_metric.cpp")     # ONE kernel for both R codes: the snapshot's (H01-patched, 73256b9, sha256 ce4cf22c...)
cat(sprintf("C++ kernel %s md5 %s (both R codes run on this kernel)\n", f_cpp, unname(tools::md5sum(f_cpp))))
pre <- function(f) { l <- readLines(f); k <- grep("^# ---- Main", l); stopifnot(length(k) == 1L); parse(text = l[seq_len(k - 1L)]) }
old <- setwd(sdir)
envO <- new.env(parent = globalenv()); eval(pre(f_orig), envO)
envN <- new.env(parent = globalenv()); eval(pre(f_new), envN)
options(rcpp.cache.dir = Sys.getenv("R_USER_CACHE_DIR", unset = tempdir())); envN$load_prox_cpp(file.path(sdir, "prox_admm_metric.cpp")); setwd(old)
stopifnot(!any(grepl('"rp"', deparse(body(envO$gibbs_pmala_aug)), fixed = TRUE)), any(grepl('"rp"', deparse(body(envN$gibbs_pmala_aug)), fixed = TRUE)))
dat <- envN$simulate_data(1L, 250L, 0.5, "VS", "Normal"); y <- dat$y
run <- function(e, hyper, b0, sigma_fixed = NULL, ...) {     # e: the preamble environment (its gibbs_pmala_aug and its settings)
  RNGkind("Mersenne-Twister", "Inversion", "Rejection"); set.seed(30011L)
  e$gibbs_pmala_aug(y, 0.5, order = 2L, a0 = 1, b0 = b0, a_sigma = .1, b_sigma = .1,
    gibbs_iter = 3000L, gibbs_burn = 1000L, delta_init = e$delta_init, lambda_init = NULL,
    adapt_target = e$adapt_target, adapt_gain = e$adapt_gain, adapt_kappa = e$adapt_kappa, delta_bounds = e$delta_bounds, control = e$tf_control,
    metric = e$metric, c_fixed = e$c_metric, rho = e$admm_rho, iters = e$admm_iter, mh = e$mh_correct, adapt = TRUE, init = e$theta_init, warm = 200L,
    gamma_warm = e$gamma_warm, prior_scale = "none", cmap = FALSE, kappa = e$kappa_metric, adapt_all = FALSE, K = e$K_theta,
    asis = TRUE, tol = e$admm_tol, asis_q = "fixed", block = 0L, block_mode = e$block_mode, verbose = FALSE,
    hyper = hyper, h_alpha = 1, h_beta = 1000, metric_sqrt = TRUE, line_q = 40L, line_c = 1.1, floor_kappa = 1e-4, rough = "none",
    sigma_fixed = sigma_fixed, ...)
}
ok <- c()
for (cs in list(list("fixed", 1e-3), list("gamma_rate", 1e-3), list("p1", 1e-3), list("p2", 1), list("fixed", 1e-3, 0.14), list("p2", 1, 0.14))) {
  h <- cs[[1]]; b0 <- cs[[2]]; sf <- if (length(cs) == 3L) cs[[3]] else NULL; lab <- paste0(h, if (is.null(sf)) "" else " (sigma fixed)")
  fo <- run(envO, h, b0, sf); fn <- run(envN, h, b0, sf)
  nm <- setdiff(union(names(fo), names(fn)), "seconds")
  same <- vapply(nm, function(f) identical(fo[[f]], fn[[f]]), NA)
  ok[lab] <- all(same) && identical(names(fo), names(fn))
  cat(sprintf("hyper %-24s | %d fields compared | identical %s%s | lambda~ %.4g q %d | %.0f s / %.0f s\n", lab, length(nm), ok[lab],
              if (all(same)) "" else paste0(" (differ: ", paste(nm[!same], collapse = ", "), ")"),
              fn$line_lambda_tilde, fn$line_q, fo$seconds, fn$seconds))
}
fp <- run(envN, "rp", 1e-3, 0.14)
lp <- fp$lambda[1001:3000]
cat(sprintf("hyper rp (patched only, sigma fixed 0.14) | ell_n %.4g knee %.4g a_n %.4g alpha %g | start lambda %.4g | lambda~ %.4g | q %d | share < ell_n %.3f, < knee %.3f | acc %.3f | %.0f s\n",
            fp$rp$ell, fp$rp$rho, fp$rp$a_n, fp$rp$alpha, fp$lambda[1L], fp$line_lambda_tilde, fp$line_q, mean(lp < fp$rp$ell), mean(lp < fp$rp$rho),
            fp$acc_post, fp$seconds))
stopifnot(all(is.finite(fp$lambda)), all(fp$sigma == 0.14), isTRUE(all.equal(fp$rp$rho, 2 * 1e-4 * 250^2.5)))
if (!all(ok)) { cat("REPRO FAIL\n"); quit(status = 1L) } else cat("REPRO PASS: fixed, gamma_rate, p1, p2 (sigma learned) and fixed, p2 (sigma fixed) bit-identical to 9f2476f\n")
