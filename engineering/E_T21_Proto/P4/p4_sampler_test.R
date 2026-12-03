# E-T21 P4 lead: sampler-level test of P4 (gate G1(b), ALIGNMENT_REGISTER.md), modelled on test 11(c) (P2) and the P3 lead's test 14(c).
# The sampler itself, gibbs_pmala_aug(hyper = "p4", prior_scale = "none"), with sigma learned (IG(5, 2)), cap fix on (line_q = 3), delta
# frozen, ASIS on (asis_q = "poly"), against an importance-sampling reference, in a floor-binding and a floor-free regime. WRONG control:
# test_asis_unfloored = TRUE in the binding regime (the ASIS move ignores the floor; the lambda MH step is unchanged). This is the only test
# that covers the floored P4 ASIS term (lprior = p4_lprior_eta, eta_lo = log ell) inside the real sweep. The sampler file is not edited.
# Usage, on a compute node:  Rscript --vanilla p4_sampler_test.R CODE OUT_RDS
#
# Model: n = 4, k = 0 (r = 1, m = 3), tau = 0.3. P4 on raw lambda: pi(lambda) ∝ lambda^(-v/r - 1) exp(-beta n lambda^(-1/r)) on
# lambda >= ell = kappa n^(r - 1/2) (K = n / lambda ~ Gamma(v, beta) capped), beta = 1. v = 2.9, so the lambda | theta shape is
# sh = m - v/r = 0.1: the theta-marginal behaves like ||D theta||_1^(-sh) near 0 (as test 9(c), "v = 1.9 keeps the spike mild"), which
# keeps the IS weights and lambda's moments of finite variance at n = 4. (The pilot's v = 1 would give sh = 2 here and an IS reference
# of infinite variance; v enters the code only through v/r, which the shape exercises.)
# Target (prior scale "none"; z and sigma integrated): p(theta, eta) ∝ (b_s + sum rho_tau(y - theta))^-(n + a_s)
#   x exp(sh eta - U e^eta - beta n e^(-eta/r)), eta = log lambda >= log ell, U = ||D theta||_1.
# Reference: IS with theta ~ y + t_3 (scale 0.49 I + 1 1', as tests 10(g), 11(c), 14(c)) and, given theta, eta ~ N(eta*, (1.5 s*)^2)
# truncated to [log ell, Inf), eta* the conditional mode of eta (bisection), s* = its Laplace sd. The conditional of eta has
# double-exponential tails on both sides, lighter than the Gaussian proposal, so the weights are bounded in eta. 4e6 draws.
# E sigma is Rao-Blackwellised: E[sigma | theta] = (b_s + rho) / (n + a_s - 1).
# Binding regime: ell at the posterior median of lambda under the UNfloored P4 law (the floor bites ~50%, so the WRONG control has power).
# Free regime: ell at 1e-3 of that median.
# Pre-registered assertions (as test 11(c) / 14(c)): correct chains: min lambda >= ell (binding) and max z < 4 over the theta means and sds,
# E lambda and E sigma; WRONG: max z > 8 or min lambda < ell.
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 2L)
code <- normalizePath(args[1], mustWork = TRUE); out <- args[2]
sdir <- file.path(code, "method", "individual"); lines <- readLines(file.path(sdir, "Individual_Sampler_PMALA_Augmented.R"))
main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L)
old <- setwd(sdir); eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
options(rcpp.cache.dir = Sys.getenv("R_USER_CACHE_DIR", unset = tempdir())); load_prox_cpp(file.path(sdir, "prox_admm_metric.cpp")); setwd(old)
RNGkind("Mersenne-Twister", "Inversion", "Rejection"); t_start <- proc.time()[["elapsed"]]
bm_se <- function(v, nb = 50) { b <- floor(length(v) / nb); sd(colMeans(matrix(v[1:(b * nb)], b, nb))) / sqrt(nb) }
is_ref <- function(G, lw) { w <- exp(lw - max(lw)); w <- w / sum(w); m <- colSums(G * w); C <- G - rep(m, each = nrow(G)); v <- colSums(C^2 * w)
  list(m = m, s = sqrt(v), se_m = sqrt(colSums(w^2 * C^2)), se_s = sqrt(colSums(w^2 * (C^2 - rep(v, each = nrow(G)))^2)) / (2 * sqrt(v)), ess = 1 / sum(w^2), w = w) }
