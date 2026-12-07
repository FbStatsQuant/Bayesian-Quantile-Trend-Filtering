# E33 PC test of air_run.R's SPod path end to end (data preparation, sampler call, summaries, E-18 SPod metrics, save), without the
# ~1 h reference-BLAS eigendecomposition: H's eigen cache is pre-filled with the timing-only substitute basis of spod_probe.R.
# NOT a fit: the draws are not H's. Usage: Rscript --vanilla test_air_spod_path.R CODE OUTDIR [PRIOR ITER BURN CHAIN]
a <- commandArgs(trailingOnly = TRUE); code <- normalizePath(a[1], mustWork = TRUE); od <- a[2]
prior <- if (length(a) >= 3) a[3] else "P2"; iter <- if (length(a) >= 4) a[4] else "550"; burn <- if (length(a) >= 5) a[5] else "250"
chain <- if (length(a) >= 6) a[6] else "0"
dir.create(od, showWarnings = FALSE, recursive = TRUE)
lines <- readLines(file.path(code, "engineering", "E33_Air_Sampler", "air_run.R")); main_at <- grep("^# ---- Main", lines)
eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
fill_cache <- function(n = 8640L, K = 800L) {
  i <- seq_len(n); vecs <- matrix(0, n, n)
  for (j in 0:(K - 1L)) { v <- cos(pi * j * (i - 0.5) / n); vecs[, n - j] <- v / sqrt(sum(v^2)) }
  assign(paste("eigen", n, 2L), list(values = rep(NA_real_, n), vectors = vecs), envir = .line_basis_cache)
}
instrument_H_orig <- instrument_H; instrument_H <- function() { fill_cache(); instrument_H_orig() }
man <- file.path(od, paste0("test_manifest_ch", chain, ".csv"))
tname <- sprintf("test_spod_%s_t05_ch%s", prior, chain)
write.csv(data.frame(task = tname, data = "spod", prior = prior, tau = 0.05, seed = 0L, chain = as.integer(chain), iter = as.integer(iter),
                     burn = as.integer(burn)), man, row.names = FALSE)
commandArgs <- function(trailingOnly = FALSE) c(code, man, od, "1")
eval(parse(text = lines[main_at:length(lines)]), envir = globalenv())
r <- readRDS(file.path(od, paste0(tname, ".rds")))
stopifnot(is.na(r$error), length(r$spod$median_curve$curve) == 8640L, ncol(r$theta_thin) == 8640L, length(r$ess_theta_t30) == 8640L)
cat("SPod path OK | post", round(r$post_seconds, 1), "s | frac below", r$spod$median_curve$fraction_below, "| t95",
    r$spod$median_curve$thresholds[["t95"]], "\n")
