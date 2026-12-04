# E31 Lead B repro check: the MERGED harness sampler (a745240, ..._h.R) must reproduce, bit for bit (identical() on every returned field
# except the wall-clock "seconds"), each source it was merged from, on ONE H01-patched kernel (loaded once; both R codes call it):
#   vs 9f2476f (the shared E-21 sampler):  hyper "fixed", "gamma_rate", "p1", "p2", "p4" (sigma learned) and "fixed", "p2" (sigma fixed);
#                                          p4 at the harness P4 settings (v = 1, beta = 1, kappa = 1e-4), per the CT Fable's FG note;
#   vs the P3 copy (1faca4d; its gibbs_pmala_aug is b1dc6ea's, which G2 signed off; 1faca4d changed test 14 only):  "p3" at the harness
#                                          P3 settings ((a, alpha, beta) = (1, 1, 1000), kappa 1e-4, sigma learned, rough "none");
#   vs the RP copy (2e38c44, SF-RP's Sol-reviewed code):  "rp" at the harness P6 settings (alpha 1, kappa 1e-4, sigma fixed, rough "m1"),
#                                          and once with rough "none";
#   the merged file against itself:        order omitted (the O16 default 2L) vs order = 2L, for "p3".
# Short production-setting chains as in the P3 / SF-RP repro scripts: n = 250, VS, data seed 1, tau 0.5, 3000 sweeps, 1000 burn-in, warm
# 200, line rule (q 40, c = 1.1), ASIS "fixed", square-root metric. P3 / P4 / P6 also start from a harness dispersed start (10 ell_n).
# Usage:  Rscript --vanilla b_repro.R CODE REF   (CODE = the harness run snapshot's code/; REF = folder with the three source files
#         Individual_Sampler_PMALA_Augmented_9f2476f.R, _p3_1faca4d.R, _rp_2e38c44.R; see STAGING.md)
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 2L)
code <- normalizePath(args[1], mustWork = TRUE); ref <- normalizePath(args[2], mustWork = TRUE)
sdir <- file.path(code, "method", "individual"); f_cpp <- file.path(sdir, "prox_admm_metric.cpp")
files <- c(H  = file.path(sdir, "Individual_Sampler_PMALA_Augmented_h.R"),
           O  = file.path(ref, "Individual_Sampler_PMALA_Augmented_9f2476f.R"),
           P3 = file.path(ref, "Individual_Sampler_PMALA_Augmented_p3_1faca4d.R"),
           RP = file.path(ref, "Individual_Sampler_PMALA_Augmented_rp_2e38c44.R"))
md5_exp <- c(H = "e69388fe725e4865a8fb778a1645276b", O = "0a70606aadc877b72fb0da9f5cce80ca", P3 = "a7124e6f1fb47f7a0a169ccb371aec37",
             RP = "e9a02a80020834a7652239504de152d1", cpp = "408cf0b54d59ab3a0e13da8daf0cf465")
md5 <- c(vapply(files, function(f) unname(tools::md5sum(f)), ""), cpp = unname(tools::md5sum(f_cpp)))
for (k in names(md5)) cat(sprintf("%-3s md5 %s (expected %s)\n", k, md5[[k]], md5_exp[[k]]))
stopifnot(identical(md5[names(md5_exp)], md5_exp), any(grepl("E-T21 H01", readLines(f_cpp), fixed = TRUE)))
pre <- function(f) { l <- readLines(f); k <- grep("^# ---- Main", l); stopifnot(length(k) == 1L); parse(text = l[seq_len(k - 1L)]) }
old <- setwd(sdir)
E <- lapply(files, function(f) { e <- new.env(parent = globalenv()); eval(pre(f), e); e })
options(rcpp.cache.dir = Sys.getenv("R_USER_CACHE_DIR", unset = tempdir())); E$H$load_prox_cpp(f_cpp); setwd(old)   # one kernel for all four
dat <- E$H$simulate_data(1L, 250L, 0.5, "VS", "Normal"); y <- dat$y; ell <- 1e-4 * 250^2.5
run <- function(e, hyper, b0 = 1e-3, sigma_fixed = NULL, lambda_init = NULL, rough = "none", order_arg = TRUE, ...) {
  a <- list(y, 0.5, a0 = 1, b0 = b0, a_sigma = .1, b_sigma = .1,
    gibbs_iter = 3000L, gibbs_burn = 1000L, delta_init = e$delta_init, lambda_init = lambda_init,
    adapt_target = e$adapt_target, adapt_gain = e$adapt_gain, adapt_kappa = e$adapt_kappa, delta_bounds = e$delta_bounds, control = e$tf_control,
    metric = e$metric, c_fixed = e$c_metric, rho = e$admm_rho, iters = e$admm_iter, mh = e$mh_correct, adapt = TRUE, init = e$theta_init, warm = 200L,
    gamma_warm = e$gamma_warm, prior_scale = "none", cmap = FALSE, kappa = e$kappa_metric, adapt_all = FALSE, K = e$K_theta,
    asis = TRUE, tol = e$admm_tol, asis_q = "fixed", block = 0L, block_mode = e$block_mode, verbose = FALSE,
    hyper = hyper, metric_sqrt = TRUE, line_q = 40L, line_c = 1.1, rough = rough, sigma_fixed = sigma_fixed, ...)
  if (order_arg) a <- c(a[1:2], list(order = 2L), a[-(1:2)])
  RNGkind("Mersenne-Twister", "Inversion", "Rejection"); set.seed(30011L)
  do.call(e$gibbs_pmala_aug, a)
}
cmp <- function(lab, fo, fn) {
  nm <- setdiff(union(names(fo), names(fn)), "seconds"); same <- vapply(nm, function(f) identical(fo[[f]], fn[[f]]), NA)
  ok <- all(same) && identical(names(fo), names(fn))
  cat(sprintf("%-58s | %2d fields | identical %-5s%s | lambda~ %.4g q %d | lambda median %.4g | %.0f s / %.0f s\n", lab, length(nm), ok,
              if (all(same)) "" else paste0(" (differ: ", paste(nm[!same], collapse = ", "), ")"),
              fn$line_lambda_tilde, fn$line_q, median(fn$lambda[1001:3000]), fo$seconds, fn$seconds))
  ok }
