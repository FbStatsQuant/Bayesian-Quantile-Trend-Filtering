# E48 T2 (agreement with an independent grouped sampler). Reference: the frozen joint growth copy applications/Growth/Growth_Joint_PMALA_k2.R
# run with J = 1 (its "free" path: grouped P-MALA on per-slot (A, R) with its own aggregation, per-child z and sigma, poly ASIS, no line
# draws, no floor; its own data prep). It is only RUN here (source()d, main skipped), never edited or copied.
# Matched target: y_i ~ ALD(theta_{g_i}, sigma, tau), exp(-lambda ||D theta||_1) lambda^m, lambda ~ Gamma(1, G^-3) UNFLOORED (kappa = 0 on
# our side: P2 with floor_kappa 0 is the plain rescaled Gamma), sigma ~ IG(0.1, 0.1); heights in cm. Both start at lambda = LAM0.
# Usage: Rscript --vanilla t2_agreement.R MODE CODE E48_DIR REPO SEX TAU ITER BURN OUT.rds      MODE = grp | joint
args <- commandArgs(trailingOnly = TRUE); mode <- args[1]; code <- normalizePath(args[2]); e48 <- normalizePath(args[3]); repo <- normalizePath(args[4])
sex <- args[5]; tau0 <- as.numeric(args[6]); iter <- as.integer(args[7]); burn <- as.integer(args[8]); out <- args[9]
LAM0 <- 50; SEED <- 4802L + 10L * round(10 * tau0) + (sex == "girl")
bm_se <- function(v, nb = 50L) { b <- floor(length(v) / nb); sd(colMeans(matrix(v[seq_len(b * nb)], b, nb))) / sqrt(nb) }
if (mode == "grp") {
  source(file.path(e48, "gibbs_grp.R")); source(file.path(e48, "e48_common.R")); md5 <- e48_load_H(code, kappa = 0)
  dat <- e48_growth_data(file.path(code, "applications", "Growth", "data", "fdgs.csv"), sex)
  run <- grp_fit(dat$y, dat$g, tau0, 0L, iter, burn, SEED, 1.1, lambda_start = LAM0); stopifnot(!inherits(run$fit, "error"), run$fit$p4_floor == 0)
  f <- run$fit; th <- f$theta; G <- dat$G; x <- dat$x; secs <- f$seconds; extra <- list(acc = f$acc_post, line_q = f$line_q, prior_rate = f$prior_rate)
} else {
  sfile <- file.path(repo, "applications", "Growth", "Growth_Joint_PMALA_k2.R")
  sex_arg <- sex; source(sfile, chdir = FALSE)                                 # defines functions and settings; main is skipped
  sex <- sex_arg                                                               # its settings block sets the global sex <- "boy"
  load_box_cpp(joint_dir, ind_dir)
  d <- load_growth(script_dir, sex); G <- length(d$x); x <- d$x; stopifnot(G == c(boy = 220L, girl = 221L)[[sex]])
  set.seed(SEED)
  f <- gibbs_joint_pmala(d$y, d$g, tau0, 2L, 1, G^-3, 0.1, 0.1, iter, burn, 0.2, LAM0, 0.5, 1.0, 0.6, c(1e-8, 100),
                         metric = "curv", c_fixed = 1e4, rho = NULL, iters = 150L, mh = TRUE, adapt = TRUE, warm = 200L, gamma_warm = 1e4,
                         kappa = 3, adapt_all = FALSE, K = 1L, asis = TRUE, tol = 0, verbose = FALSE)
  th <- f$theta[, , 1]; f$lambda <- f$lambda[, 1]; f$sigma <- f$sigma[, 1]; secs <- f$seconds; extra <- list(acc = f$acc_post[1])
}
post <- (burn + 1L):iter; lam <- f$lambda[post]; sg <- f$sigma[post]
res <- list(mode = mode, sex = sex, tau = tau0, iter = iter, burn = burn, x = x, G = G, est = colMeans(th), se = apply(th, 2L, bm_se),
  sigma_mean = mean(sg), sigma_se = bm_se(sg), loglam_mean = mean(log(lam)), loglam_se = bm_se(log(lam)), lambda_median = median(lam),
  ess_loglam = as.numeric(coda::effectiveSize(log(lam))), seconds = secs, extra = extra)
saveRDS(res, out)
cat(sprintf("T2 %s %s tau %.1f: %d/%d, %.0f s | sigma %.5f (se %.5f) | log lambda %.4f (se %.4f), lambda med %.2f | ESS loglam %.0f\n",
  mode, sex, tau0, iter, burn, secs, res$sigma_mean, res$sigma_se, res$loglam_mean, res$loglam_se, res$lambda_median, res$ess_loglam))
