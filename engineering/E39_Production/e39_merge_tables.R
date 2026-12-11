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

# AIR (wave 3): if OURS_CELL_SUMMARY has AIR rows (all 4 methods, from e39_read.R with part2), write compare_air.csv/.md:
# per n x tau, each method's MSE, CL, CAA_h, coverage, MCIW (ADMM has no interval), and ours/method ratios of MSE and CL.
if (!is.null(ours) && any(ours$baseline == "AIR")) {
  a2 <- ours[ours$baseline == "AIR", ]; mm <- c(H = "ours", ONZ_LAP = "LAP", ONZ_HS = "HS", ADMM = "ADMM")
  stopifnot(all(a2$method %in% names(mm)))
  cols <- intersect(c("n_success", "n_planned", "n_has_est", "MSE", "MSE_se", "CL", "CL_se", "CAA_0.5", "CAA_0.75", "CAA_1", "CAA_1.2",
                      "coverage", "MCIW"), names(a2))
  ak <- c("n", "tau")
  aw <- Reduce(function(x, y) merge(x, y, by = ak, all = TRUE), lapply(names(mm), function(m) {
    d <- a2[a2$method == m, c(ak, cols)]; names(d)[-(1:2)] <- paste0(mm[[m]], "_", cols); d }))
  for (m in c("ADMM", "LAP", "HS")) { aw[[paste0("ratio_MSE_ours_", m)]] <- aw$ours_MSE / aw[[paste0(m, "_MSE")]]
                                     aw[[paste0("ratio_CL_ours_", m)]] <- aw$ours_CL / aw[[paste0(m, "_CL")]] }
  aw <- aw[order(aw$n, aw$tau), ]; write.csv(aw, file.path(od, "compare_air.csv"), row.names = FALSE)
  g <- function(m, v) { x <- aw[[paste0(m, "_", v)]]; if (is.null(x)) rep(NA, nrow(aw)) else x }
  A <- c("AIR: MSE x 1e3 | CL | CAA_1 | coverage | MCIW, per method (ours = H+P2); ratios ours/method of MSE", "",
         "| n | tau | method | done/plan | MSE x1e3 | CL | CAA_.5 | CAA_1 | CAA_1.2 | cov | MCIW | MSE ours/this |", "|---|---|---|---|---|---|---|---|---|---|---|---|")
  for (i in seq_len(nrow(aw))) for (m in c("ours", "LAP", "HS", "ADMM")) {
    rr <- if (m == "ours") "--" else f2(aw[[paste0("ratio_MSE_ours_", m)]][i])
    A <- c(A, sprintf("| %d | %.2f | %s | %s/%s | %s | %s | %s | %s | %s | %s | %s | %s |", as.integer(aw$n[i]), aw$tau[i], m,
                      g(m, "n_success")[i], g(m, "n_planned")[i], f3(g(m, "MSE")[i]), sprintf("%.4f", g(m, "CL")[i]), f2(g(m, "CAA_0.5")[i]),
                      f2(g(m, "CAA_1")[i]), f2(g(m, "CAA_1.2")[i]), f2(g(m, "coverage")[i]), f2(g(m, "MCIW")[i]), rr)) }
  writeLines(A, file.path(od, "compare_air.md")); cat(nrow(aw), "AIR n x tau rows written to", od, "\n")
}
