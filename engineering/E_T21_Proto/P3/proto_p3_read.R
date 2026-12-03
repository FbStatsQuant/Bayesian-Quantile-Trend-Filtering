# E-T21 P3 pilot reading (PROTOTYPE1_SPEC.md §5, rule frozen by HQ 12-03; unchanged). Post-processing only, base R.
# Derived from engineering/E_T21_Audit/proto1/proto1_read.R with the comparison arm a parameter (default P3).
# Usage: Rscript --vanilla proto_p3_read.R ARM_DIR G_DIR CPU_CSV [ARM]
#   ARM_DIR holds the test arm's result files (*.rds, any depth; proto_p3_run.R for P3); G_DIR holds lead P2's G-arm files (G_*.rds) and,
#   when present, the secondary arm G5 = Gamma(1, 5e-4) (G5_*.rds, S design only; HQ 12-03: reported, not gating), any depth, read only. CPU_CSV has columns file,coreh (Slurm TotalCPU core-h per result file, file = basename of the .rds): required for every ARM file,
#   optional for G files (NA when absent; G's core-h is lead P2's to report).
# Block A (data seed 1, 4 chains): ARM passes a cell iff
#   (1) MSE(ARM) <= 1.05 MSE(G), MSE of the posterior mean pooled over the chains;
#   (2) split-R-hat <= 1.01 for U = ||D theta||_1, loglik, lambda, sigma and the max over the 41 traced theta indices;
#   (3) pooled ESS (sum over chains) >= 400 for U, loglik, lambda and the theta 5th percentile (per-coordinate ESS summed over chains);
#   (4) sanity: 4 chains present, every summary finite. Floor share is reported, not judged.
# ARM "works well" iff it passes all four Block A cells. The same R-hat and ESS checks are printed for G (no verdict).
# P3 only: R-hat and ESS of b are printed (reported, not judged: b is not in the frozen rule).
# Cross-arm checks (as the P4 reader): identical truth in G and ARM per case, and identical y when both arms stored it (register A4; v1
# files do not store y, which is noted); stop otherwise; a NOTE when the chain seeds are not paired. Per arm, the ratio of the burn-in
# median lambda (line_lambda_tilde, the q-setting window) to the retained median is printed (register I1; reported, not judged).
# Block B (seeds 2, 3 at n = 1000, 2 chains) and seed 1 from Block A: per-seed MSE ratio ARM / G, no pass/fail.
# Spread line per Block A cell (HQ 12-03; reported, not judged): n = 1000, ratio ARM / G for seeds 1 (Block A pooled), 2 and 3 (Block B
# pooled), their mean and range; n = 4000, the per-chain ratio range (paired chains; chain spread only, no seed spread). S cells: the same
# against G5. The frozen verdict stays on G = Gamma(1, 1e-3), Block A seed 1.
MSE_TOL <- 1.05; RHAT_MAX <- 1.01; ESS_MIN <- 400; N_CHAIN_A <- 4L
args <- commandArgs(TRUE); stopifnot(length(args) %in% 3:4)
dirA <- args[1]; dirG <- args[2]; cpu <- read.csv(args[3], stringsAsFactors = FALSE); ARM <- if (length(args) == 4L) args[4] else "P3"
stopifnot(ARM != "G")
rhat <- function(chs) {                  # BDA3 split-R-hat over a list of chains (each split in half)
  hs <- unlist(lapply(chs, function(x) { h <- length(x) %/% 2L; list(x[seq_len(h)], x[h + seq_len(h)]) }), recursive = FALSE)
  n <- length(hs[[1]]); W <- mean(vapply(hs, var, 0)); B <- n * var(vapply(hs, mean, 0))
  if (!is.finite(W) || W == 0) return(NA_real_); sqrt(((n - 1) / n * W + B / n) / W)
}
fA <- list.files(dirA, pattern = "[.]rds$", recursive = TRUE, full.names = TRUE)
fG <- unlist(lapply(strsplit(dirG, ",", fixed = TRUE)[[1]], list.files, pattern = "^G5?_.*[.]rds$", recursive = TRUE, full.names = TRUE))   # G_DIR: one folder or a comma-separated list (e.g. P2 out,out_g5)
stopifnot(length(fA) > 0L, length(fG) > 0L, !anyDuplicated(basename(fA)), !anyDuplicated(basename(fG)))
rd <- function(f, need) {
  r <- readRDS(f); ch <- cpu$coreh[cpu$file == basename(f)]
  if (length(ch) != 1L) { if (need) stop("no core-h for ", basename(f)); ch <- NA_real_ }
  r$coreh <- ch; r }
