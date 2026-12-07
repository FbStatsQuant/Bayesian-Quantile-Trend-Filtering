# E33 PC probe for SPod (n = 8,640). Two modes (one R process each; PC rule: <= 30 min per process):
#   Rscript --vanilla spod_probe.R CODE OUTDIR eigen N            # H's own line_basis(N, 2, 40): time and memory of crossprod(D) + eigen,
#                                                                 #   at a smaller N (the PC's reference BLAS needs ~1 h at N = 8640)
#   Rscript --vanilla spod_probe.R CODE OUTDIR sweeps PRIOR ITER BURN
#                                                                 # s/sweep on the real SPod series at tau = 0.05, chain 0, through
#                                                                 #   air_run.R's air_fit. TIMING ONLY: H's eigen cache is pre-filled with a
#                                                                 #   SUBSTITUTE basis (orthonormal DCT-II vectors in the smoothest slots) so the
#                                                                 #   probe fits in 30 min. The per-sweep cost of the line draws depends only on
#                                                                 #   (n, n_dir), not on which fixed directions are used; the chain itself is
#                                                                 #   not H's and its draws are not used for inference.
args <- commandArgs(trailingOnly = TRUE); code <- normalizePath(args[1], mustWork = TRUE); od <- args[2]; mode <- args[3]
dir.create(od, showWarnings = FALSE, recursive = TRUE)
ar <- file.path(code, "engineering", "E33_Air_Sampler", "air_run.R"); lines <- readLines(ar)
main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L); eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
load_pct <- function() tryCatch(as.numeric(system2("powershell", c("-NoProfile", "-Command",
  "(Get-CimInstance Win32_Processor).LoadPercentage"), stdout = TRUE)[1L]), error = function(e) NA_real_)
nR <- function() tryCatch(length(system2("powershell", c("-NoProfile", "-Command",
  "Get-Process Rscript,Rterm -ErrorAction SilentlyContinue | Where-Object { $_.CPU -gt 0 } | ForEach-Object { $_.Id }"), stdout = TRUE)),
  error = function(e) NA_integer_)
if (mode == "eigen") {
  N <- as.integer(args[4]); md5 <- air_load_H(code)
  l0 <- c(load_pct(), nR()); gc(reset = TRUE)
  D <- diff(diag(N), differences = 3L); t_cp <- system.time(C <- crossprod(D))[["elapsed"]]; rm(D, C); gc()
  t_lb <- system.time(invisible(line_basis(N, 2L, 40L)))[["elapsed"]]           # H's function: D, crossprod, eigen, V, W
  res <- list(N = N, crossprod_seconds = t_cp, line_basis_seconds = t_lb, r_heap_max_mb = sum(gc()[, 6L]), peak_rss_mb = peak_rss_mb(),
              load_before = l0, load_after = c(load_pct(), nR()), blas = extSoftVersion()[["BLAS"]], la = La_version())
  saveRDS(res, file.path(od, sprintf("eigen_N%d.rds", N))); str(res)
} else if (mode == "sweeps") {
  prior <- args[4]; iter <- as.integer(args[5]); burn <- as.integer(args[6])
  md5 <- air_load_H(code); instrument_H(); E <- air_e18(code)
  d <- air_spod_data(code, E); y <- d$standardized; n <- length(y)
  cat("SPod block_mean sha256:", d$block_mean_sha, "| standardized sha256:", d$standardized_sha, "| center", sprintf("%a", d$center),
      "scale", sprintf("%a", d$scale), "\n")
  K <- 800L; i <- seq_len(n); vecs <- matrix(0, n, n)
  for (j in 0:(K - 1L)) { v <- cos(pi * j * (i - 0.5) / n); vecs[, n - j] <- v / sqrt(sum(v^2)) }   # column n = smoothest
  assign(paste("eigen", n, 2L), list(values = rep(NA_real_, n), vectors = vecs), envir = .line_basis_cache); rm(vecs); gc()
  l0 <- c(load_pct(), nR())
  run <- air_fit(y, 0.05, prior, 0L, iter, burn, air_chain_seed("spod", 0L, 0.05, 0L))
  stopifnot(!inherits(run$fit, "error")); f <- run$fit; post <- seq.int(burn + 1L, iter)
  res <- list(prior = prior, iter = iter, burn = burn, timing = run$timing, ell = run$ell, lambda_start = run$lambda_start,
    line_q = f$line_q, line_q_burn = f$line_q_burn, line_lambda_tilde = f$line_lambda_tilde, line_sigma_tilde = f$line_sigma_tilde,
    acc_post = f$acc_post, acc_burn = mean(f$acc[201:burn]), delta_final = f$delta_final, n_sigma_guard = f$n_sigma_guard,
    lambda = f$lambda, sigma = f$sigma, floor_share_post = mean(f$lambda[post] < 1.01 * run$ell),
    floor_share_burn_after_hold = mean(f$lambda[201:burn] < 1.01 * run$ell), finite = all(is.finite(c(f$theta, f$lambda, f$sigma))),
    peak_rss_mb = peak_rss_mb(), load_before = l0, load_after = c(load_pct(), nR()), block_mean_sha = d$block_mean_sha,
    substitute_basis = TRUE)
  saveRDS(res, file.path(od, sprintf("sweeps_%s_%d_%d.rds", prior, iter, burn)))
  str(res[setdiff(names(res), c("lambda", "sigma"))])
} else stop("mode must be eigen or sweeps")
