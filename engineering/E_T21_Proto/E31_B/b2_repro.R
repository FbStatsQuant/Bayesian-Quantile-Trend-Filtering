# E31 Lead B, round 2: the harness sampler at 6dffccb against the one Lead B checked in round 1 (a745240), on the one H01 kernel.
# Asserted identical() on every field (except "seconds"): hyper "fixed", "gamma_rate" (paths untouched by 563a700 and 6dffccb) and "rp" at
# sigma FIXED with and without M1 (6dffccb only relaxes a guard; rp's draws do not use rtgamma_lower). Reported, NOT asserted: "p3" and "p4",
# whose floored draws now take the 563a700 envelope rule (same law, different RNG path: their laws are re-tested by tests 14 and 9 in this
# job). Also one short "rp" chain with sigma LEARNED on the new file (it ran; sigma varies; reported).
# Usage:  Rscript --vanilla b2_repro.R CODE OLD   (CODE = harness snapshot code/, holding the 6dffccb file (0f6cc26d) and the H01 kernel;
#         OLD = the a745240 file, staged in the Lead B run folder's ref/)
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 2L)
code <- normalizePath(args[1], mustWork = TRUE); f_old <- normalizePath(args[2], mustWork = TRUE)
sdir <- file.path(code, "method", "individual"); f_cpp <- file.path(sdir, "prox_admm_metric.cpp"); f_new <- file.path(sdir, "Individual_Sampler_PMALA_Augmented_h.R")
md5 <- c(old = unname(tools::md5sum(f_old)), new = unname(tools::md5sum(f_new)), cpp = unname(tools::md5sum(f_cpp)))
md5_exp <- c(old = "e69388fe725e4865a8fb778a1645276b", new = "a8b888f01fd3f8ac2ff89a15229d663b", cpp = "408cf0b54d59ab3a0e13da8daf0cf465")
for (k in names(md5)) cat(sprintf("%-3s md5 %s (expected %s)\n", k, md5[[k]], md5_exp[[k]]))
stopifnot(identical(md5, md5_exp), any(grepl("E-T21 H01", readLines(f_cpp), fixed = TRUE)))
pre <- function(f) { l <- readLines(f); k <- grep("^# ---- Main", l); stopifnot(length(k) == 1L); parse(text = l[seq_len(k - 1L)]) }
old <- setwd(sdir)
E <- list(O = new.env(parent = globalenv()), N = new.env(parent = globalenv())); eval(pre(f_old), E$O); eval(pre(f_new), E$N)
options(rcpp.cache.dir = Sys.getenv("R_USER_CACHE_DIR", unset = tempdir())); E$N$load_prox_cpp(f_cpp); setwd(old)
dat <- E$N$simulate_data(1L, 250L, 0.5, "VS", "Normal"); y <- dat$y; ell <- 1e-4 * 250^2.5
run <- function(e, hyper, b0 = 1e-3, sigma_fixed = NULL, lambda_init = NULL, rough = "none", ...) {
  RNGkind("Mersenne-Twister", "Inversion", "Rejection"); set.seed(30011L)
  e$gibbs_pmala_aug(y, 0.5, order = 2L, a0 = 1, b0 = b0, a_sigma = .1, b_sigma = .1,
    gibbs_iter = 3000L, gibbs_burn = 1000L, delta_init = e$delta_init, lambda_init = lambda_init,
    adapt_target = e$adapt_target, adapt_gain = e$adapt_gain, adapt_kappa = e$adapt_kappa, delta_bounds = e$delta_bounds, control = e$tf_control,
    metric = e$metric, c_fixed = e$c_metric, rho = e$admm_rho, iters = e$admm_iter, mh = e$mh_correct, adapt = TRUE, init = e$theta_init, warm = 200L,
    gamma_warm = e$gamma_warm, prior_scale = "none", cmap = FALSE, kappa = e$kappa_metric, adapt_all = FALSE, K = e$K_theta,
    asis = TRUE, tol = e$admm_tol, asis_q = "fixed", block = 0L, block_mode = e$block_mode, verbose = FALSE,
    hyper = hyper, metric_sqrt = TRUE, line_q = 40L, line_c = 1.1, rough = rough, sigma_fixed = sigma_fixed, ...)
}
cmp <- function(lab, fo, fn) {
  nm <- setdiff(union(names(fo), names(fn)), "seconds"); same <- vapply(nm, function(f) identical(fo[[f]], fn[[f]]), NA)
  ok <- all(same) && identical(names(fo), names(fn))
  cat(sprintf("%-52s | %2d fields | identical %-5s%s | lambda median %.4g / %.4g\n", lab, length(nm), ok,
              if (all(same)) "" else paste0(" (differ: ", paste(head(nm[!same], 6), collapse = ", "), ")"),
              median(fo$lambda[1001:3000]), median(fn$lambda[1001:3000])))
  ok }
