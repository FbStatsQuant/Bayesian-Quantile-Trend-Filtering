# E31 Lead A, task 4 (free read, no fits): in the existing outputs of the comparator G = Gamma(1, 1e-3) on raw lambda, no floor, sigma learned
# (E-T21 v1 pilot, run folder E-T21-P2-20261203, runner engineering/E_T21_Audit/proto1/proto1_run.R; order k = 2), does lambda ever fall below
# the P1 floor ell_n = 1e-4 n^2.5? P1 = G truncated to [ell_n, Inf), so P1's posterior is G's posterior CONDITIONED on {lambda >= ell_n}: if
# G's retained draws never go below ell_n, then P1 and G agree numerically (up to that posterior mass). The secondary comparator G5 =
# Gamma(1, 5e-4) (out_g5/) is read the same way, labelled separately.
# Reads lambda_post (the retained draws; burn-in is not stored by that runner), n, arm, case and sigma_post from every G_*.rds / G5_*.rds.
# Per cell (arm x case = signal, n, data seed; chains pooled) it reports: chains, draws, min lambda / ell_n, P(lambda < ell_n), P(lambda <
# 1.01 ell_n), the 0.1% quantile and the median of lambda / ell_n, and (information only; the D4 learned-sigma clause puts the floor on raw
# lambda) the minimum of sigma lambda / ell_n.
# Usage (compute node; base R only):  Rscript --vanilla g_floor_read.R OUT_CSV DIR1 [DIR2 ...]
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) >= 2L)
out_csv <- args[1]; dirs <- args[-1]
`%||%` <- function(a, b) if (is.null(a)) b else a
KAPPA <- 1e-4; ORDER <- 2L; ell_n <- function(n) KAPPA * n^(ORDER + 1 - 0.5)
files <- unlist(lapply(dirs, function(d) list.files(d, pattern = "^(G|G5)_.*\\.rds$", full.names = TRUE)))
stopifnot(length(files) > 0L)
rows <- lapply(files, function(f) {
  r <- readRDS(f); stopifnot(!is.null(r$lambda_post), !is.null(r$n))
  arm <- if (!is.null(r$arm)) r$arm else sub("_.*$", "", basename(f))
  stopifnot(arm %in% c("G", "G5"), identical(r$hyper %||% "fixed", "fixed"))
  ell <- ell_n(r$n); lr <- r$lambda_post / ell; sg <- r$sigma_post
  data.frame(file = basename(f), arm = arm, case = r$case %||% NA_character_, n = r$n, chain = r$chain %||% NA_integer_, draws = length(lr),
             ell = ell, min_ratio = min(lr), share_below = mean(lr < 1), share_below_1.01 = mean(lr < 1.01), q001_ratio = unname(quantile(lr, .001)),
             median_ratio = median(lr), min_sigmalam_ratio = if (length(sg) == length(lr)) min(sg * lr) else NA_real_, stringsAsFactors = FALSE)
})
F <-do.call(rbind, rows)
key <- paste(F$arm, F$case, sep = "|")
C <- do.call(rbind, lapply(unique(key), function(k) { x <- F[key == k, ]; w <- x$draws
  data.frame(arm = x$arm[1], case = x$case[1], n = x$n[1], ell = x$ell[1], chains = nrow(x), draws = sum(w), min_ratio = min(x$min_ratio),
             share_below = sum(w * x$share_below) / sum(w), share_below_1.01 = sum(w * x$share_below_1.01) / sum(w),
             q001_ratio_min_chain = min(x$q001_ratio), median_ratio = median(x$median_ratio), min_sigmalam_ratio = min(x$min_sigmalam_ratio),
             stringsAsFactors = FALSE) }))
C <- C[order(C$arm, C$case), ]
write.csv(F, sub("\\.csv$", "_files.csv", out_csv), row.names = FALSE); write.csv(C, out_csv, row.names = FALSE)
cat(sprintf("g_floor_read: %d files (%d G, %d G5), %d cells\n", nrow(F), sum(F$arm == "G"), sum(F$arm == "G5"), nrow(C)))
for (i in seq_len(nrow(C))) with(C[i, ], cat(sprintf("%-3s %-14s n %5d ell %9.4g | chains %d draws %6d | min lambda/ell %8.4g | share < ell %.4g | share < 1.01 ell %.4g | q0.001 %8.4g | median %8.4g | min sigma*lambda/ell %.4g\n",
  arm, case, n, ell, chains, draws, min_ratio, share_below, share_below_1.01, q001_ratio_min_chain, median_ratio, min_sigmalam_ratio)))
cat(sprintf("OVERALL G: min lambda / ell %.4g, total draws below ell %d of %d\n", min(F$min_ratio[F$arm == "G"]),
            sum(round(F$share_below[F$arm == "G"] * F$draws[F$arm == "G"])), sum(F$draws[F$arm == "G"])))
