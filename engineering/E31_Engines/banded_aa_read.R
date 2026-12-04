# A/A control reader: pinned vs pinned under the SAME layer-2 statistics as banded_validate_read.R, with a second version of statistic A.
# For NOTS or the PC (reads .rds files only). Usage:
#   Rscript --vanilla banded_aa_read.R DIR_A DIR_B SUMMARYDIR
#   DIR_A = out_banded_validate (pinned set A, chains 0-3, and the banded chains), DIR_B = out_banded_aa (pinned set B, chains 4-7;
#   may hold only the HS cells), SUMMARYDIR = created.
# The PRE-REGISTERED RULE (README.md) is NOT changed here: the verdict lines apply it unchanged (statistic A with the within-chain ESS
# z, statistics B and C as before), and report, side by side and for information only, statistic A' = Welch t over the independent chains
# of each arm on the posterior means (4 + 4 chains), which does not use the within-chain ESS. If a cell set is smaller than the
# 12-cell run, the C limit (12 of 96 tests at p < 0.05) is scaled pro rata: ceiling(12 * tests / 96).
# Comparisons (pinned first, so a positive difference means pinned > other):
#   AA          pinned A vs pinned B           (the calibration question: does the rule fail for two identical samplers?)
#   PA_vs_BAND  pinned A vs banded             (what layer 2 reported; recomputed here)
#   PB_vs_BAND  pinned B vs banded             (the same banded chains against the independent pinned set)
#   PAB_vs_BAND pinned A + B (8 chains) vs banded (4 chains)
options(warn = 1)
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 3L)
dirA <- args[1]; dirB <- args[2]; sumdir <- args[3]
dir.create(sumdir, showWarnings = FALSE, recursive = TRUE)
read_dir <- function(d) { fs <- list.files(d, pattern = "\\.rds$", full.names = TRUE); stopifnot(length(fs) > 0L); lapply(fs, readRDS) }
RA <- read_dir(dirA); RB <- read_dir(dirB)
cellkey <- function(r) paste(r$task$prior, r$task$baseline, sprintf("%.2f", r$task$tau), r$task$noise, sep = "|")
implof <- function(r) r$task$impl
pinA <- RA[vapply(RA, implof, "") == "pinned"]; bnd <- RA[vapply(RA, implof, "") == "banded"]; pinB <- RB
stopifnot(all(vapply(pinB, implof, "") == "pinned"), length(pinA) > 0L, length(bnd) > 0L)
stopifnot(all(vapply(c(pinA, pinB, bnd), function(r) startsWith(r$sha_pinned, "58e073e2") && endsWith(r$sha_pinned, "3553"), logical(1))))
chains_A <- unique(vapply(pinA, function(r) r$task$chain, 1)); chains_B <- unique(vapply(pinB, function(r) r$task$chain, 1))
stopifnot(!length(intersect(chains_A, chains_B)))          # independent seeds

welch <- function(a, b) {
  na <- length(a); nb <- length(b); va <- var(a) / na; vb <- var(b) / nb; se <- sqrt(va + vb); d <- mean(a) - mean(b)
  if (!is.finite(se) || se == 0) { t <- if (d == 0) 0 else sign(d) * Inf; df <- na + nb - 2 }
  else { t <- d / se; df <- se^4 / (va^2 / (na - 1) + vb^2 / (nb - 1)) }
  c(diff = d, t = t, df = df, p = if (is.infinite(t)) 0 else 2 * pt(-abs(t), df))
}
scalars <- c("mse", "coverage", "mciw", "ess_min", "ess_median", "sigma2_mean", "sigma2_sd", "sigma2_ess")

