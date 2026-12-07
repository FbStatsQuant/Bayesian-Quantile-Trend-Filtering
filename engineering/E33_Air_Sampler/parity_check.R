# E33 parity check: air_run.R's sampler call (air_fit) must reproduce harness_run.R's fit identically on a harness task, given the same y
# and chain seed. Each side runs in its own R process:
#   Rscript --vanilla parity_check.R CODE OUTDIR harness   # harness_run.R itself, evaluated up to its `fit <-` line (commandArgs mocked)
#   Rscript --vanilla parity_check.R CODE OUTDIR air       # air_run.R's library (timers installed), fed the harness task's y and seed
#   Rscript --vanilla parity_check.R CODE OUTDIR compare   # PASS = identical() theta, lambda and sigma draws (all sweeps) and line_q
# Task: VS, n = 500, tau = 0.5, Normal, data seed 1, chain 0, P2, 600 sweeps with burn-in 300 (sigma learned, rough "none").
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 3L)
code <- normalizePath(args[1], mustWork = TRUE); od <- args[2]; side <- args[3]; dir.create(od, showWarnings = FALSE, recursive = TRUE)
TASK <- data.frame(task = "parity_P2_VS_n500_t0.5_s1_ch0", prior = "P2", baseline = "VS", n = 500L, tau = 0.5, noise = "Normal",
                   data_seed = 1L, chain = 0L, sigma_mode = "default", rough = "default", iter = 600L, burn = 300L)
keep_fit <- function(fit, y, seed) list(theta = fit$theta, lambda = fit$lambda, sigma = fit$sigma, line_q = fit$line_q,
  line_lambda_tilde = fit$line_lambda_tilde, acc_post = fit$acc_post, y = y, chain_seed = seed)
if (side == "harness") {
  hr <- file.path(code, "engineering", "E_T21_Harness", "harness_run.R"); man <- file.path(od, "parity_manifest.csv")
  write.csv(TASK, man, row.names = FALSE); hout <- file.path(od, "harness_out")
  assign("commandArgs", function(trailingOnly = FALSE) if (trailingOnly) c(code, man, hout, "1") else c("R", paste0("--file=", hr)),
         envir = globalenv())
  ex <- as.list(parse(hr, keep.source = FALSE))
  k <- which(vapply(ex, function(e) is.call(e) && identical(e[[1L]], quote(`<-`)) && identical(e[[2L]], quote(fit)), NA)); stopifnot(length(k) == 1L)
  for (e in ex[seq_len(k)]) eval(e, envir = globalenv())
  stopifnot(!inherits(fit, "error")); saveRDS(keep_fit(fit, y, chain_seed), file.path(od, "harness.rds"))
  cat("harness side done:", secs <- NA, "\n")
} else if (side == "air") {
  ar <- file.path(code, "engineering", "E33_Air_Sampler", "air_run.R"); lines <- readLines(ar)
  main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L); eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
  air_load_H(code); instrument_H()
  defs <- parse(file.path(code, "experiments", "interior_quantiles", "individual_nots_20261003", "source", "Individual_Sampler_PMALA_Augmented.R"),
                keep.source = FALSE)
  gen <- Filter(function(e) is.call(e) && identical(e[[1L]], quote(`<-`)) && identical(e[[2L]], quote(simulate_data)), as.list(defs))
  genv <- new.env(parent = globalenv()); eval(gen[[1L]], genv)
  t <- as.list(TASK); y <- genv$simulate_data(seed = t$data_seed, n = t$n, tau = t$tau, baseline_id = t$baseline, noise_id = t$noise)$y
  cellcode <- match(t$baseline, c("VS", "S")) * 100L + match(t$n, c(500L, 1000L, 2000L, 4000L)) * 10L +   # harness_run.R's formula
    match(round(t$tau, 2), c(.05, .25, .5, .75, .95, .1, .9))
  seed <- 40001L + 1000L * t$data_seed + 7L * cellcode + 100000L * t$chain       # harness_run.R's chain seed
  run <- air_fit(y, t$tau, t$prior, t$chain, t$iter, t$burn, seed); stopifnot(!inherits(run$fit, "error"))
  saveRDS(c(keep_fit(run$fit, y, seed), list(timing = run$timing)), file.path(od, "air.rds"))
  cat("air side done\n"); str(run$timing)
} else if (side == "compare") {
  h <- readRDS(file.path(od, "harness.rds")); a <- readRDS(file.path(od, "air.rds"))
  chk <- c(y = identical(h$y, a$y), chain_seed = identical(h$chain_seed, a$chain_seed), theta = identical(h$theta, a$theta),
           lambda = identical(h$lambda, a$lambda), sigma = identical(h$sigma, a$sigma), line_q = identical(h$line_q, a$line_q))
  verdict <- if (all(chk)) "PASS" else "FAIL"
  txt <- c(sprintf("E33 parity (%s): %s", TASK$task, verdict), paste(names(chk), chk, sep = " = ", collapse = "; "),
           sprintf("theta %d x %d; line_q %d; lambda~ %.6g; acc %.4f; max|dtheta| %.3g", nrow(a$theta), ncol(a$theta), a$line_q,
                   a$line_lambda_tilde, a$acc_post, max(abs(h$theta - a$theta))))
  writeLines(txt, file.path(od, "parity_result.txt")); cat(txt, sep = "\n"); quit(status = if (all(chk)) 0L else 1L)
} else stop("side must be harness, air or compare")
