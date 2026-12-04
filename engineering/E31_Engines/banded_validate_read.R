# Reader for the banded-vs-pinned validation: writes the comparison tables and evaluates the PRE-REGISTERED agreement rule
# (stated in README.md before the run). For NOTS or the PC (it only reads the .rds files; no sampler is run).
# Usage:  Rscript --vanilla banded_validate_read.R OUTDIR MANIFEST SUMMARYDIR
#   OUTDIR     = directory of per-task .rds files written by banded_validate_run.R
#   MANIFEST   = banded_validate_manifest.csv (every task must be present)
#   SUMMARYDIR = created; receives scalar_comparison.csv, coordinate_comparison.csv, cell_summary.csv, verdict.txt
# Cells: (prior, baseline, tau, noise) = 12, K = 4 chains per arm. Arms: pinned (reference) and banded.
options(warn = 1)
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 3L)
out <- args[1]; man <- read.csv(args[2], stringsAsFactors = FALSE); sumdir <- args[3]
dir.create(sumdir, showWarnings = FALSE, recursive = TRUE)
files <- list.files(out, pattern = "\\.rds$", full.names = TRUE)
have <- sub("\\.rds$", "", basename(files))
if (!setequal(have, man$task)) stop("missing or extra tasks: missing ", paste(head(setdiff(man$task, have), 5), collapse = ","),
                                    "; extra ", paste(head(setdiff(have, man$task), 5), collapse = ","))
R <- lapply(files, readRDS)
meta <- do.call(rbind, lapply(R, function(r) data.frame(impl = r$task$impl, prior = r$task$prior, baseline = r$task$baseline,
  tau = r$task$tau, noise = r$task$noise, chain = r$task$chain, stringsAsFactors = FALSE)))
meta$cell <- paste(meta$prior, meta$baseline, sprintf("%.2f", meta$tau), meta$noise, sep = "|")
stopifnot(all(vapply(R, function(r) startsWith(r$sha_pinned, "58e073e2") && endsWith(r$sha_pinned, "3553"), logical(1))))
cells <- sort(unique(meta$cell))

welch <- function(a, b) {   # Welch t test of mean(a) - mean(b), chains as replicates
  na <- length(a); nb <- length(b); va <- var(a) / na; vb <- var(b) / nb; se <- sqrt(va + vb); d <- mean(a) - mean(b)
  if (!is.finite(se) || se == 0) { t <- if (d == 0) 0 else sign(d) * Inf; df <- na + nb - 2 }
  else { t <- d / se; df <- se^4 / (va^2 / (na - 1) + vb^2 / (nb - 1)) }
  c(diff = d, t = t, df = df, p = if (is.infinite(t)) 0 else 2 * pt(-abs(t), df))
}
scalars <- c("mse", "coverage", "mciw", "ess_min", "ess_median", "sigma2_mean", "sigma2_sd", "sigma2_ess")
sc_rows <- list(); co_rows <- list(); cell_rows <- list()
for (cell in cells) {
  P <- R[meta$cell == cell & meta$impl == "pinned"]; Bd <- R[meta$cell == cell & meta$impl == "banded"]
  stopifnot(length(P) >= 2L, length(Bd) >= 2L)
  for (m in scalars) {
    a <- vapply(P, function(r) r[[m]], numeric(1)); b <- vapply(Bd, function(r) r[[m]], numeric(1)); w <- welch(a, b)
    sc_rows[[length(sc_rows) + 1L]] <- data.frame(cell = cell, metric = m, pinned = mean(a), banded = mean(b), t(w), row.names = NULL)
  }
  mat <- function(arm, f) t(vapply(arm, function(r) f(r)[r$coords], numeric(length(P[[1]]$coords))))   # K x 41
  # (A) posterior means: ESS-based Monte Carlo error, pooled over the chains of each arm
  eP <- colMeans(mat(P, function(r) r$est)); eB <- colMeans(mat(Bd, function(r) r$est))
  sP <- colMeans(mat(P, function(r) r$psd)); sB <- colMeans(mat(Bd, function(r) r$psd))
  nP <- rowSums(vapply(P, function(r) r$ess41, numeric(length(P[[1]]$coords)))); nB <- rowSums(vapply(Bd, function(r) r$ess41, numeric(length(P[[1]]$coords))))
  z <- (eP - eB) / sqrt(sP^2 / nP + sB^2 / nB)
  co_rows[[length(co_rows) + 1L]] <- data.frame(cell = cell, stat = "mean", j = seq_along(z), diff = eP - eB, stat_value = z,
    p = 2 * pnorm(-abs(z)), row.names = NULL)
  # (B) posterior sd and the 2.5% / 97.5% pointwise quantiles: Welch t over chains
  for (s in c("psd", "lo", "hi")) {
    XP <- mat(P, function(r) r[[s]]); XB <- mat(Bd, function(r) r[[s]])
    w <- t(vapply(seq_len(ncol(XP)), function(j) welch(XP[, j], XB[, j]), numeric(4)))
    co_rows[[length(co_rows) + 1L]] <- data.frame(cell = cell, stat = s, j = seq_len(ncol(XP)), diff = w[, "diff"], stat_value = w[, "t"],
      p = w[, "p"], row.names = NULL)
  }
  cell_rows[[length(cell_rows) + 1L]] <- data.frame(cell = cell, K_pinned = length(P), K_banded = length(Bd),
    seconds_pinned = mean(vapply(P, function(r) r$seconds, numeric(1))), seconds_banded = mean(vapply(Bd, function(r) r$seconds, numeric(1))),
    w2_floor_mean_banded = mean(vapply(Bd, function(r) r$w_floor_mean, numeric(1))),
    w2_floor_max_banded = max(vapply(Bd, function(r) r$w_floor_max, numeric(1))), row.names = NULL)
}
sc <- do.call(rbind, sc_rows); co <- do.call(rbind, co_rows); cs <- do.call(rbind, cell_rows)
cs$speedup <- cs$seconds_pinned / cs$seconds_banded
write.csv(sc, file.path(sumdir, "scalar_comparison.csv"), row.names = FALSE)
write.csv(co, file.path(sumdir, "coordinate_comparison.csv"), row.names = FALSE)
write.csv(cs, file.path(sumdir, "cell_summary.csv"), row.names = FALSE)

