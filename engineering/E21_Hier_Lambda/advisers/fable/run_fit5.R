# E-21 adviser "fable": one or two diagnostic fits (run through owls_run -j 2; two configs run in parallel, one core each).
# Usage: Rscript run_fit5.R CONFIG [CONFIG]      CONFIG = tag:arm:cap:block:q:sweeps:burn[:n[:truth[:chain]]]
#   arm    fixed | hier_def | hier_alt | e10 (VS, Normal noise, tau 0.5, Gamma(1, 1e-5): the E-10 case; give n = 2000)
#   cap    cap on c = kappa lambda^2/2 in the curvature metric (1e8 = branch; Inf = no cap)
#   block  none | null_z (Candidate 1, branch code) | line (collapsed exact line draws along the q smoothest modes)
# run_fit5.R = run_fit4.R + block 'linecos' (line draws along quadratics + cosines, an O(n q) basis).
# run_fit4.R = run_fit3.R + per-half means/variances of every theta coordinate and a few traces (for split R-hat across chains).
# Same data seed and chain seed as e21_run.R, so "base:<arm>:1e8:none" reproduces the README rows.
source("/home/fb31/bqtf-wt-e21/engineering/E21_Hier_Lambda/advisers/fable/fable_lib.R")
one_fit <- function(cfg) {
  p <- strsplit(cfg, ":")[[1]]; tag <- p[1]; armn <- p[2]; FB_CAP <<- as.numeric(p[3]); blk <- p[4]; q <- as.integer(p[5])
  sweeps <- as.integer(p[6]); burn <- as.integer(p[7]); n <- if (length(p) >= 8) as.integer(p[8]) else 1000L
  truth <- if (length(p) >= 9) p[9] else "zero"; chain <- if (length(p) >= 10) as.integer(p[10]) else 1L
  FB_BLOCK <<- blk
  if (grepl('^st', tag)) assign('pmala_move', pmala_move_qr, envir = globalenv())   # tag st*: square-root-factor kernel (prox_fable_qr.cpp)
  if (armn == "e10") { dat <- simulate_data(1, n, 0.5, "VS", "Normal"); dat$x <- dat$x / n
    arm <- list(hyper = "fixed", a0 = 1, b0 = 1e-5, h_alpha = 1, h_beta = 1000)
  } else { dat <- e21_make_data(truth, n, 1L, 0.5); arm <- e21_arms[[armn]] }
  md <- fb_modes(n, 2L, n); Uall <- md$U
  if (blk == "line") { FB_U <<- md$U[, seq_len(q), drop = FALSE]; FB_W <<- md$W[, seq_len(q), drop = FALSE] }
  if (blk == "linecos") {                                           # O(n q) basis: quadratics + cosines, Gram-Schmidt in that order (no eigen-decomposition)
    xx <- (seq_len(n) - 0.5) / n; Bc <- qr.Q(qr(cbind(outer(xx - 0.5, 0:2, "^"), cos(pi * outer(xx, seq_len(q - 3L))))))
    Wc <- apply(Bc, 2, diff, differences = 3L); Wc[, 1:3] <- 0; FB_U <<- Bc; FB_W <<- Wc; FB_BLOCK <<- "line" }
  RNGkind("Mersenne-Twister", "Inversion", "Rejection"); set.seed(20001L + 1L + 13L * n + 7919L * (chain - 1L))
  fit <- gibbs_pmala_aug(
    dat$y, 0.5, order = 2L, a0 = arm$a0, b0 = arm$b0, a_sigma = 0.1, b_sigma = 0.1,
    gibbs_iter = sweeps, gibbs_burn = burn, delta_init = delta_init, lambda_init = lambda_init,
    adapt_target = adapt_target, adapt_gain = adapt_gain, adapt_kappa = adapt_kappa, delta_bounds = delta_bounds,
    control = tf_control, metric = metric, c_fixed = c_metric, rho = admm_rho, iters = admm_iter,
    mh = mh_correct, adapt = adapt_delta, init = theta_init, warm = 200L, gamma_warm = gamma_warm,
    prior_scale = prior_scale, cmap = FALSE, kappa = kappa_metric, adapt_all = TRUE, K = K_theta, asis = TRUE,
    tol = admm_tol, asis_q = "fixed", block = 0L, block_mode = block_mode, verbose = FALSE,
    hyper = arm$hyper, h_alpha = if (is.na(arm$h_alpha)) 1 else arm$h_alpha, h_beta = if (is.na(arm$h_beta)) 1000 else arm$h_beta,
    null_gibbs = blk != "none")
  post <- seq.int(burn + 1L, sweeps); th <- fit$theta; keep <- nrow(th)
  jm <- unique(c(1:80, 100, 150, 200, 300, 400, 600, 800, n)); jm <- jm[jm <= n]
  C <- th %*% Uall[, jm]                                            # mode coordinates of every kept draw
  move <- function(v) mean(abs(diff(v))) / sd(v)
  modes <- data.frame(j = jm, mu = md$mu[jm], ess = apply(C, 2, ess), sd = apply(C, 2, sd), move = apply(C, 2, move),
                      h1 = colMeans(C[seq_len(keep %/% 2), , drop = FALSE]), h2 = colMeans(C[-seq_len(keep %/% 2), , drop = FALSE]))
  cols <- unique(round(seq(1, n, length.out = 50))); th_ess <- vapply(cols, function(j) ess(th[, j]), 0)
  Q <- Uall[, 1:3]; cn <- th %*% Q; res_c <- th[, cols, drop = FALSE] - cn %*% t(Q[cols, , drop = FALSE]); comp_ess <- apply(res_c, 2, ess)
  d2 <- rowMeans((th - rep(dat$truth, each = keep))^2)
  lam <- fit$lambda[post]; acc <- fit$acc[post]; lq <- cut(lam, quantile(lam, 0:10 / 10), include.lowest = TRUE, labels = FALSE)
  # the acceptance of sweep it was computed at the lambda of sweep it - 1
  lam_prev <- fit$lambda[post - 1L]; lq2 <- cut(lam_prev, quantile(lam_prev, 0:10 / 10), include.lowest = TRUE, labels = FALSE)
  r <- list(cfg = cfg, tag = tag, arm = armn, cap = FB_CAP, block = blk, q = q, n = n, sweeps = sweeps, burn = burn, seconds = fit$seconds,
            acc_post = fit$acc_post, delta_final = fit$delta_final, delta_q = quantile(fit$delta[post], c(0, .5, 1)),
            lambda_q = quantile(lam, c(.025, .25, .5, .75, .975)), lambda_ess = ess(log(lam)), sigma_ess = ess(fit$sigma[post]),
            sigma_med = median(fit$sigma[post]), b_med = median(fit$b[post]),
            acc_by_lam = tapply(acc, lq2, mean), lam_dec = tapply(lam_prev, lq2, median),
            modes = modes, theta_ess_med = median(th_ess), theta_ess_min = min(th_ess), comp_ess_med = median(comp_ess), comp_ess_min = min(comp_ess),
            null_ess = modes$ess[1:3], null_sd = modes$sd[1:3], SD_ess = ess(fit$SD[post]), d2_ess = ess(d2), d2_mean = mean(d2),
            d2_postmean = mean((colMeans(th) - dat$truth)^2), est = colMeans(th), band = apply(th, 2, quantile, c(.025, .975)),
            truth = dat$truth, y = dat$y, final = fit$final, Ctrace = C[, 1:min(40, ncol(C))], lam_trace = fit$lambda, delta_trace = fit$delta[seq(1, sweeps, 10)],
            n_guard = fit$n_sigma_guard,
            half_mean = rbind(colMeans(th[seq_len(keep %/% 2), , drop = FALSE]), colMeans(th[-seq_len(keep %/% 2), , drop = FALSE])),   # for split R-hat over all coordinates
            half_var = rbind(apply(th[seq_len(keep %/% 2), , drop = FALSE], 2, var), apply(th[-seq_len(keep %/% 2), , drop = FALSE], 2, var)),
            half_n = c(keep %/% 2, keep - keep %/% 2), d2_trace = d2, SD_trace = fit$SD[post], sigma_trace = fit$sigma[post], th_trace = th[, cols, drop = FALSE], cols = cols)
  saveRDS(r, file.path(WT, "engineering/E21_Hier_Lambda/advisers/fable/out", paste0(tag, ".rds")))
  cat(sprintf("%s | %.0f s | acc %.3f | delta %.2e | lam med %.3g [%.3g, %.3g] | ESS: null %s | modes 4-10 %s | comp med %.0f min %.0f | theta med %.0f min %.0f | SD %.0f | d2 %.0f | loglam %.0f\n",
              cfg, fit$seconds, fit$acc_post, fit$delta_final, r$lambda_q[3], r$lambda_q[1], r$lambda_q[5],
              paste(sprintf("%.0f", r$null_ess), collapse = "/"), paste(sprintf("%.0f", modes$ess[4:10]), collapse = "/"),
              r$comp_ess_med, r$comp_ess_min, r$theta_ess_med, r$theta_ess_min, r$SD_ess, r$d2_ess, r$lambda_ess))
  invisible(NULL)
}
cfgs <- commandArgs(TRUE)
fb_load_line()                                                     # C++ collapsed line draw; Block 1c 'line' uses line_sweep_c
line_sweep <- function(theta, y, tau, sigma, lambda, order, U, W, wrong = '') line_sweep_c(theta, y, tau, sigma, lambda, order, U, W)
fb_load()                                                          # compile once, before forking
Rcpp::sourceCpp(file.path(WT, "engineering/E21_Hier_Lambda/advisers/fable/prox_fable_qr.cpp"), env = globalenv(), cacheDir = file.path(tempdir(), "fable_cpp"))
job <- function(cfg) tryCatch({
  if (grepl("^script=", cfg)) { f <- sub("^script=", "", cfg); system2("Rscript", f, stdout = sub("\\.R$", ".log", file.path("out", basename(f))), stderr = "2>&1"); cat("script done:", f, "\n") }
  else one_fit(cfg) }, error = function(e) cat(sprintf("%s | ERROR: %s\n", cfg, conditionMessage(e))))
if (length(cfgs) == 1L) job(cfgs) else invisible(parallel::mclapply(cfgs, job, mc.cores = 2L, mc.preschedule = FALSE))