R <- c(lapply(fA, rd, need = TRUE), lapply(fG, rd, need = FALSE))
R <- R[vapply(R, function(r) r$arm %in% c(ARM, "G", "G5"), NA)]
stopifnot(any(vapply(R, `[[`, "", "arm") == ARM))
key <- vapply(R, function(r) paste(r$case, r$arm), "")
grp <- split(R, key)
arm_stats <- function(g) {
  g <- g[order(vapply(g, `[[`, 0L, "chain"))]
  ch <- vapply(g, `[[`, 0, "coreh"); getv <- function(f) vapply(g, function(r) if (is.null(r[[f]])) NA_real_ else as.numeric(r[[f]]), 0)
  est <- Reduce(`+`, lapply(g, `[[`, "est")) / length(g); truth <- g[[1]]$truth
  stopifnot(all(vapply(g, function(r) identical(r$truth, truth), NA)))           # same data in every chain
  y <- g[[1]]$y; if (!is.null(y)) stopifnot(all(vapply(g, function(r) identical(r$y, y), NA)))   # A4: the noisy data too, when stored
  tr <- g[[1]]$theta_idx; stopifnot(all(vapply(g, function(r) identical(r$theta_idx, tr), NA)))
  rth <- vapply(seq_along(tr), function(j) rhat(lapply(g, function(r) r$theta_trace[, j])), 0)
  essT <- Reduce(`+`, lapply(g, `[[`, "ess_theta"))
  hasb <- all(vapply(g, function(r) !is.null(r$b_post), NA))
  list(n_ch = length(g), chains = vapply(g, `[[`, 0L, "chain"), seeds = vapply(g, function(r) as.integer(r$chain_seed), 0L), coreh = ch, truth = truth, y = y,
       mse = mean((est - truth)^2), mse_ch = getv("mse"), cov = mean(getv("coverage")), width = mean(getv("band_width")),
       eU = sum(getv("ess_SD_full")), eLL = sum(getv("ess_loglik_full")), eL = sum(getv("ess_lambda_full")), eS = sum(getv("ess_sigma_full")),
       eTm = median(essT), eTp = unname(quantile(essT, .05)),
       rU = rhat(lapply(g, `[[`, "SD_post")), rLL = rhat(lapply(g, `[[`, "loglik_post")), rL = rhat(lapply(g, `[[`, "lambda_post")),
       rS = rhat(lapply(g, `[[`, "sigma_post")), rTh = max(rth), rTh_at = tr[which.max(rth)],
       hasb = hasb, rB = if (hasb) rhat(lapply(g, `[[`, "b_post")) else NA_real_, eB = if (hasb) sum(getv("ess_b_full")) else NA_real_,
       bmed = if (hasb) median(unlist(lapply(g, `[[`, "b_post"))) else NA_real_,
       q = getv("line_q"), lamt = getv("line_lambda_tilde"), sigt = getv("line_sigma_tilde"), lam = median(unlist(lapply(g, `[[`, "lambda_post"))),
       floor = g[[1]]$floor, fshare = getv("floor_share"), acc = getv("acc_post"), delta = getv("delta_final"), guard = getv("n_sigma_guard"),
       rss = getv("peak_rss_mb"), secs = getv("seconds"),
       burnratio = getv("line_lambda_tilde") / getv("lambda_median"))   # I1: burn-in median lambda (the q-setting window) / retained median
}
S <- lapply(grp, arm_stats)
fmt <- function(x, d = 3) paste(formatC(x, digits = d, format = "g"), collapse = "/")
show_arm <- function(lab, s) {
  cat(sprintf(paste0(
    "  %-3s chains %d | core-h %s (sum %s) | MSE pooled %.4g (chains %s) | cov %.3f width %.3g [exploratory]\n",
    "      split-R-hat U %.4f loglik %.4f lambda %.4f sigma %.4f theta max %.4f (index %d)\n",
    "      pooled ESS U %.0f loglik %.0f lambda %.0f sigma %.0f theta med %.0f p05 %.0f | theta p05 ESS/core-h %s\n",
    "      q %s | lambda~burn %s | sigma~burn %s | lambda~ %.4g | floor %s share %s | acc %s | delta %s | sigma guard %s | peak RSS MB %s\n"),
    lab, s$n_ch, fmt(s$coreh), if (all(is.finite(s$coreh))) sprintf("%.3f", sum(s$coreh)) else "NA", s$mse, fmt(s$mse_ch, 4), s$cov, s$width,
    s$rU, s$rLL, s$rL, s$rS, s$rTh, s$rTh_at,
    s$eU, s$eLL, s$eL, s$eS, s$eTm, s$eTp, if (all(is.finite(s$coreh))) sprintf("%.0f", s$eTp / sum(s$coreh)) else "NA",
    paste(s$q, collapse = "/"), fmt(s$lamt), fmt(s$sigt), s$lam, if (is.na(s$floor)) "NA" else format(s$floor, digits = 4),
    fmt(s$fshare), fmt(s$acc), fmt(s$delta), paste(s$guard, collapse = "/"), fmt(s$rss, 4)))
  cat(sprintf("      lambda~burn / retained median lambda (I1, reported): %s\n", fmt(s$burnratio)))
  if (isTRUE(s$hasb)) cat(sprintf("      b (reported, not judged): median %.4g | split-R-hat %.4f | pooled ESS %.0f\n", s$bmed, s$rB, s$eB))
}
mix_checks <- function(s) c(`R-hat` = all(c(s$rU, s$rLL, s$rL, s$rS, s$rTh) <= RHAT_MAX),
                            `ESS` = all(c(s$eU, s$eLL, s$eL, s$eTp) >= ESS_MIN))
