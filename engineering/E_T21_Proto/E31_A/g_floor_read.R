# E31 Lead A, task 4 (free read, no fits): in the existing outputs of the comparator G = Gamma(1, 1e-3) on raw lambda, no floor, sigma learned
# (E-T21 v1 pilot, run folder E-T21-P2-20261203, runner engineering/E_T21_Audit/proto1/proto1_run.R; order k = 2), does lambda ever fall below
# the P1 floor ell_n = 1e-4 n^2.5? P1 = G truncated to [ell_n, Inf), so P1's posterior is G's posterior CONDITIONED on {lambda >= ell_n}: if
# G's retained draws never go below ell_n, then P1 and G agree numerically (up to that posterior mass). The secondary comparator G5 =
# Gamma(1, 5e-4) (out_g5/) is read the same way, labelled separately.
# EVIDENCE LABEL: v1 pilot, PRE-H01 kernel (PLAN_FINAL §4c: v1 stays as run, reported with that caveat). Retained draws only (that runner does
# not store burn-in lambda).
# v2 (12-04, after the Sol readiness review): every directory must exist; the expected roster (24 G files in out/, 12 G5 files in out_g5/) is
# checked; duplicate (arm, case, chain) records, a missing case or chain, or non-finite / non-positive draws stop the read; quantiles are
# POOLED over the retained draws of a cell; the number of chains with a sigma trace is reported.
# Per cell (arm x case = signal, n, data seed; chains pooled): chains, draws, min lambda / ell_n, P(lambda < ell_n), P(lambda < 1.01 ell_n),
# pooled 0.1% quantile and median of lambda / ell_n, and (information only; the D4 learned-sigma clause puts the floor on raw lambda) the
# minimum of sigma lambda / ell_n over the chains that store sigma.
# Usage (compute node; base R only):  Rscript --vanilla g_floor_read.R OUT_CSV DIR_G DIR_G5
`%||%` <- function(a, b) if (is.null(a)) b else a
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 3L)
out_csv <- args[1]; dirs <- c(G = args[2], G5 = args[3]); EXPECT <- c(G = 24L, G5 = 12L)
KAPPA <- 1e-4; ORDER <- 2L; ell_n <- function(n) KAPPA * n^(ORDER + 1 - 0.5)
for (a in names(dirs)) if (!dir.exists(dirs[[a]])) stop("missing directory: ", dirs[[a]])
files <- unlist(lapply(names(dirs), function(a) list.files(dirs[[a]], pattern = sprintf("^%s_.*\\.rds$", a), full.names = TRUE)))
nfound <- vapply(names(dirs), function(a) sum(startsWith(basename(files), paste0(a, "_"))), 0L)
cat(sprintf("g_floor_read: files found G %d (expected %d), G5 %d (expected %d)\n", nfound[["G"]], EXPECT[["G"]], nfound[["G5"]], EXPECT[["G5"]]))
if (any(nfound != EXPECT)) stop("roster mismatch: the read would cover a partial set")
R <- lapply(files, function(f) {
  r <- readRDS(f); arm <- r$arm %||% NA_character_
  if (is.na(arm) || !(arm %in% c("G", "G5")) || !startsWith(basename(f), paste0(arm, "_"))) stop("arm missing or inconsistent with the file name: ", f)
  if (is.null(r$case) || is.null(r$chain) || is.null(r$n) || is.null(r$lambda_post)) stop("case, chain, n or lambda_post missing: ", f)
  if (!identical(r$hyper %||% NA_character_, "fixed")) stop("not a hyper = 'fixed' arm: ", f)
  if (!all(is.finite(r$lambda_post)) || any(r$lambda_post <= 0) || length(r$lambda_post) < 100L) stop("bad lambda draws: ", f)
  list(file = basename(f), arm = arm, case = r$case, chain = r$chain, n = r$n, b0 = r$b0 %||% NA_real_, lam = r$lambda_post,
       sig = if (length(r$sigma_post) == length(r$lambda_post)) r$sigma_post else NULL) })
