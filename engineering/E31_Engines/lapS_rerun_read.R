# Reader for the Laplace S-cell targeted rerun (HQ P7b ruling ii). Reads .rds files only. Usage:
#   Rscript --vanilla lapS_rerun_read.R DIR_OLD DIR_NEW SUMMARYDIR
#   DIR_OLD = out_banded_validate (old pinned chains 0-3 and old banded chains 0-3), DIR_NEW = out_lapS_rerun (new pinned and banded chains 4-11
#   of the same cell), SUMMARYDIR = created. Cell: lap | S | tau 0.50 | Normal, n = 500, data seed 1.
# For each comparison it reports, at the left-boundary coordinate j = 1 (where the validation's max|z| = 4.9 occurred): the SIGNED difference
# (first minus second), its BETWEEN-CHAIN standard error and Welch t, next to the ORIGINAL statistic (the within-chain-ESS z used by the
# pre-registered rule); and, over the 41 coordinates, max|z_ESS|, share(|z_ESS| > 2) and the share of between-chain p < 0.05.
# No rule is applied here and the pre-registered rule is unchanged; this is the evidence HQ asked for.
options(warn = 1)
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 3L)
dold <- args[1]; dnew <- args[2]; sumdir <- args[3]; dir.create(sumdir, showWarnings = FALSE, recursive = TRUE)
read_dir <- function(d) { fs <- list.files(d, pattern = "\\.rds$", full.names = TRUE); stopifnot(length(fs) > 0L); lapply(fs, readRDS) }
in_cell <- function(r) identical(r$task$prior, "lap") && identical(r$task$baseline, "S") && isTRUE(all.equal(r$task$tau, 0.5)) &&
  identical(r$task$noise, "Normal") && r$task$n == 500 && r$task$data_seed == 1
Rold <- Filter(in_cell, read_dir(dold)); Rnew <- Filter(in_cell, read_dir(dnew))
impl <- function(L, which) Filter(function(r) identical(r$task$impl, which), L)
oldP <- impl(Rold, "pinned"); oldB <- impl(Rold, "banded"); newP <- impl(Rnew, "pinned"); newB <- impl(Rnew, "banded")
stopifnot(length(oldP) == 4L, length(oldB) == 4L, length(newP) >= 2L, length(newB) >= 2L)
ch <- function(L) vapply(L, function(r) r$task$chain, 1)
stopifnot(!length(intersect(ch(oldP), ch(newP))), !length(intersect(ch(oldB), ch(newB))))
stopifnot(all(vapply(c(oldP, oldB, newP, newB), function(r) startsWith(r$sha_pinned, "58e073e2") && endsWith(r$sha_pinned, "3553"), logical(1))))

welch <- function(a, b) {
  na <- length(a); nb <- length(b); va <- var(a) / na; vb <- var(b) / nb; se <- sqrt(va + vb); d <- mean(a) - mean(b)
  if (!is.finite(se) || se == 0) { tt <- if (d == 0) 0 else sign(d) * Inf; df <- na + nb - 2 }
  else { tt <- d / se; df <- se^4 / (va^2 / (na - 1) + vb^2 / (nb - 1)) }
  c(diff = d, se = se, t = tt, df = df, p = if (is.infinite(tt)) 0 else 2 * pt(-abs(tt), df))
}
nc <- length(oldP[[1]]$coords)
mat <- function(arm, f) t(vapply(arm, function(r) f(r)[r$coords], numeric(nc)))      # K x nc
compare <- function(label, P, Q) {
  XP <- mat(P, function(r) r$est); XQ <- mat(Q, function(r) r$est)
  sP <- colMeans(mat(P, function(r) r$psd)); sQ <- colMeans(mat(Q, function(r) r$psd))
  nP <- rowSums(vapply(P, function(r) r$ess41, numeric(nc))); nQ <- rowSums(vapply(Q, function(r) r$ess41, numeric(nc)))
  zess <- (colMeans(XP) - colMeans(XQ)) / sqrt(sP^2 / nP + sQ^2 / nQ)
  w1 <- welch(XP[, 1], XQ[, 1]); wall <- t(vapply(seq_len(nc), function(j) welch(XP[, j], XQ[, j]), numeric(5)))
  data.frame(comparison = label, K_first = length(P), K_second = length(Q),
    j1_diff = w1[["diff"]], j1_between_se = w1[["se"]], j1_between_t = w1[["t"]], j1_between_p = w1[["p"]], j1_z_ess_original = zess[1],
    max_abs_z_ess = max(abs(zess)), share_z_ess_gt2 = mean(abs(zess) > 2), share_between_p05 = mean(wall[, "p"] < 0.05), row.names = NULL)
}
tab <- rbind(
  compare("old pinned (4) - old banded (4): the original", oldP, oldB),
  compare("new pinned - old pinned (pinned A/A)", newP, oldP),
  compare("new banded - old banded (banded A/A)", newB, oldB),
  compare("new pinned - new banded (fresh)", newP, newB),
  compare("new pinned - old banded", newP, oldB),
  compare("old pinned - new banded", oldP, newB),
  compare("all pinned - all banded", c(oldP, newP), c(oldB, newB)))
write.csv(tab, file.path(sumdir, "lapS_rerun_comparisons.csv"), row.names = FALSE)
grp <- function(nm, L) data.frame(group = nm, K = length(L), chains = paste(sort(ch(L)), collapse = ","),
  mean_est_j1 = mean(vapply(L, function(r) r$est[1], 1)), sd_est_j1 = sd(vapply(L, function(r) r$est[1], 1)),
  mean_mse = mean(vapply(L, function(r) r$mse, 1)), mean_coverage = mean(vapply(L, function(r) r$coverage, 1)),
  mean_mciw = mean(vapply(L, function(r) r$mciw, 1)), mean_sigma2 = mean(vapply(L, function(r) r$sigma2_mean, 1)), row.names = NULL)
grps <- rbind(grp("old pinned", oldP), grp("new pinned", newP), grp("old banded", oldB), grp("new banded", newB))
chain_vals <- do.call(rbind, lapply(list(`old pinned` = oldP, `new pinned` = newP, `old banded` = oldB, `new banded` = newB), function(L)
  data.frame(chain = vapply(L, function(r) r$task$chain, 1), est_j1 = vapply(L, function(r) r$est[1], 1), ess_j1 = vapply(L, function(r) r$ess41[1], 1))))
chain_vals$group <- sub("\\.[0-9]+$", "", rownames(chain_vals))
write.csv(grps, file.path(sumdir, "lapS_rerun_groups.csv"), row.names = FALSE)
write.csv(chain_vals, file.path(sumdir, "lapS_rerun_chain_values_j1.csv"), row.names = FALSE)
lines <- c("Laplace S-cell rerun (lap | S | tau 0.50 | Normal, n = 500, data seed 1). Differences are first minus second, at coordinate j = 1.",
  "j1_z_ess_original = the within-chain-ESS statistic of the pre-registered rule; j1_between_* = Welch over independent chains.",
  capture.output(print(format(tab, digits = 3), row.names = FALSE)), "", "Group summaries:",
  capture.output(print(format(grps, digits = 4), row.names = FALSE)), "", "Per-chain posterior mean at j = 1 and its ESS:",
  capture.output(print(format(chain_vals[c("group", "chain", "est_j1", "ess_j1")], digits = 4), row.names = FALSE)))
writeLines(lines, file.path(sumdir, "lapS_rerun_report.txt")); cat(lines, sep = "\n")
