# E31 Lead A: FS-03 exactness test for prior P5 (the growing-shape Gamma, PHASE_A_FINAL prop:v5, menu row 5) in the ACTUAL harness
# configuration (HQ PLAN_FINAL §4c, b4502e9: M1 with lambda sampled in the soft-floor arms is OK, conditional on an exactness test in the
# actual configuration; ALIGNMENT_REGISTER_SF FG-3 / G-2). Sampler: the E-T21 shared-harness sampler Individual_Sampler_PMALA_Augmented_h.R
# (sha256 597fbcf0...) with the H01-patched kernel (sha256 ce4cf22c...), loaded exactly as harness_run.R loads it.
#
# Configuration under test (= harness_priors.R entry P5 + harness_run.R base_args; only n, the data, a0/b0 and the run length differ):
#   gibbs_pmala_aug(hyper = "fixed", a0 = large shape, b0 = a0 / lambda_bar, prior_scale = "none", sigma_fixed = sigma0, rough = "m1",
#                   order = 2 (k = 2), metric "curv" + square-root kernel, collapsed line draws with the line rule (line_c = 1.1, q frozen at the
#                   end of burn-in), ASIS on with asis_q = "fixed", init = "data", 200 warm sweeps with lambda held, delta adapted in burn-in and
#                   frozen after, K = 1, dispersed lambda start (5 x the prior mean, the analogue of LAMBDA_MULT = 10 x ell_n = 5 x 2 ell_n)).
#   n = 10 (m = n - k - 1 = 7); the asis_q grid clamps to q = 4 (cubic basis, complement dimension n - q = 6); burn-in line_q = 6 = n - r - 1.
#
# Target. sigma is fixed, so with z and lambda integrated out the posterior is
#   pi(theta, lambda | y) ∝ prod_i exp(-rho_tau(y_i - theta_i) / sigma0) * lambda^(a0 + m - 1) exp(-(b0 + U) lambda),  U = ||D theta||_1,
# (the Laplace prior lambda^m exp(-lambda U) with a flat polynomial part, the Gamma(a0, b0) prior, prior scale "none").
# EXACT reference by accept-reject (iid draws, as in P3 test 14(c) and the P4 H03 test): propose theta_i = y_i - eps_i, eps_i iid ALD(0, sigma0,
# tau) (the likelihood factor, normalised), and lambda ~ Gamma(a0 + m, b0) (the prior times lambda^m); accept with probability exp(-lambda U) <= 1.
# The reference is written from the target alone; it uses none of the sampler's kernels.
#
# Regimes (the data y and sigma0 are fixed; lambda_bar = the prior mean, i.e. 2 ell in the P5 parametrisation, is set per regime so that the
# accept-reject acceptance is ACC_TARGET = 0.02: the penalty then carries ~4 nats and binds on theta, and the reference stays cheap):
#   A: a0 = n log(e n) at n = 10 (= 33.03, the P5 shape law at the test's n): lambda is genuinely sampled (posterior shape a0 + m = 40);
#   B: a0 = 500 log(500 e)  (= 3607.3, the P5 shape at the smoke's n = 500): the "huge a0" magnitudes of the actual runs;
#   C: a0 = 2000 log(2000 e) (= 17202, the P5 shape at n = 2000).
# Variants (one Slurm task each; INDEX = row of VARIANTS):
#   1 A tau 0.5 M1 correct | 2 A tau 0.5 rough "none" (twin; correct) | 3 A tau 0.5 WRONG qjac | 4 A tau 0.5 WRONG M1 at 2 lambda
#   5 A tau 0.3 M1 correct | 6 B tau 0.5 M1 correct | 7 B tau 0.5 WRONG qjac | 8 C tau 0.5 M1 correct
# WRONG controls: "qjac" = the sampler's own test hook test_rough_wrong = "qjac" (M1 with Jacobian n - q - 1); "m1_2lambda" = M1 run at 2 lambda
# instead of the current lambda (rough_step wrapped in globalenv, the way test 10(j) wraps line_sweep_c): an M1 that conditions on the wrong
# lambda, the failure FS-03 is about.
# Statistics: theta_i means and sds (i = 1..n), E lambda, E U; z = |chain - reference| / sqrt(se_chain^2 + se_ref^2), chain se by batch means
# (50 batches), reference se iid (sd / sqrt(N); sd's se from the 4th central moment). Retained sweeps only.
# PRE-REGISTERED GATES (fixed before any run): correct variants: max z < 4, sigma held at sigma0 throughout, M1 called once per post-warm sweep
# (0 times for the twin), lambda not constant after the hold; WRONG variants: max z > 8. The task exits 0 iff its gate passes.
# Usage (compute node only):  Rscript --vanilla fs03_test.R CODE OUT_DIR INDEX
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 3L)
code <- normalizePath(args[1], mustWork = TRUE); out <- args[2]; idx <- as.integer(args[3])
dir.create(out, showWarnings = FALSE, recursive = TRUE)
VARIANTS <- data.frame(
  id     = c("A_t50_m1", "A_t50_none", "A_t50_WRONG_qjac", "A_t50_WRONG_m1_2lambda", "A_t30_m1", "B_t50_m1", "B_t50_WRONG_qjac", "C_t50_m1"),
  regime = c("A", "A", "A", "A", "A", "B", "B", "C"),
  tau    = c(0.5, 0.5, 0.5, 0.5, 0.3, 0.5, 0.5, 0.5),
  rough  = c("m1", "none", "m1", "m1", "m1", "m1", "m1", "m1"),
  wrong  = c("none", "none", "qjac", "m1_2lambda", "none", "none", "qjac", "none"), stringsAsFactors = FALSE)