id <- vapply(R, function(r) paste(r$arm, r$case, r$chain, sep = "|"), "")
if (anyDuplicated(id)) stop("duplicate (arm, case, chain) records: ", paste(id[duplicated(id)], collapse = ", "))
# The producer's exact roster (proto1_tasks() in engineering/E_T21_Audit/proto1/proto1_run.R; G5 = its G rows with signal S, proto1g5_tasks()):
# Block A seed 1, n 1000 / 4000, chains 0-3; Block B seeds 2, 3, n 1000, chains 0-1; signals VS and S (G5: S only). Rates G 1e-3, G5 5e-4.
ex <- rbind(expand.grid(chain = 0:3, n = c(1000L, 4000L), seed = 1L, signal = c("VS", "S"), stringsAsFactors = FALSE),
            expand.grid(chain = 0:1, n = 1000L, seed = 2:3, signal = c("VS", "S"), stringsAsFactors = FALSE))
ex <- rbind(cbind(arm = "G", ex, stringsAsFactors = FALSE), cbind(arm = "G5", ex[ex$signal == "S", ], stringsAsFactors = FALSE))
ex$case <- sprintf("%s_n%04d_s%d", ex$signal, ex$n, ex$seed); ex$key <- paste(ex$arm, ex$case, ex$chain, sep = "|")
stopifnot(nrow(ex) == sum(EXPECT))
if (!setequal(id, ex$key)) stop("roster differs from the producer's: missing ", paste(setdiff(ex$key, id), collapse = ", "),
                                "; unexpected ", paste(setdiff(id, ex$key), collapse = ", "))
B0X <- c(G = 1e-3, G5 = 5e-4)
for (j in seq_along(R)) { e <- ex[match(id[j], ex$key), ]
  if (R[[j]]$n != e$n) stop("n mismatch in ", R[[j]]$file)
  if (!isTRUE(all.equal(R[[j]]$b0, B0X[[R[[j]]$arm]]))) stop("b0 mismatch in ", R[[j]]$file, " (", R[[j]]$b0, ")") }
F <- do.call(rbind, lapply(R, function(r) { ell <- ell_n(r$n); lr <- r$lam / ell
  data.frame(file = r$file, arm = r$arm, case = r$case, n = r$n, chain = r$chain, b0 = r$b0, draws = length(lr), ell = ell, min_ratio = min(lr),
             share_below = mean(lr < 1), share_below_1.01 = mean(lr < 1.01), median_ratio = median(lr),
             min_sigmalam_ratio = if (is.null(r$sig)) NA_real_ else min(r$sig * lr), stringsAsFactors = FALSE) }))
key <- paste(F$arm, F$case, sep = "|")
C <- do.call(rbind, lapply(unique(key), function(k) { ix <- which(key == k); lr <- unlist(lapply(R[ix], function(r) r$lam / ell_n(r$n)))
  if (length(unique(F$n[ix])) != 1L) stop("cell ", k, " mixes n")
  sl <- F$min_sigmalam_ratio[ix]
  data.frame(arm = F$arm[ix[1]], case = F$case[ix[1]], n = F$n[ix[1]], ell = F$ell[ix[1]], chains = length(ix), draws = length(lr),
             min_ratio = min(lr), share_below = mean(lr < 1), share_below_1.01 = mean(lr < 1.01), q001_ratio = unname(quantile(lr, .001)),
             median_ratio = median(lr), chains_with_sigma = sum(is.finite(sl)), min_sigmalam_ratio = if (any(is.finite(sl))) min(sl, na.rm = TRUE) else NA_real_,
             stringsAsFactors = FALSE) }))
C <- C[order(C$arm, C$case), ]
write.csv(F, sub("\\.csv$", "_files.csv", out_csv), row.names = FALSE); write.csv(C, out_csv, row.names = FALSE)
cat(sprintf("g_floor_read: %d files, %d cells (v1 pilot, pre-H01 kernel; retained draws only)\n", nrow(F), nrow(C)))
for (i in seq_len(nrow(C))) with(C[i, ], cat(sprintf("%-3s %-14s n %5d ell %9.4g | chains %d draws %6d | min lambda/ell %8.4g | share < ell %.4g | share < 1.01 ell %.4g | pooled q0.001 %8.4g | pooled median %8.4g | min sigma*lambda/ell %.4g (%d chains)\n",
  arm, case, n, ell, chains, draws, min_ratio, share_below, share_below_1.01, q001_ratio, median_ratio, min_sigmalam_ratio, chains_with_sigma)))
g <- F$arm == "G"
cat(sprintf("OVERALL G: min lambda / ell %.4g; draws below ell %d of %d\n", min(F$min_ratio[g]), sum(round(F$share_below[g] * F$draws[g])), sum(F$draws[g])))