wmean <- function(w, f) { mu <- sum(w * f); c(mu, sqrt(sum(w^2 * (f - mu)^2))) }
zsf <- function(S, ref) { m1 <- colMeans(S); se1 <- apply(S, 2, bm_se); s1 <- apply(S, 2, sd)
  se_s1 <- apply(S, 2, function(v) bm_se((v - mean(v))^2)) / (2 * s1)
  c(mean = max(abs(m1 - ref$m) / sqrt(se1^2 + ref$se_m^2)), sd = max(abs(s1 - ref$s) / sqrt(se_s1^2 + ref$se_s^2))) }
zsc <- function(v, mu_se) abs(mean(v) - mu_se[1]) / sqrt(bm_se(v)^2 + mu_se[2]^2)
cat("== P4 sampler test (E-T21 G1(b)): gibbs_pmala_aug(hyper = \"p4\", prior_scale = \"none\"), sigma learned, n = 4, vs IS; binding / free; WRONG = ASIS unfloored ==\n")

set.seed(151); nn <- 4; ord <- 0L; r <- ord + 1; mm <- nn - ord - 1L; tt <- 0.3; as_s <- 5; bs_s <- 2; v4 <- 2.9; be4 <- 1; sh <- mm - v4 / r
yy <- cumsum(rnorm(nn, 0, 0.5))
Nis <- 4e6; nu <- 3; Sig <- 0.49 * diag(nn) + 1; Rs <- chol(Sig); Si <- chol2inv(Rs); set.seed(152)
Tn <- (matrix(rnorm(Nis * nn), Nis, nn) %*% Rs) / sqrt(rchisq(Nis, nu) / nu); G <- rep(yy, each = Nis) + Tn
lq <- -((nu + nn) / 2) * log1p(rowSums((Tn %*% Si) * Tn) / nu); rm(Tn)
rs <- rowSums(rho_tau(rep(yy, each = Nis) - G, tt)); U <- rowSums(abs(G[, -1] - G[, -nn]))
lsig <- -(nn + as_s) * log(bs_s + rs); fs <- (bs_s + rs) / (nn + as_s - 1); rm(rs)
g1 <- function(e) sh - U * exp(e) + (be4 * nn / r) * exp(-e / r)          # d/d eta of the eta conditional (strictly decreasing)
lo <- rep(-60, Nis); hi <- rep(60, Nis); stopifnot(all(g1(lo) > 0), all(g1(hi) < 0))
for (it in 1:45) { mid <- (lo + hi) / 2; pos <- g1(mid) > 0; lo[pos] <- mid[pos]; hi[!pos] <- mid[!pos] }
mu_e <- (lo + hi) / 2; s_e <- 1.5 / sqrt(U * exp(mu_e) + (be4 * nn / r^2) * exp(-mu_e / r)); rm(lo, hi, mid, pos)
draw_ref <- function(ell) {                     # eta ~ N(mu_e, s_e^2) on [log ell, Inf); returns lambda and the log weight
  lle <- if (ell > 0) log(ell) else -Inf
  p0 <- pnorm(lle, mu_e, s_e, lower.tail = FALSE, log.p = TRUE)
  eta <- pmax(qnorm(p0 + log(runif(Nis)), mu_e, s_e, lower.tail = FALSE, log.p = TRUE), lle)
  lw <- lsig + sh * eta - U * exp(eta) - be4 * nn * exp(-eta / r) - lq - (dnorm(eta, mu_e, s_e, log = TRUE) - p0)
  list(lam = exp(eta), lw = lw) }
set.seed(153); D0 <- draw_ref(0); w0 <- exp(D0$lw - max(D0$lw)); w0 <- w0 / sum(w0)
o <- order(D0$lam); ell_med <- D0$lam[o][which(cumsum(w0[o]) >= 0.5)[1]]
cat(sprintf("   unfloored P4 posterior: median lambda %.4f | IS ESS %.0f | E sigma %.4f | data y = %s\n", ell_med, 1 / sum(w0^2),
  sum(w0 * fs), paste(sprintf("%.3f", yy), collapse = " ")))
