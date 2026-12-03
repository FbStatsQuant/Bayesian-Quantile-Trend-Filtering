# E-T21 P4 lead: sampler-level test of P4, v2 (gate G1(b) rerun for Astra-H H03, ALIGNMENT_REVIEW_ASTRA.md 4462caf; HQ GO 12-03).
# Same sampler runs as p4_sampler_test.R (v1, job 3051687): gibbs_pmala_aug(hyper = "p4", prior_scale = "none"), sigma learned (IG(5, 2)),
# n = 4, k = 0, cap fix (line_q = 3), delta frozen, ASIS on (asis_q = "poly"); floor-binding and floor-free regimes; WRONG control
# test_asis_unfloored = TRUE (binding). Run against the H01-patched C++ (fresh snapshot code_h01/, prox_admm_metric.cpp ce4cf22c...).
# What changes is the REFERENCE. v1 used importance sampling with a Gaussian proposal for log lambda; H03: near-polynomial theta that
# proposal's mass vanishes faster than the target's, so the IS second moment need not be finite and the IS standard errors need not
# calibrate z. v2 uses Astra-H's DIRECT accept-reject reference, which gives independent exact draws from the target:
#   (1) lambda from the capped P4 prior itself: K ~ Gamma(v, beta) truncated to K <= n ell^(-1/r) (inverse CDF), lambda = (n / K)^r;
#   (2) given lambda, the n - 1 differences of theta iid Laplace(rate lambda) (p(theta | lambda) ∝ lambda^m e^(-lambda ||D theta||_1),
#       k = 0, is exactly this with a flat intercept);
#   (3) sigma ~ IG(a_s + n - 1, b_s) (absorbs sigma^-(n-1) of observations 2..n); the first residual e1 ~ ALD(0, sigma, tau) (density
#       tau(1 - tau)/sigma exp(-rho_tau(e)/sigma)), theta_1 = y_1 - e1 (the intercept proposal from observation 1); theta = theta_1 + cumsum;
#   (4) accept with probability exp(-sum_{i >= 2} rho_tau(y_i - theta_i) / sigma) <= 1.
# The accepted draws are iid from p(theta, lambda, sigma | y), so the reference standard errors are plain iid ones. The moments they use
# are finite here: E lambda^2 needs E K^-2 < Inf (v = 2.9 > 2, the prior bound); the theta sd's standard error needs fourth moments of
# the Laplace differences, E lambda^-4 ∝ E K^4 < Inf. The reference is written independently of the sampler's P4 helpers
# (draw_p4_prior, p4_logw are not used), so a shared formula error cannot move both sides.
# Model constants as v1: tau = 0.3, a_s = 5, b_s = 2, v = 2.9 (sh = m - v/r = 0.1), beta = 1, same data y (set.seed(151)).
# Binding regime: ell at the posterior median of lambda under the UNfloored P4 law (from its own accept-reject draws). Free: 1e-3 of it.
# Pre-registered assertions (as v1, test 11(c), 14(c)): correct chains: min lambda >= ell (binding) and max z < 4 over the theta means and
# sds, E lambda and E sigma; WRONG: max z > 8 or min lambda < ell. The reference must reach NACC accepted draws per regime.
# Usage, on a compute node:  Rscript --vanilla p4_sampler_test_v2.R CODE OUT_RDS
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 2L)
code <- normalizePath(args[1], mustWork = TRUE); out <- args[2]
sdir <- file.path(code, "method", "individual"); lines <- readLines(file.path(sdir, "Individual_Sampler_PMALA_Augmented.R"))
main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L)
cpp <- file.path(sdir, "prox_admm_metric.cpp"); cat(sprintf("sampler C++ %s md5 %s\n", cpp, unname(tools::md5sum(cpp))))
old <- setwd(sdir); eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
options(rcpp.cache.dir = Sys.getenv("R_USER_CACHE_DIR", unset = tempdir())); load_prox_cpp(cpp); setwd(old)
RNGkind("Mersenne-Twister", "Inversion", "Rejection"); t_start <- proc.time()[["elapsed"]]
bm_se <- function(v, nb = 50) { b <- floor(length(v) / nb); sd(colMeans(matrix(v[1:(b * nb)], b, nb))) / sqrt(nb) }
cat("== P4 sampler test v2 (G1(b), H03): gibbs_pmala_aug(hyper = \"p4\", prior_scale = \"none\"), sigma learned, n = 4, vs a DIRECT accept-reject reference ==\n")