# ---- Pre-registered agreement rule (README.md) ----
viol <- character(0); note <- function(...) viol <<- c(viol, paste0(...))
# A. posterior means at the 41 coordinates, ESS-based z: per cell max |z| <= 4.5 and share(|z| > 2) <= 0.15; all cells share(|z| > 2) <= 0.10
A <- co[co$stat == "mean", ]
for (cell in cells) { a <- A[A$cell == cell, ]
  if (max(abs(a$stat_value)) > 4.5) note("A: ", cell, " max|z| = ", round(max(abs(a$stat_value)), 2))
  if (mean(abs(a$stat_value) > 2) > 0.15) note("A: ", cell, " share(|z|>2) = ", round(mean(abs(a$stat_value) > 2), 3)) }
if (mean(abs(A$stat_value) > 2) > 0.10) note("A: overall share(|z|>2) = ", round(mean(abs(A$stat_value) > 2), 3))
# B. posterior sd, 2.5% and 97.5% quantiles, Welch t over the 4 chains: per cell no p < 1e-5 and share(p < 0.05) <= 0.15; all cells share <= 0.10
Bq <- co[co$stat != "mean", ]
for (cell in cells) { b <- Bq[Bq$cell == cell, ]
  if (any(b$p < 1e-5)) note("B: ", cell, " has ", sum(b$p < 1e-5), " coordinate statistic(s) with p < 1e-5")
  if (mean(b$p < 0.05) > 0.15) note("B: ", cell, " share(p<0.05) = ", round(mean(b$p < 0.05), 3)) }
if (mean(Bq$p < 0.05) > 0.10) note("B: overall share(p<0.05) = ", round(mean(Bq$p < 0.05), 3))
# C. the 8 run-level metrics in the 12 cells (96 tests): none with p < 1e-4 and at most 12 with p < 0.05
if (any(sc$p < 1e-4)) note("C: p < 1e-4 for ", paste(sc$cell[sc$p < 1e-4], sc$metric[sc$p < 1e-4], sep = ":", collapse = "; "))
if (sum(sc$p < 0.05) > 12) note("C: ", sum(sc$p < 0.05), " of ", nrow(sc), " run-level tests have p < 0.05 (limit 12)")
verdict <- if (length(viol)) c("AGREEMENT_RULE_FAIL", viol) else "AGREEMENT_RULE_PASS"
summ <- c(verdict,
  sprintf("cells %d, run-level tests %d (p<0.05: %d), coordinate tests %d (means share |z|>2: %.3f; sd/q share p<0.05: %.3f)", length(cells), nrow(sc),
          sum(sc$p < 0.05), nrow(co), mean(abs(A$stat_value) > 2), mean(Bq$p < 0.05)),
  sprintf("median speedup (pinned seconds / banded seconds) over cells: %.2f (range %.2f to %.2f)", median(cs$speedup), min(cs$speedup), max(cs$speedup)),
  sprintf("banded: share of w^2 draws at the 1e-6 floor (retained sweeps), mean over cells %.4f, max sweep %.4f", mean(cs$w2_floor_mean_banded), max(cs$w2_floor_max_banded)))
writeLines(summ, file.path(sumdir, "verdict.txt")); cat(summ, sep = "\n")
print(sc[sc$p < 0.05, ], row.names = FALSE)
print(cs, row.names = FALSE)