layer2 <- function(Pall, Qall) {
  kp <- vapply(Pall, cellkey, ""); kq <- vapply(Qall, cellkey, "")
  cells <- sort(intersect(unique(kp), unique(kq)))
  cell_rows <- list(); sc_rows <- list(); co_rows <- list(); viol <- character(0)
  note <- function(...) viol <<- c(viol, paste0(...))
  for (cell in cells) {
    P <- Pall[kp == cell]; Q <- Qall[kq == cell]
    if (length(P) < 2L || length(Q) < 2L) next
    nc <- length(P[[1]]$coords)
    for (m in scalars) {
      a <- vapply(P, function(r) r[[m]], numeric(1)); b <- vapply(Q, function(r) r[[m]], numeric(1)); w <- welch(a, b)
      sc_rows[[length(sc_rows) + 1L]] <- data.frame(cell = cell, metric = m, first = mean(a), second = mean(b), t(w), row.names = NULL)
    }
    mat <- function(arm, f) t(vapply(arm, function(r) f(r)[r$coords], numeric(nc)))                   # K x nc
    eP <- colMeans(mat(P, function(r) r$est)); eQ <- colMeans(mat(Q, function(r) r$est))
    sP <- colMeans(mat(P, function(r) r$psd)); sQ <- colMeans(mat(Q, function(r) r$psd))
    nP <- rowSums(vapply(P, function(r) r$ess41, numeric(nc))); nQ <- rowSums(vapply(Q, function(r) r$ess41, numeric(nc)))
    z_ess <- (eP - eQ) / sqrt(sP^2 / nP + sQ^2 / nQ)                                                  # statistic A (pre-registered)
    XP <- mat(P, function(r) r$est); XQ <- mat(Q, function(r) r$est)
    wb <- t(vapply(seq_len(nc), function(j) welch(XP[, j], XQ[, j]), numeric(4)))                     # statistic A' (between chains)
    co_rows[[length(co_rows) + 1L]] <- data.frame(cell = cell, stat = "mean_ess", j = seq_len(nc), diff = eP - eQ, stat_value = z_ess,
      p = 2 * pnorm(-abs(z_ess)), row.names = NULL)
    co_rows[[length(co_rows) + 1L]] <- data.frame(cell = cell, stat = "mean_between", j = seq_len(nc), diff = wb[, "diff"],
      stat_value = wb[, "t"], p = wb[, "p"], row.names = NULL)
    bp <- numeric(0)
    for (s in c("psd", "lo", "hi")) {
      XP <- mat(P, function(r) r[[s]]); XQ <- mat(Q, function(r) r[[s]])
      w <- t(vapply(seq_len(nc), function(j) welch(XP[, j], XQ[, j]), numeric(4))); bp <- c(bp, w[, "p"])
      co_rows[[length(co_rows) + 1L]] <- data.frame(cell = cell, stat = s, j = seq_len(nc), diff = w[, "diff"], stat_value = w[, "t"], p = w[, "p"], row.names = NULL)
    }
    if (max(abs(z_ess)) > 4.5) note("A: ", cell, " max|z| = ", round(max(abs(z_ess)), 2))
    if (mean(abs(z_ess) > 2) > 0.15) note("A: ", cell, " share(|z|>2) = ", round(mean(abs(z_ess) > 2), 3))
    if (any(bp < 1e-5)) note("B: ", cell, " has ", sum(bp < 1e-5), " coordinate statistic(s) with p < 1e-5")
    if (mean(bp < 0.05) > 0.15) note("B: ", cell, " share(p<0.05) = ", round(mean(bp < 0.05), 3))
    cell_rows[[length(cell_rows) + 1L]] <- data.frame(cell = cell, K_first = length(P), K_second = length(Q),
      A_ess_max_abs_z = max(abs(z_ess)), A_ess_share_gt2 = mean(abs(z_ess) > 2),
      Aprime_between_max_abs_t = max(abs(wb[, "t"])), Aprime_between_share_p05 = mean(wb[, "p"] < 0.05),
      B_share_p05 = mean(bp < 0.05), row.names = NULL)
  }
  sc <- do.call(rbind, sc_rows); co <- do.call(rbind, co_rows); ct <- do.call(rbind, cell_rows)
  zs <- co[co$stat == "mean_ess", ]; bs <- co[co$stat %in% c("psd", "lo", "hi"), ]; pb <- co[co$stat == "mean_between", ]
  if (mean(abs(zs$stat_value) > 2) > 0.10) note("A: overall share(|z|>2) = ", round(mean(abs(zs$stat_value) > 2), 3))
  if (mean(bs$p < 0.05) > 0.10) note("B: overall share(p<0.05) = ", round(mean(bs$p < 0.05), 3))
  if (any(sc$p < 1e-4)) note("C: p < 1e-4 for ", paste(sc$cell[sc$p < 1e-4], sc$metric[sc$p < 1e-4], sep = ":", collapse = "; "))
  lim <- ceiling(12 * nrow(sc) / 96)
  if (sum(sc$p < 0.05) > lim) note("C: ", sum(sc$p < 0.05), " of ", nrow(sc), " run-level tests have p < 0.05 (limit ", lim, ")")
  list(cell = ct, sc = sc, co = co, viol = viol,
       overall = c(cells = nrow(ct), A_ess_share_gt2 = mean(abs(zs$stat_value) > 2), Aprime_between_share_p05 = mean(pb$p < 0.05),
                   B_share_p05 = mean(bs$p < 0.05), C_p05 = sum(sc$p < 0.05), C_tests = nrow(sc), C_limit = lim))
}

comparisons <- list(AA = list(pinA, pinB), PA_vs_BAND = list(pinA, bnd), PB_vs_BAND = list(pinB, bnd), PAB_vs_BAND = list(c(pinA, pinB), bnd))
lines <- c("A/A control: layer-2 statistics, pre-registered rule applied unchanged (rule not modified; HQ to be told before any change)",
           "Columns: A = z with within-chain ESS (pre-registered); A' = Welch t between independent chains on the posterior means (information only)", "")
for (nm in names(comparisons)) {
  res <- layer2(comparisons[[nm]][[1]], comparisons[[nm]][[2]])
  write.csv(res$cell, file.path(sumdir, paste0("cell_table_", nm, ".csv")), row.names = FALSE)
  write.csv(res$sc, file.path(sumdir, paste0("scalar_", nm, ".csv")), row.names = FALSE)
  write.csv(res$co, file.path(sumdir, paste0("coordinate_", nm, ".csv")), row.names = FALSE)
  ov <- res$overall
  lines <- c(lines, sprintf("== %s: %s under the pre-registered rule (%d cells; C: %d of %d run-level tests at p<0.05, limit %d)", nm,
               if (length(res$viol)) "FAIL" else "PASS", ov[["cells"]], ov[["C_p05"]], ov[["C_tests"]], ov[["C_limit"]]),
    sprintf("   overall: A share(|z|>2) = %.3f | A' share(p<0.05) = %.3f | B share(p<0.05) = %.3f   (nominal 0.05)", ov[["A_ess_share_gt2"]],
            ov[["Aprime_between_share_p05"]], ov[["B_share_p05"]]),
    capture.output(print(format(res$cell[c("cell", "A_ess_max_abs_z", "A_ess_share_gt2", "Aprime_between_max_abs_t", "Aprime_between_share_p05", "B_share_p05")], digits = 3), row.names = FALSE)),
    if (length(res$viol)) c("   violations:", paste0("   - ", res$viol)), "")
}
writeLines(lines, file.path(sumdir, "aa_report.txt")); cat(lines, sep = "\n")