stopifnot(idx >= 1L, idx <= nrow(VARIANTS)); v <- as.list(VARIANTS[idx, ])
N_TEST <- 10L; ORD <- 2L; SIGMA0 <- 0.25; ACC_TARGET <- 0.02; N_REF <- 250000L; ITER <- 200000L; BURN <- 10000L; WARM <- 200L; LINE_Q_BURN <- 6L
A0 <- c(A = N_TEST * log(exp(1) * N_TEST), B = 500 * log(exp(1) * 500), C = 2000 * log(exp(1) * 2000))

# ---- load the harness sampler exactly as harness_run.R does --------------------------------------------------------------------------
sdir <- file.path(code, "method", "individual"); sfile <- file.path(sdir, "Individual_Sampler_PMALA_Augmented_h.R")
lines <- readLines(sfile); main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L)
old <- setwd(sdir); eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
options(rcpp.cache.dir = Sys.getenv("R_USER_CACHE_DIR", unset = tempdir())); load_prox_cpp(file.path(sdir, "prox_admm_metric.cpp")); setwd(old)
kern <- readLines(file.path(sdir, "prox_admm_metric.cpp")); stopifnot(any(grepl("E-T21 H01", kern, fixed = TRUE)))
stopifnot(identical(eval(formals(gibbs_pmala_aug)$order), 2L), exists("line_sweep_c"), exists("pmala_move_sqrt"))
cat(sprintf("fs03 | %s | sampler md5 %s | kernel md5 %s\n", v$id, unname(tools::md5sum(sfile)), unname(tools::md5sum(file.path(sdir, "prox_admm_metric.cpp")))))
RNGkind("Mersenne-Twister", "Inversion", "Rejection"); t_start <- proc.time()[["elapsed"]]

# ---- data and constants ---------------------------------------------------------------------------------------------------------------
n <- N_TEST; m <- n - ORD - 1L; tau <- v$tau; a0 <- A0[[v$regime]]
set.seed(31001L); y <- 1.5 * sin(2 * pi * seq_len(n) / n) + rnorm(n, 0, 0.3)       # any fixed y serves an exactness test (not ALD-generated)
Ufun <- function(G) rowSums(abs(G[, 4:n] - 3 * G[, 3:(n - 1)] + 3 * G[, 2:(n - 2)] - G[, 1:(n - 3)]))   # ||D theta||_1, k = 2, rows = draws
rlik <- function(N) { E <- SIGMA0 * (rexp(N * n) / tau - rexp(N * n) / (1 - tau)); matrix(rep(y, each = N) - E, N, n) }   # theta = y - ALD eps
# lambda_bar: accept-reject acceptance E_lik[(b0 / (b0 + U))^(a0 + m)] = ACC_TARGET, b0 = a0 / lambda_bar (monotone decreasing in lambda_bar)
set.seed(31002L + 10L * idx); Up <- Ufun(rlik(200000L))
lacc <- function(le) log(max(mean(exp(-(a0 + m) * log1p(Up * exp(le) / a0))), 1e-300))
lbar <- exp(uniroot(function(le) lacc(le) - log(ACC_TARGET), c(log(1e-6), log(1e4)), tol = 1e-10)$root); b0 <- a0 / lbar; rm(Up)
cat(sprintf("fs03 | %s | n %d k %d m %d tau %.2f sigma0 %.3f | a0 %.4f b0 %.6g | prior mean lambda_bar %.6g (= 2 ell; kappa_test = ell / n^2.5 = %.4g) | prior CV %.4f\n",
            v$id, n, ORD, m, tau, SIGMA0, a0, b0, lbar, lbar / 2 / n^2.5, 1 / sqrt(a0)))