set.seed(151); nn <- 4; ord <- 0L; r <- ord + 1; mm <- nn - ord - 1L; tt <- 0.3; as_s <- 5; bs_s <- 2; v4 <- 2.9; be4 <- 1
yy <- cumsum(rnorm(nn, 0, 0.5))
NACC <- 1e6; CHUNK <- 1e6; MAXPROP <- 3e8
rho <- function(u) u * (tt - (u < 0))                                  # check loss, written here (not the sampler's rho_tau)
ref_draws <- function(ell) {                                           # iid draws from the target by accept-reject (header (1)-(4))
  Kmax <- if (ell > 0) nn * ell^(-1 / r) else Inf; pK <- pgamma(Kmax, v4, be4)
  acc_l <- list(); nacc <- 0; nprop <- 0
  while (nacc < NACC && nprop < MAXPROP) {
    N <- CHUNK; nprop <- nprop + N
    K <- qgamma(runif(N) * pK, v4, be4); lam <- (nn / K)^r
    D <- matrix(rexp(N * (nn - 1L), 1) * sample(c(-1, 1), N * (nn - 1L), replace = TRUE), N, nn - 1L) / lam
    sig <- 1 / rgamma(N, as_s + nn - 1, rate = bs_s)
    pos <- runif(N) < 1 - tt                                           # ALD(0, sigma, tau): P(e > 0) = 1 - tau
    e1 <- ifelse(pos, rexp(N, tt / sig), -rexp(N, (1 - tt) / sig))
    C <- D; for (j in seq_len(nn - 1L)[-1]) C[, j] <- C[, j - 1L] + D[, j]   # row cumulative sums
    th <- (yy[1] - e1) + cbind(0, C)
    la <- -rowSums(rho(rep(yy[-1], each = N) - th[, -1, drop = FALSE])) / sig
    ok <- log(runif(N)) < la
    acc_l[[length(acc_l) + 1L]] <- list(th = th[ok, , drop = FALSE], lam = lam[ok], sig = sig[ok]); nacc <- nacc + sum(ok) }
  stopifnot(nacc >= NACC)
  list(theta = do.call(rbind, lapply(acc_l, `[[`, "th")), lambda = unlist(lapply(acc_l, `[[`, "lam")), sigma = unlist(lapply(acc_l, `[[`, "sig")),
       acc = nacc / nprop, nprop = nprop) }
mom <- function(x) { m <- mean(x); s <- sd(x); n <- length(x)
  c(m = m, se_m = s / sqrt(n), s = s, se_s = sd((x - m)^2) / (2 * s * sqrt(n))) }

set.seed(152); U0 <- ref_draws(0); ell_med <- median(U0$lambda)
cat(sprintf("   unfloored reference: %d accepted of %.3g proposals (acceptance %.4f) | median lambda %.4f | E sigma %.4f | data y = %s\n",
  length(U0$lambda), U0$nprop, U0$acc, ell_med, mean(U0$sigma), paste(sprintf("%.3f", yy), collapse = " ")))