finite_ok <- function(s) all(is.finite(unlist(s[c("mse", "rU", "rLL", "rL", "rS", "rTh", "eU", "eLL", "eL", "eS", "eTp")])))
cases <- unique(vapply(R, `[[`, "", "case"))
same_data <- function(a, b, lab) {       # cross-arm: identical truth; identical y when both arms stored it (A4), else say so
  stopifnot(identical(a$truth, b$truth))
  if (!is.null(a$y) && !is.null(b$y)) stopifnot(identical(a$y, b$y))
  else cat(sprintf("  NOTE: %s: y not stored in both arms (v1 files); truth-only check (same generator, data seed and code)\n", lab)) }
pair_ok <- function(k1, k2) {            # cross-arm: same data; note unpaired chain seeds
  same_data(S[[k1]], S[[k2]], paste(k1, "vs", k2))
  if (!identical(S[[k1]]$chains, S[[k2]]$chains) || !identical(S[[k1]]$seeds, S[[k2]]$seeds))
    cat(sprintf("  NOTE: %s vs %s: chain seeds differ (not paired)\n", k1, k2)) }
spread_line <- function(cc, cmp) {        # HQ 12-03 spread line, ARM / cmp; reported, not judged
  tag <- if (cmp == "G") "" else " [secondary comparator, reported, not gating]"
  if (grepl("_n1000_", cc)) {
    rr <- vapply(1:3, function(sd) { c2 <- sub("_s1$", sprintf("_s%d", sd), cc); k1 <- paste(c2, cmp); k2 <- paste(c2, ARM)
      if (!all(c(k1, k2) %in% names(S))) return(NA_real_); pair_ok(k1, k2); S[[k2]]$mse / S[[k1]]$mse }, 0)
    rg <- if (any(is.finite(rr))) range(rr, na.rm = TRUE) else c(NA_real_, NA_real_)
    cat(sprintf("  spread %s/%s: seed 1 %.3f | seed 2 %.3f | seed 3 %.3f | mean %.3f | range %.3f-%.3f%s\n", ARM, cmp, rr[1], rr[2], rr[3],
                mean(rr, na.rm = TRUE), rg[1], rg[2], tag))
  } else {
    k1 <- paste(cc, cmp); k2 <- paste(cc, ARM)
    if (!all(c(k1, k2) %in% names(S))) { cat(sprintf("  spread %s/%s: (%s missing)%s\n", ARM, cmp, cmp, tag)); return(invisible()) }
    pair_ok(k1, k2); a <- S[[k1]]; p <- S[[k2]]; ch <- intersect(a$chains, p$chains)
    rc <- p$mse_ch[match(ch, p$chains)] / a$mse_ch[match(ch, a$chains)]
    cat(sprintf("  spread %s/%s: pooled %.3f | per-chain (chains %s) %s | range %.3f-%.3f (chain spread only; no seed spread)%s\n", ARM, cmp,
                p$mse / a$mse, paste(ch, collapse = "/"), fmt(rc, 4), min(rc), max(rc), tag))
  }
}
cat(sprintf("== Arm %s against G (lead P2's files, read only)\n== Block A (data seed 1, 4 chains per arm): pre-registered rule\n", ARM))
verdA <- c()
for (cc in sort(cases[grepl("_s1$", cases)])) {
  cat(sprintf("\n== %s\n", cc)); kG <- paste(cc, "G"); kP <- paste(cc, ARM)
  for (k in c(kG, paste(cc, "G5"), kP)) if (k %in% names(S)) show_arm(sub(".* ", "", k), S[[k]])   # G5: S cells, reported only
  if (!all(c(kG, kP) %in% names(S))) { cat("  (incomplete pair)\n"); verdA[cc] <- FALSE; next }
  g <- S[[kG]]; p <- S[[kP]]
  same_data(g, p, paste(kG, "vs", kP))                                            # cross-arm: the same data in both arms
  if (!identical(g$chains, p$chains) || !identical(g$seeds, p$seeds)) cat("  NOTE: chain seeds differ between the arms (not paired)\n")
  j <- c(`1 MSE<=1.05xG` = p$mse <= MSE_TOL * g$mse, `2 R-hat<=1.01` = mix_checks(p)[["R-hat"]], `3 ESS>=400` = mix_checks(p)[["ESS"]],
         `4 sanity` = p$n_ch == N_CHAIN_A && g$n_ch == N_CHAIN_A && finite_ok(p) && finite_ok(g))
  j[is.na(j)] <- FALSE
  cat(sprintf("  MSE ratio %s/G %.3f\n", ARM, p$mse / g$mse))
  cat(sprintf("  %s checks:", ARM), paste(sprintf("%s %s", names(j), ifelse(j, "ok", "FAIL")), collapse = " | "), "\n")
  mg <- mix_checks(g); cat("  G  (no verdict):", paste(sprintf("%s %s", names(mg), ifelse(mg %in% TRUE, "ok", "FAIL")), collapse = " | "), "\n")
  cat(sprintf("  CELL VERDICT (%s): %s\n", ARM, if (all(j)) "PASS" else "FAIL")); verdA[cc] <- all(j)
  for (cmp in c("G", if (startsWith(cc, "S_")) "G5")) spread_line(cc, cmp)
}
cat(sprintf("\n== Decision: %s passes %d of %d Block A cells -> %s\n", ARM, sum(verdA), length(verdA),
  if (length(verdA) == 4L && all(verdA)) sprintf("%s WORKS WELL (PLAN_FINAL §3)", ARM) else sprintf("%s does NOT meet the pre-registered rule", ARM)))