# ---- exact reference: accept-reject ---------------------------------------------------------------------------------------------------
set.seed(31100L + 10L * idx); D <- list(); nacc <- 0; nprop <- 0; batch <- 500000L
while (nacc < N_REF) {
  G <- rlik(batch); lam <- rgamma(batch, a0 + m, b0); U <- Ufun(G); keep <- log(runif(batch)) < -lam * U
  D[[length(D) + 1L]] <- cbind(G[keep, , drop = FALSE], lam[keep], U[keep]); nacc <- nacc + sum(keep); nprop <- nprop + batch
  if (nprop >= 2e8) stop(sprintf("fs03: accept-reject acceptance too low (%d of %.0f)", nacc, nprop)) }
D <- do.call(rbind, D); rm(G, lam, U); colnames(D) <- c(paste0("theta", seq_len(n)), "lambda", "U")
mu_r <- colMeans(D); C <- D - rep(mu_r, each = nrow(D)); s_r <- sqrt(colMeans(C^2))
ref <- list(N = nrow(D), acc = nacc / nprop, m = mu_r, s = s_r, se_m = s_r / sqrt(nrow(D)), se_s = sqrt(apply(C^2, 2, var) / nrow(D)) / (2 * s_r))
rb <- mean((a0 + m) / (b0 + D[, "U"]))                                              # Rao-Blackwell E lambda: an internal check of the reference
rm(C)
cat(sprintf("fs03 | %s | reference: %d iid accept-reject draws, acceptance %.4f | E lambda %.6g (se %.2g; RB %.6g) | E U %.5g (se %.2g) | sd lambda / E lambda %.4f | corr(lambda, U) %.3f\n",
            v$id, ref$N, ref$acc, mu_r[["lambda"]], ref$se_m[["lambda"]], rb, mu_r[["U"]], ref$se_m[["U"]], s_r[["lambda"]] / mu_r[["lambda"]],
            cor(D[, "lambda"], D[, "U"])))
rm(D)

# ---- the sampler in the actual configuration --------------------------------------------------------------------------------------------
cnt <- new.env(); cnt$calls <- 0L; cnt$abs_s <- 0; rs0 <- rough_step
lam_mult <- if (v$wrong == "m1_2lambda") 2 else 1
assign("rough_step", function(theta, lambda, ...) { o <- rs0(theta, lam_mult * lambda, ...); cnt$calls <- cnt$calls + 1L; cnt$abs_s <- cnt$abs_s + abs(o$s); o },
       envir = globalenv())                                                         # counts M1 calls; lam_mult = 2 only in the WRONG control
set.seed(31200L + idx)
fit <- gibbs_pmala_aug(y, tau, order = ORD, a0 = a0, b0 = b0, a_sigma = .1, b_sigma = .1, gibbs_iter = ITER, gibbs_burn = BURN,
  delta_init = delta_init, lambda_init = 5 * lbar, adapt_target = adapt_target, adapt_gain = adapt_gain, adapt_kappa = adapt_kappa,
  delta_bounds = delta_bounds, control = tf_control, metric = metric, c_fixed = c_metric, rho = admm_rho, iters = admm_iter, mh = mh_correct,
  adapt = TRUE, init = theta_init, warm = WARM, gamma_warm = gamma_warm, prior_scale = "none", cmap = FALSE, kappa = kappa_metric,
  adapt_all = FALSE, K = K_theta, asis = TRUE, tol = admm_tol, asis_q = "fixed", block = 0L, block_mode = block_mode, verbose = FALSE,
  metric_sqrt = TRUE, line_q = LINE_Q_BURN, line_c = 1.1, sigma_fixed = SIGMA0, rough = v$rough,
  hyper = "fixed", test_rough_wrong = if (v$wrong == "qjac") "qjac" else "none")