ok <- c()
p4a <- list(p4v = 1, p4beta = 1, p4kappa = 1e-4)
p3a <- list(h_alpha = 1, h_beta = 1000, floor_kappa = 1e-4)
rpa <- list(rp_alpha = 1, floor_kappa = 1e-4)
ok["fixed"]      <- cmp("9f2476f vs merged: fixed (G)",                 run(E$O, "fixed"), run(E$H, "fixed"))
ok["gamma_rate"] <- cmp("9f2476f vs merged: gamma_rate",                run(E$O, "gamma_rate", h_alpha = 1, h_beta = 1000), run(E$H, "gamma_rate", h_alpha = 1, h_beta = 1000))
ok["p1"]         <- cmp("9f2476f vs merged: p1",                        run(E$O, "p1", floor_kappa = 1e-4), run(E$H, "p1", floor_kappa = 1e-4))
ok["p2"]         <- cmp("9f2476f vs merged: p2",                        run(E$O, "p2", b0 = 1, floor_kappa = 1e-4), run(E$H, "p2", b0 = 1, floor_kappa = 1e-4))
ok["p4"]         <- cmp("9f2476f vs merged: p4 (v 1, beta 1, kappa 1e-4, start 10 ell)",
                        do.call(run, c(list(E$O, "p4", lambda_init = 10 * ell), p4a)), do.call(run, c(list(E$H, "p4", lambda_init = 10 * ell), p4a)))
ok["fixed_sf"]   <- cmp("9f2476f vs merged: fixed, sigma fixed 0.14",   run(E$O, "fixed", sigma_fixed = 0.14), run(E$H, "fixed", sigma_fixed = 0.14))
ok["p2_sf"]      <- cmp("9f2476f vs merged: p2, sigma fixed 0.14",      run(E$O, "p2", b0 = 1, sigma_fixed = 0.14, floor_kappa = 1e-4),
                                                                        run(E$H, "p2", b0 = 1, sigma_fixed = 0.14, floor_kappa = 1e-4))
ok["p3"]         <- cmp("p3 copy 1faca4d vs merged: p3 (1, 1, 1000), start 10 ell",
                        do.call(run, c(list(E$P3, "p3", lambda_init = 10 * ell), p3a)), do.call(run, c(list(E$H, "p3", lambda_init = 10 * ell), p3a)))
ok["rp_m1"]      <- cmp("rp copy 2e38c44 vs merged: rp, M1, sigma fixed, start 10 ell",
                        do.call(run, c(list(E$RP, "rp", sigma_fixed = 0.14, lambda_init = 10 * ell, rough = "m1"), rpa)),
                        do.call(run, c(list(E$H, "rp", sigma_fixed = 0.14, lambda_init = 10 * ell, rough = "m1"), rpa)))
ok["rp_none"]    <- cmp("rp copy 2e38c44 vs merged: rp, no M1, sigma fixed, knee start",
                        do.call(run, c(list(E$RP, "rp", sigma_fixed = 0.14), rpa)), do.call(run, c(list(E$H, "rp", sigma_fixed = 0.14), rpa)))
ok["order_dflt"] <- cmp("merged: p3 with order omitted vs order = 2L",
                        do.call(run, c(list(E$H, "p3", lambda_init = 10 * ell), p3a)), do.call(run, c(list(E$H, "p3", lambda_init = 10 * ell, order_arg = FALSE), p3a)))
if (!all(ok)) { cat("REPRO FAIL:", paste(names(ok)[!ok], collapse = ", "), "\n"); quit(status = 1L) }
cat("REPRO PASS: merged sampler bit-identical to 9f2476f (fixed, gamma_rate, p1, p2, p4; fixed and p2 at sigma fixed), to the p3 copy (p3) and to the rp copy (rp, with and without M1); order default = 2L\n")