res <- list()
for (cs in list(list(lab = "binding", ell = ell_med, wrong = FALSE), list(lab = "binding", ell = ell_med, wrong = TRUE),
                list(lab = "free", ell = 1e-3 * ell_med, wrong = FALSE))) {
  ell <- cs$ell; kap <- ell / nn^(ord + 0.5); p_bind <- mean(U0$lambda < ell)
  set.seed(if (cs$lab == "binding") 153 else 156); Rf <- ref_draws(ell)
  Mt <- apply(Rf$theta, 2L, mom); ML <- mom(Rf$lambda); MS <- mom(Rf$sigma)
  set.seed(155); Mg <- 200000L; t0 <- proc.time()[["elapsed"]]
  fit <- gibbs_pmala_aug(yy, tt, ord, 1, 1e-3, as_s, bs_s, Mg, 5000L, delta_init, NULL, adapt_target, adapt_gain, adapt_kappa, delta_bounds, tf_control,
                         metric = "curv", iters = 300L, init = "y", warm = 0L, prior_scale = "none", kappa = 3, asis = TRUE, asis_q = "poly",
                         adapt = FALSE, adapt_all = FALSE, verbose = FALSE, metric_sqrt = TRUE, line_q = 3L, hyper = "p4",
                         p4v = v4, p4beta = be4, p4kappa = kap, test_asis_unfloored = cs$wrong)
  secs <- proc.time()[["elapsed"]] - t0
  stopifnot(isTRUE(all.equal(fit$p4_floor, ell)), isTRUE(all.equal(fit$p4_beta, be4)), fit$hyper == "p4")
  post <- 5001:Mg; Lg <- fit$lambda[post]; Sgc <- fit$sigma[post]; Th <- fit$theta
  m1 <- colMeans(Th); s1 <- apply(Th, 2L, sd); se1 <- apply(Th, 2L, bm_se); se_s1 <- apply(Th, 2L, function(v) bm_se((v - mean(v))^2)) / (2 * s1)
  z <- c(mean = max(abs(m1 - Mt["m", ]) / sqrt(se1^2 + Mt["se_m", ]^2)), sd = max(abs(s1 - Mt["s", ]) / sqrt(se_s1^2 + Mt["se_s", ]^2)),
         lam = abs(mean(Lg) - ML[["m"]]) / sqrt(bm_se(Lg)^2 + ML[["se_m"]]^2), sig = abs(mean(Sgc) - MS[["m"]]) / sqrt(bm_se(Sgc)^2 + MS[["se_m"]]^2))
  lab <- if (cs$wrong) "WRONG ASIS unfloored" else "correct"
  cat(sprintf("   %-7s ell = %.4g (unfloored P(lambda < ell) %.3f): %-20s | ref %d iid (acc %.4f) | theta acc %.2f | lambda-MH acc %.3f | min lambda / ell %.4f | at-floor %.3f | max |mean z| %.2f | max |sd z| %.2f | E lambda %.4f vs %.4f (z %.2f) | E sigma %.4f vs %.4f (z %.2f) | %.0f s\n",
    cs$lab, ell, p_bind, lab, length(Rf$lambda), Rf$acc, fit$acc_post, fit$lambda_acc, min(Lg) / ell, mean(Lg < 1.01 * ell), z[1], z[2],
    mean(Lg), ML[["m"]], z[3], mean(Sgc), MS[["m"]], z[4], secs))
  pass <- if (!cs$wrong) (cs$lab == "free" || min(fit$lambda) >= ell) && max(z) < 4 else (max(z) > 8 || min(Lg) < ell)
  res[[length(res) + 1L]] <- data.frame(regime = cs$lab, variant = lab, ell = ell, p_unfloored_below = p_bind, ref_n = length(Rf$lambda), ref_acc = Rf$acc,
    acc = fit$acc_post, lambda_acc = fit$lambda_acc, min_over_ell = min(Lg) / ell, at_floor = mean(Lg < 1.01 * ell),
    z_mean = z[[1]], z_sd = z[[2]], z_lam = z[[3]], z_sig = z[[4]], E_lam = mean(Lg), E_lam_ref = ML[["m"]], E_sig = mean(Sgc), E_sig_ref = MS[["m"]],
    secs = secs, pass = pass)
}
tab <- do.call(rbind, res); ok <- all(tab$pass)
total <- proc.time()[["elapsed"]] - t_start
cat(sprintf("== P4 SAMPLER TEST v2: %s (%d/%d rows as required) | %.0f s elapsed\n", if (ok) "PASSED" else "FAILED", sum(tab$pass), nrow(tab), total))
saveRDS(list(table = tab, ok = ok, seconds = total, ell_med = ell_med, ref_acc_unfloored = U0$acc, host = Sys.info()[["nodename"]]), out)
if (!ok) quit(status = 1L)