rpa <- list(rp_alpha = 1, floor_kappa = 1e-4)
ok <- c(fixed = cmp("a745240 vs 6dffccb: fixed", run(E$O, "fixed"), run(E$N, "fixed")),
        gamma_rate = cmp("a745240 vs 6dffccb: gamma_rate", run(E$O, "gamma_rate", h_alpha = 1, h_beta = 1000), run(E$N, "gamma_rate", h_alpha = 1, h_beta = 1000)),
        rp_m1 = cmp("a745240 vs 6dffccb: rp sigma fixed, M1, start 10 ell",
                    do.call(run, c(list(E$O, "rp", sigma_fixed = 0.14, lambda_init = 10 * ell, rough = "m1"), rpa)),
                    do.call(run, c(list(E$N, "rp", sigma_fixed = 0.14, lambda_init = 10 * ell, rough = "m1"), rpa))),
        rp_none = cmp("a745240 vs 6dffccb: rp sigma fixed, no M1",
                      do.call(run, c(list(E$O, "rp", sigma_fixed = 0.14), rpa)), do.call(run, c(list(E$N, "rp", sigma_fixed = 0.14), rpa))))
cat("reported only (563a700 changes their RNG path, same law):\n")
invisible(cmp("a745240 vs 6dffccb: p3 (1, 1, 1000), start 10 ell",
              run(E$O, "p3", lambda_init = 10 * ell, h_alpha = 1, h_beta = 1000, floor_kappa = 1e-4),
              run(E$N, "p3", lambda_init = 10 * ell, h_alpha = 1, h_beta = 1000, floor_kappa = 1e-4)))
invisible(cmp("a745240 vs 6dffccb: p4 (1, 1, 1e-4), start 10 ell",
              run(E$O, "p4", lambda_init = 10 * ell, p4v = 1, p4beta = 1, p4kappa = 1e-4), run(E$N, "p4", lambda_init = 10 * ell, p4v = 1, p4beta = 1, p4kappa = 1e-4)))
fl <- do.call(run, c(list(E$N, "rp", lambda_init = 10 * ell, rough = "m1"), rpa))
s <- fl$sigma[1001:3000]
cat(sprintf("6dffccb rp sigma LEARNED, M1: ran | sigma median %.4g, distinct %d | lambda median %.4g | knee %.4g | share < knee %.3f | acc %.3f\n",
            median(s), length(unique(s)), median(fl$lambda[1001:3000]), fl$rp$rho, mean(fl$lambda[1001:3000] < fl$rp$rho), fl$acc_post))
stopifnot(all(is.finite(fl$lambda)), all(is.finite(s)), length(unique(s)) > 100L)
if (!all(ok)) { cat("REPRO2 FAIL:", paste(names(ok)[!ok], collapse = ", "), "\n"); quit(status = 1L) }
cat("REPRO2 PASS: fixed, gamma_rate and rp (sigma fixed, with and without M1) bit-identical between a745240 and 6dffccb\n")