assign("rough_step", rs0, envir = globalenv())
post <- seq.int(BURN + 1L, ITER); S <- fit$theta; L <- fit$lambda[post]; Uc <- Ufun(S)
stopifnot(nrow(S) == length(post), identical(fit$hyper, "fixed"), identical(fit$rough, v$rough))
m1_expected <- if (v$rough == "m1") ITER - WARM else 0L
checks <- c(sigma_held = all(fit$sigma == SIGMA0) && sum(fit$sigma_guard) == 0L, m1_calls = cnt$calls == m1_expected,
            lambda_moves = sd(L) > 0, asis_q4 = identical(as.integer(fit$asis_q_grid), 4L))

# ---- z-scores and the gate ------------------------------------------------------------------------------------------------------------
bm_se <- function(x, nb = 50) { b <- floor(length(x) / nb); sd(colMeans(matrix(x[1:(b * nb)], b, nb))) / sqrt(nb) }
X <- cbind(S, L, Uc); colnames(X) <- names(mu_r)
m1 <- colMeans(X); se1 <- apply(X, 2, bm_se); s1 <- apply(X, 2, sd); se_s1 <- apply(X, 2, function(x) bm_se((x - mean(x))^2)) / (2 * s1)
z_mean <- abs(m1 - ref$m) / sqrt(se1^2 + ref$se_m^2); z_sd <- abs(s1[seq_len(n)] - ref$s[seq_len(n)]) / sqrt(se_s1[seq_len(n)]^2 + ref$se_s[seq_len(n)]^2)
zmax <- max(z_mean, z_sd)
correct <- v$wrong == "none"
gate <- if (correct) all(checks) && zmax < 4 else zmax > 8
secs <- proc.time()[["elapsed"]] - t_start
res <- list(variant = v, n = n, order = ORD, tau = tau, sigma0 = SIGMA0, a0 = a0, b0 = b0, lambda_bar = lbar, y = y, ref = ref, ref_rb_lambda = rb,
  chain_mean = m1, chain_sd = s1, chain_se = se1, z_mean = z_mean, z_sd = z_sd, zmax = zmax, checks = checks, gate = gate,
  acc_post = fit$acc_post, delta_final = fit$delta_final, line_q = fit$line_q, line_q_burn = fit$line_q_burn, line_lambda_tilde = fit$line_lambda_tilde,
  m1_calls = cnt$calls, m1_mean_abs_s = if (cnt$calls > 0L) cnt$abs_s / cnt$calls else NA_real_,
  ess_lambda = if (requireNamespace("coda", quietly = TRUE)) as.numeric(coda::effectiveSize(L)) else NA_real_,
  ess_U = if (requireNamespace("coda", quietly = TRUE)) as.numeric(coda::effectiveSize(Uc)) else NA_real_,
  sampler_md5 = unname(tools::md5sum(sfile)), kernel_md5 = unname(tools::md5sum(file.path(sdir, "prox_admm_metric.cpp"))), seconds = secs,
  host = Sys.info()[["nodename"]])
saveRDS(res, file.path(out, paste0("fs03_", v$id, ".rds")))
cat(sprintf("fs03 | %s | %s | acc %.2f | q %d | M1 calls %d (mean |s| %.3f) | checks %s | E lambda %.6g vs %.6g (z %.2f) | E U %.5g vs %.5g (z %.2f) | max |mean z| theta %.2f | max |sd z| %.2f | max z %.2f | ESS lambda %.0f U %.0f | %.0f s\n",
            v$id, if (correct) "correct" else paste("WRONG", v$wrong), fit$acc_post, fit$line_q, cnt$calls, res$m1_mean_abs_s,
            paste(names(checks), checks, sep = "=", collapse = ","), m1[["lambda"]], ref$m[["lambda"]], z_mean[["lambda"]], m1[["U"]], ref$m[["U"]],
            z_mean[["U"]], max(z_mean[seq_len(n)]), max(z_sd), zmax, res$ess_lambda, res$ess_U, secs))
cat(sprintf("fs03 | %s | GATE %s (%s)\n", v$id, if (gate) "PASS" else "FAIL",
            if (correct) "correct: all checks and max z < 4" else "WRONG control: max z > 8"))
quit(save = "no", status = if (gate) 0L else 1L)
