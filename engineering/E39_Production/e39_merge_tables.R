# E39 interim/final comparison tables (HQ 12-11, Felipe's order: report results as they come). Clerical CSV merge only (no fits, no rds):
# runs on Owls (or anywhere), never needs NOTS compute.
# Usage: Rscript --vanilla e39_merge_tables.R OUTDIR CYCLE_CELL_SUMMARY [OURS_CELL_SUMMARY]
#   CYCLE_CELL_SUMMARY = cell_summary.csv of E31 cycle_tables_read.R (methods onizuka_lap, onizuka_hs, admm; VS/S interior)
#   OURS_CELL_SUMMARY  = cell_summary.csv of e39_read.R (method H; VS/S rows used here; AIR rows are reported by e39_read.R itself)
# Writes OUTDIR/compare_vs_s.csv: one row per baseline x noise x n x tau with, per method, n_success/n_planned, MSE (+ SE), coverage and MCIW
#   (Bayesian methods), ADMM residual-failure share and paper-rule discard count; with ours: the MSE ratios ours/ADMM, ours/LAP, ours/HS
#   (absolute MSEs are kept beside the ratios, P16 note). Also OUTDIR/compare_vs_s.md, a compact text table (MSE x 1e3).
options(stringsAsFactors = FALSE)
a <- commandArgs(trailingOnly = TRUE); stopifnot(length(a) %in% 2:3)
od <- a[1]; dir.create(od, showWarnings = FALSE, recursive = TRUE)
cy <- read.csv(a[2]); ours <- if (length(a) == 3L) read.csv(a[3]) else NULL
key <- c("baseline", "noise", "n", "tau")
pick <- function(m, pre) {
  d <- cy[cy$method == m, ]
  out <- data.frame(d[key], d$n_valid, d$n_tasks, d$mean_MSE, d$se_MSE, d$mean_coverage, d$mean_MCIW)
  names(out)[-(1:4)] <- paste0(pre, c("_n_success", "_n_planned", "_MSE", "_MSE_se", "_coverage", "_MCIW"))
  if (m == "admm") { out[[paste0(pre, "_resid_fail_share")]] <- d$admm_share_excluded; out[[paste0(pre, "_paper_discards")]] <- d$admm_n_paper_discard
                     out[[paste0(pre, "_n_discarded")]] <- d$n_discarded; out[[paste0(pre, "_coverage")]] <- NULL; out[[paste0(pre, "_MCIW")]] <- NULL }
  out
}
w <- Reduce(function(x, y) merge(x, y, by = key, all = TRUE), list(pick("onizuka_lap", "LAP"), pick("onizuka_hs", "HS"), pick("admm", "ADMM")))
if (!is.null(ours)) {
  o <- ours[ours$method == "H" & ours$baseline %in% c("VS", "S"), ]
  o <- data.frame(o[key], ours_n_done = o$n_success, ours_n_planned = o$n_planned, ours_MSE = o$MSE, ours_MSE_se = o$MSE_se,
                  ours_coverage = o$coverage, ours_MCIW = o$MCIW, ours_floor_share = o$floor_share_mean, ours_lambda_over_ell = o$lambda_over_ell_med)
  w <- merge(w, o, by = key, all.x = TRUE)
  w$ours_n_done[is.na(w$ours_n_done)] <- 0L
  w$ratio_ours_ADMM <- w$ours_MSE / w$ADMM_MSE; w$ratio_ours_LAP <- w$ours_MSE / w$LAP_MSE; w$ratio_ours_HS <- w$ours_MSE / w$HS_MSE
}
w$noise <- factor(w$noise, c("Beta", "Mixed", "Normal")); w$baseline <- factor(w$baseline, c("VS", "S"))
w <- w[order(w$baseline, w$noise, w$n, w$tau), ]; w$noise <- as.character(w$noise); w$baseline <- as.character(w$baseline)
write.csv(w, file.path(od, "compare_vs_s.csv"), row.names = FALSE)
f3 <- function(x) ifelse(is.na(x), "--", sprintf("%.3f", 1e3 * x)); f2 <- function(x) ifelse(is.na(x), "--", sprintf("%.2f", x))
L <- c("MSE x 1e3 (n_success/n_planned)", "")
hdr <- if (is.null(ours)) "| sig | noise | n | tau | LAP | HS | ADMM | ADMM resid-fail share / discards |" else
  "| sig | noise | n | tau | LAP | HS | ADMM | ours (done/plan) | ours/ADMM | ours/LAP | ours/HS | cov ours/LAP/HS | MCIW ours/LAP/HS |"
L <- c(L, hdr, gsub("[^|]+", "---", hdr))
for (i in seq_len(nrow(w))) { r <- w[i, ]
  base <- sprintf("| %s | %s | %d | %.2f | %s | %s | %s", r$baseline, r$noise, as.integer(r$n), r$tau, f3(r$LAP_MSE), f3(r$HS_MSE), f3(r$ADMM_MSE))
  L <- c(L, if (is.null(ours)) sprintf("%s | %s / %d |", base, f2(r$ADMM_resid_fail_share), as.integer(r$ADMM_paper_discards)) else
    sprintf("%s | %s (%d/%d) | %s | %s | %s | %s/%s/%s | %s/%s/%s |", base, f3(r$ours_MSE), as.integer(r$ours_n_done), as.integer(r$ours_n_planned),
            f2(r$ratio_ours_ADMM), f2(r$ratio_ours_LAP), f2(r$ratio_ours_HS), f2(r$ours_coverage), f2(r$LAP_coverage), f2(r$HS_coverage),
            f2(r$ours_MCIW), f2(r$LAP_MCIW), f2(r$HS_MCIW))) }
writeLines(L, file.path(od, "compare_vs_s.md")); cat(length(L) - 4L, "rows written to", od, "\n")
