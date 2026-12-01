args <- commandArgs(TRUE); sampler <- args[1]; out <- args[2]; hyper <- args[3]; hb <- as.numeric(args[4])
lines <- readLines(sampler); main_at <- grep("^# ---- Main", lines)
eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
load_prox_cpp(file.path(dirname(normalizePath(sampler)), "prox_admm_metric.cpp"))
dat <- simulate_data(3, 300L, 0.5, "VS", "Normal"); set.seed(1003)
ex <- if (hyper == "none") list() else list(hyper = hyper, h_alpha = 1, h_beta = hb)
fit <- do.call(gibbs_pmala_aug, c(list(dat$y, 0.5, 2L, 1, 1e-3, 0.1, 0.1, 1500L, 500L, 0.2, NULL, 0.5, 1.0, 0.6, c(1e-8, 100), tf_control,
  metric = "curv", c_fixed = 1e4, rho = NULL, iters = 150L, mh = TRUE, adapt = TRUE, init = "data", warm = 200L, gamma_warm = 1e4,
  K = 1L, asis = TRUE, tol = 0, prior_scale = "none", cmap = FALSE, kappa = 3, adapt_all = TRUE, asis_q = "auto", block = 0L, verbose = FALSE), ex))
saveRDS(list(theta = fit$theta, lambda = fit$lambda, sigma = fit$sigma, b = fit$b), out)
cat(sprintf("%s hyper=%s beta=%g sec=%.1f acc=%.3f lam_med=%.1f b_med=%s mse=%.5f\n", basename(dirname(dirname(dirname(sampler)))), hyper, hb,
  fit$seconds, fit$acc_post, median(fit$lambda[501:1500]), if (is.null(fit$b)) "NA" else format(median(fit$b[501:1500]), digits = 3),
  mean((colMeans(fit$theta) - dat$truth)^2)))