rm(D0, w0, o)
res <- list()
for (cs in list(list(lab = "binding", ell = ell_med, wrong = FALSE), list(lab = "binding", ell = ell_med, wrong = TRUE),
                list(lab = "free", ell = 1e-3 * ell_med, wrong = FALSE))) {
  ell <- cs$ell; kap <- ell / nn^(ord + 0.5)
  set.seed(154); D <- draw_ref(ell); ref <- is_ref(G, D$lw)
  p_bind <- { D0 <- draw_ref(0); w0 <- exp(D0$lw - max(D0$lw)); sum(w0 * (D0$lam < ell)) / sum(w0) }; rm(D0, w0)
  lam_ex <- wmean(ref$w, D$lam); sig_ex <- wmean(ref$w, fs)
  set.seed(155); Mg <- 200000L; t0 <- proc.time()[["elapsed"]]
  fit <- gibbs_pmala_aug(yy, tt, ord, 1, 1e-3, as_s, bs_s, Mg, 5000L, delta_init, NULL, adapt_target, adapt_gain, adapt_kappa, delta_bounds, tf_control,
                         metric = "curv", iters = 300L, init = "y", warm = 0L, prior_scale = "none", kappa = 3, asis = TRUE, asis_q = "poly",
                         adapt = FALSE, adapt_all = FALSE, verbose = FALSE, metric_sqrt = TRUE, line_q = 3L, hyper = "p4",
                         p4v = v4, p4beta = be4, p4kappa = kap, test_asis_unfloored = cs$wrong)
  secs <- proc.time()[["elapsed"]] - t0
  stopifnot(isTRUE(all.equal(fit$p4_floor, ell)), isTRUE(all.equal(fit$p4_beta, be4)), fit$hyper == "p4")
  post <- 5001:Mg; Lg <- fit$lambda[post]; Sgc <- fit$sigma[post]
  z <- c(zsf(fit$theta, ref), lam = zsc(Lg, lam_ex), sig = zsc(Sgc, sig_ex))
  lab <- if (cs$wrong) "WRONG ASIS unfloored" else "correct"
  cat(sprintf("   %-7s ell = %.4g (untruncated P(lambda < ell) %.3f): %-20s | IS ESS %.0f | theta acc %.2f | lambda-MH acc %.3f | min lambda / ell %.4f | at-floor %.3f | max |mean z| %.2f | max |sd z| %.2f | E lambda %.4f vs %.4f (z %.2f) | E sigma %.4f vs %.4f (z %.2f) | %.0f s\n",
    cs$lab, ell, p_bind, lab, ref$ess, fit$acc_post, fit$lambda_acc, min(Lg) / ell, mean(Lg < 1.01 * ell), z[1], z[2], mean(Lg), lam_ex[1], z[3],
    mean(Sgc), sig_ex[1], z[4], secs))
  pass <- if (!cs$wrong) (cs$lab == "free" || min(fit$lambda) >= ell) && max(z) < 4 else (max(z) > 8 || min(Lg) < ell)
  res[[length(res) + 1L]] <- data.frame(regime = cs$lab, variant = lab, ell = ell, p_untrunc_below = p_bind, is_ess = ref$ess,
    acc = fit$acc_post, lambda_acc = fit$lambda_acc, min_over_ell = min(Lg) / ell, at_floor = mean(Lg < 1.01 * ell),
    z_mean = z[[1]], z_sd = z[[2]], z_lam = z[[3]], z_sig = z[[4]], E_lam = mean(Lg), E_lam_ref = lam_ex[1], E_sig = mean(Sgc), E_sig_ref = sig_ex[1],
    secs = secs, pass = pass)
}
tab <- do.call(rbind, res); ok <- all(tab$pass)
total <- proc.time()[["elapsed"]] - t_start
cat(sprintf("== P4 SAMPLER TEST: %s (%d/%d rows as required) | %.0f s elapsed\n", if (ok) "PASSED" else "FAILED", sum(tab$pass), nrow(tab), total))
saveRDS(list(table = tab, ok = ok, seconds = total, host = Sys.info()[["nodename"]]), out)
if (!ok) quit(status = 1L)