cat(sprintf("\n== Block B with seed 1 (n = 1000): MSE ratio %s / G per data seed (no pass/fail)\n", ARM))
for (sgl in c("VS", "S")) {
  rr <- vapply(1:3, function(s) { cc <- sprintf("%s_n1000_s%d", sgl, s); kG <- paste(cc, "G"); kP <- paste(cc, ARM)
    if (!all(c(kG, kP) %in% names(S))) return(NA_real_)
    same_data(S[[kG]], S[[kP]], paste(kG, "vs", kP))                               # cross-arm: the same data in both arms
    if (!identical(S[[kG]]$chains, S[[kP]]$chains) || !identical(S[[kG]]$seeds, S[[kP]]$seeds))
      cat(sprintf("  NOTE: %s chain seeds differ between the arms (not paired)\n", cc))
    S[[kP]]$mse / S[[kG]]$mse }, 0)
  ms <- vapply(1:3, function(s) { cc <- sprintf("%s_n1000_s%d", sgl, s)
    sprintf("G %s %s %s", if (paste(cc, "G") %in% names(S)) format(S[[paste(cc, "G")]]$mse, digits = 4) else "NA", ARM,
            if (paste(cc, ARM) %in% names(S)) format(S[[paste(cc, ARM)]]$mse, digits = 4) else "NA") }, "")
  cat(sprintf("  %-2s | seed 1 %.3f (%s) | seed 2 %.3f (%s) | seed 3 %.3f (%s) | geometric mean %.3f\n", sgl,
    rr[1], ms[1], rr[2], ms[2], rr[3], ms[3], exp(mean(log(rr), na.rm = TRUE))))
}
chA <- vapply(R[vapply(R, `[[`, "", "arm") == ARM], `[[`, 0, "coreh")
cat(sprintf("\n== Core-h (%s): total %.3f over %d result files\n", ARM, sum(chA), length(chA)))
