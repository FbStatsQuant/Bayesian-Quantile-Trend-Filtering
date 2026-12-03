# E-T21 P3 pilot reading (PROTOTYPE1_SPEC.md §5, rule frozen by HQ 12-03; unchanged). Post-processing only, base R.
# Derived from engineering/E_T21_Audit/proto1/proto1_read.R with the comparison arm a parameter (default P3).
# Usage: Rscript --vanilla proto_p3_read.R ARM_DIR G_DIR CPU_CSV [ARM]
#   ARM_DIR holds the test arm's result files (*.rds, any depth; proto_p3_run.R for P3). G_DIR is one folder or a comma-separated list
#   (lead P2's out and out_g5), read only, holding the G-arm files (G_*.rds) and the secondary arm G5 = Gamma(1, 5e-4) (G5_*.rds, S design
#   only; HQ 12-03: reported, not gating). CPU_CSV has columns file,coreh (Slurm TotalCPU core-h per result file, file = basename of the
#   .rds): required for every ARM file, optional for G/G5 files (printed "NA, comparator timing unavailable"; G's core-h is lead P2's).
# Roster (Astra-H H07): every expected case must hold exactly the expected chains once each, with chain_seed = 30001 + 10 cell + 100000
#   chain (proto1 grid), for ARM and G: Block A (data seed 1; VS/S x n 1000/4000; cells 1-4) chains 0-3; Block B (n = 1000; VS/S x data
#   seeds 2/3; cells 5-8) chains 0-1. Anything else stops the read. G5: the S cases; a G5 case that is present must be exact; a missing one
#   is printed (not gating).
# Block A (data seed 1, 4 chains): ARM passes a cell iff
#   (1) MSE(ARM) <= 1.05 MSE(G), MSE of the posterior mean pooled over the chains;
#   (2) split-R-hat <= 1.01 for U = ||D theta||_1, loglik, lambda, sigma and the max over the 41 traced theta indices;
#   (3) pooled ESS (sum over chains) >= 400 for U, loglik, lambda and the theta 5th percentile (per-coordinate ESS summed over chains);
#   (4) sanity: the exact roster (above); every ARM summary finite; for the floored ARM a valid floor (finite, > 0, equal in every chain,
#       = floor_kappa n^(r - 1/2)) and finite floor shares in [0, 1] in every chain (H08; a positive share is allowed); a usable comparator,
#       i.e. the G fits present and a finite positive G MSE. A non-finite G MIXING diagnostic is printed as a flag and does not veto ARM (H09).
# ARM "works well" iff it passes all four Block A cells. The same R-hat and ESS checks are printed for G (no verdict).
# Reported, not judged: coverage and band width are CHAIN AVERAGES of per-chain intervals (H10; exploratory); ESS per core-hour for U,
#   loglik, lambda, sigma, theta median and theta p05 (H11); P3's b (R-hat, ESS); the burn-in / retained median lambda ratio (register I1);
#   max |theta| over the saved draws (41 traced indices, all retained draws) and over the band endpoints, against the range of the truth
#   (H01 scan for absurd theta outliers).
# Cross-arm checks: identical truth in every compared pair, and identical y when both arms stored it (register A4; the v1 files do not
#   store y, which is noted).
# Block B (seeds 2, 3 at n = 1000, 2 chains) and seed 1 from Block A: per-seed MSE ratio ARM / G, no pass/fail.
# Spread line per Block A cell (HQ 12-03; reported, not judged): n = 1000, ratio ARM / G for seeds 1 (Block A pooled), 2 and 3 (Block B
# pooled), their mean and range; n = 4000, the per-chain ratio range (paired chains; chain spread only, no seed spread). S cells: the same
# against G5. The frozen verdict stays on G = Gamma(1, 1e-3), Block A seed 1.
MSE_TOL <- 1.05; RHAT_MAX <- 1.01; ESS_MIN <- 400; N_CHAIN_A <- 4L
args <- commandArgs(TRUE); stopifnot(length(args) %in% 3:4)
dirA <- args[1]; dirG <- args[2]; cpu <- read.csv(args[3], stringsAsFactors = FALSE); ARM <- if (length(args) == 4L) args[4] else "P3"
stopifnot(ARM != "G", ARM != "G5")
rhat <- function(chs) {                  # BDA3 split-R-hat over a list of chains (each split in half)
  hs <- unlist(lapply(chs, function(x) { h <- length(x) %/% 2L; list(x[seq_len(h)], x[h + seq_len(h)]) }), recursive = FALSE)
  n <- length(hs[[1]]); W <- mean(vapply(hs, var, 0)); B <- n * var(vapply(hs, mean, 0))
  if (!is.finite(W) || W == 0) return(NA_real_); sqrt(((n - 1) / n * W + B / n) / W)
}
fA <- list.files(dirA, pattern = "[.]rds$", recursive = TRUE, full.names = TRUE)
fG <- unlist(lapply(strsplit(dirG, ",", fixed = TRUE)[[1]], list.files, pattern = "^G5?_.*[.]rds$", recursive = TRUE, full.names = TRUE))
stopifnot(length(fA) > 0L, length(fG) > 0L, !anyDuplicated(basename(fA)), !anyDuplicated(basename(fG)))
rd <- function(f, need) {
  r <- readRDS(f); ch <- cpu$coreh[cpu$file == basename(f)]
  if (length(ch) != 1L) { if (need) stop("no core-h for ", basename(f)); ch <- NA_real_ }
  r$coreh <- ch; r }
R <- c(lapply(fA, rd, need = TRUE), lapply(fG, rd, need = FALSE))
R <- R[vapply(R, function(r) r$arm %in% c(ARM, "G", "G5"), NA)]
stopifnot(any(vapply(R, `[[`, "", "arm") == ARM))

# ---- H07: the exact roster ----
EXP <- data.frame(case = c("VS_n1000_s1", "VS_n4000_s1", "S_n1000_s1", "S_n4000_s1", "VS_n1000_s2", "VS_n1000_s3", "S_n1000_s2", "S_n1000_s3"),
                  cell = 1:8, nch = c(4L, 4L, 4L, 4L, 2L, 2L, 2L, 2L), stringsAsFactors = FALSE)
key <- vapply(R, function(r) paste(r$case, r$arm), "")
stopifnot(all(vapply(R, function(r) r$case %in% EXP$case, NA)))               # no unexpected case
for (k in unique(key)) {
  g <- R[key == k]; cc <- g[[1]]$case; e <- EXP[EXP$case == cc, ]; arm <- g[[1]]$arm
  chs <- vapply(g, function(r) as.integer(r$chain), 0L); sds <- vapply(g, function(r) as.integer(r$chain_seed), 0L)
  want <- seq_len(e$nch) - 1L
  if (!identical(sort(chs), want) || anyDuplicated(chs))
    stop(sprintf("H07: %s has chains %s, expected %s once each", k, paste(sort(chs), collapse = ","), paste(want, collapse = ",")))
  if (!identical(sds[order(chs)], 30001L + 10L * e$cell + 100000L * want))
    stop(sprintf("H07: %s chain seeds %s differ from the proto1 grid", k, paste(sds[order(chs)], collapse = ",")))
  if (!all(vapply(g, function(r) identical(as.integer(r$task$cell), e$cell), NA))) stop(sprintf("H07: %s cell label differs from %d", k, e$cell))
}
for (cc in EXP$case) for (a in c(ARM, "G")) if (!(paste(cc, a) %in% key)) stop(sprintf("H07: missing %s for %s", a, cc))
g5_missing <- setdiff(EXP$case[startsWith(EXP$case, "S_")], unique(vapply(R[vapply(R, `[[`, "", "arm") == "G5"], `[[`, "", "case")))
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
  list(arm = g[[1]]$arm, n = g[[1]]$n, n_ch = length(g), chains = vapply(g, `[[`, 0L, "chain"), seeds = vapply(g, function(r) as.integer(r$chain_seed), 0L),
       coreh = ch, truth = truth, y = y,
       mse = mean((est - truth)^2), mse_ch = getv("mse"), cov = mean(getv("coverage")), width = mean(getv("band_width")),
       eU = sum(getv("ess_SD_full")), eLL = sum(getv("ess_loglik_full")), eL = sum(getv("ess_lambda_full")), eS = sum(getv("ess_sigma_full")),
       eTm = median(essT), eTp = unname(quantile(essT, .05)),
       rU = rhat(lapply(g, `[[`, "SD_post")), rLL = rhat(lapply(g, `[[`, "loglik_post")), rL = rhat(lapply(g, `[[`, "lambda_post")),
       rS = rhat(lapply(g, `[[`, "sigma_post")), rTh = max(rth), rTh_at = tr[which.max(rth)],
       hasb = hasb, rB = if (hasb) rhat(lapply(g, `[[`, "b_post")) else NA_real_, eB = if (hasb) sum(getv("ess_b_full")) else NA_real_,
       bmed = if (hasb) median(unlist(lapply(g, `[[`, "b_post"))) else NA_real_,
       q = getv("line_q"), lamt = getv("line_lambda_tilde"), sigt = getv("line_sigma_tilde"), lam = median(unlist(lapply(g, `[[`, "lambda_post"))),
       floor_ch = getv("floor"), kappa_ch = getv("floor_kappa"), floor = g[[1]]$floor, fshare = getv("floor_share"),
       acc = getv("acc_post"), delta = getv("delta_final"), guard = getv("n_sigma_guard"),
       rss = getv("peak_rss_mb"), secs = getv("seconds"),
       burnratio = getv("line_lambda_tilde") / getv("lambda_median"),             # I1: burn-in median lambda (the q-setting window) / retained median
       thmax = max(vapply(g, function(r) max(abs(r$theta_trace)), 0)),             # H01 scan: saved draws (41 indices, all retained sweeps)
       bandmax = max(vapply(g, function(r) max(abs(c(r$lo, r$hi))), 0)), trange = range(truth))
}
S <- lapply(grp, arm_stats)
fmt <- function(x, d = 3) paste(formatC(x, digits = d, format = "g"), collapse = "/")
perh <- function(e, s) if (all(is.finite(s$coreh))) sprintf("%.0f", e / sum(s$coreh)) else "NA"
show_arm <- function(lab, s) {
  tm <- all(is.finite(s$coreh))
  cat(sprintf(paste0(
    "  %-3s chains %d | core-h %s (sum %s) | MSE pooled %.4g (chains %s) | chain-average (exploratory): cov %.3f width %.3g\n",
    "      split-R-hat U %.4f loglik %.4f lambda %.4f sigma %.4f theta max %.4f (index %d)\n",
    "      pooled ESS U %.0f loglik %.0f lambda %.0f sigma %.0f theta med %.0f p05 %.0f\n",
    "      ESS per core-h%s: U %s loglik %s lambda %s sigma %s theta med %s p05 %s\n",
    "      q %s | lambda~burn %s | sigma~burn %s | lambda~ %.4g | floor %s share %s | acc %s | delta %s | sigma guard %s | peak RSS MB %s\n",
    "      lambda~burn / retained median lambda (I1, reported): %s\n",
    "      max |theta| saved draws %.4g, band endpoints %.4g | truth range [%.4g, %.4g] (H01 scan)\n"),
    lab, s$n_ch, fmt(s$coreh), if (tm) sprintf("%.3f", sum(s$coreh)) else "NA, comparator timing unavailable",
    s$mse, fmt(s$mse_ch, 4), s$cov, s$width,
    s$rU, s$rLL, s$rL, s$rS, s$rTh, s$rTh_at,
    s$eU, s$eLL, s$eL, s$eS, s$eTm, s$eTp,
    if (tm) "" else " (timing unavailable)", perh(s$eU, s), perh(s$eLL, s), perh(s$eL, s), perh(s$eS, s), perh(s$eTm, s), perh(s$eTp, s),
    paste(s$q, collapse = "/"), fmt(s$lamt), fmt(s$sigt), s$lam, if (is.na(s$floor)) "NA" else format(s$floor, digits = 4),
    fmt(s$fshare), fmt(s$acc), fmt(s$delta), paste(s$guard, collapse = "/"), fmt(s$rss, 4),
    fmt(s$burnratio), s$thmax, s$bandmax, s$trange[1], s$trange[2]))
  if (isTRUE(s$hasb)) cat(sprintf("      b (reported, not judged): median %.4g | split-R-hat %.4f | pooled ESS %.0f\n", s$bmed, s$rB, s$eB))
}
mix_checks <- function(s) c(`R-hat` = all(c(s$rU, s$rLL, s$rL, s$rS, s$rTh) <= RHAT_MAX),
                            `ESS` = all(c(s$eU, s$eLL, s$eL, s$eTp) >= ESS_MIN))
finite_ok <- function(s) all(is.finite(unlist(s[c("mse", "rU", "rLL", "rL", "rS", "rTh", "eU", "eLL", "eL", "eS", "eTp")])))
floor_ok <- function(s) {                 # H08: valid floor and finite shares in [0, 1] in every ARM chain
  r <- 3L                                 # order k = 2 in every runner
  all(is.finite(s$floor_ch)) && all(s$floor_ch > 0) && length(unique(s$floor_ch)) == 1L &&
    all(is.finite(s$kappa_ch)) && isTRUE(all.equal(s$floor_ch[1], s$kappa_ch[1] * s$n^(r - 0.5))) &&
    all(is.finite(s$fshare)) && all(s$fshare >= 0 & s$fshare <= 1) }
comparator_ok <- function(g) g$n_ch >= 1L && is.finite(g$mse) && g$mse > 0   # H09: only an unusable comparator MSE / missing fit gates
same_data <- function(a, b, lab) {       # cross-arm: identical truth; identical y when both arms stored it (A4), else say so
  stopifnot(identical(a$truth, b$truth))
  if (!is.null(a$y) && !is.null(b$y)) stopifnot(identical(a$y, b$y))
  else cat(sprintf("  NOTE: %s: y not stored in both arms (v1 files); truth-only check (same generator, data seed and code)\n", lab)) }
pair_ok <- function(k1, k2) {            # cross-arm: same data; the rosters were checked exactly above (H07)
  same_data(S[[k1]], S[[k2]], paste(k1, "vs", k2))
  stopifnot(identical(S[[k1]]$chains, S[[k2]]$chains), identical(S[[k1]]$seeds, S[[k2]]$seeds)) }
spread_line <- function(cc, cmp) {        # HQ 12-03 spread line, ARM / cmp; reported, not judged
  tag <- if (cmp == "G") "" else " [secondary comparator, reported, not gating]"
  if (grepl("_n1000_", cc)) {
    rr <- vapply(1:3, function(sd) { c2 <- sub("_s1$", sprintf("_s%d", sd), cc); k1 <- paste(c2, cmp); k2 <- paste(c2, ARM)
      if (!all(c(k1, k2) %in% names(S))) return(NA_real_); pair_ok(k1, k2); S[[k2]]$mse / S[[k1]]$mse }, 0)
    rg <- if (any(is.finite(rr))) range(rr, na.rm = TRUE) else c(NA_real_, NA_real_)
    cat(sprintf("  spread %s/%s: seed 1 %.3f | seed 2 %.3f | seed 3 %.3f | mean %.3f | range %.3f-%.3f%s%s\n", ARM, cmp, rr[1], rr[2], rr[3],
                mean(rr, na.rm = TRUE), rg[1], rg[2], if (anyNA(rr)) " (INCOMPLETE: a seed is missing)" else "", tag))
  } else {
    k1 <- paste(cc, cmp); k2 <- paste(cc, ARM)
    if (!all(c(k1, k2) %in% names(S))) { cat(sprintf("  spread %s/%s: (%s missing)%s\n", ARM, cmp, cmp, tag)); return(invisible()) }
    pair_ok(k1, k2); a <- S[[k1]]; p <- S[[k2]]; rc <- p$mse_ch / a$mse_ch      # rosters identical (H07), so chains align
    cat(sprintf("  spread %s/%s: pooled %.3f | per-chain (chains %s) %s | range %.3f-%.3f (chain spread only; no seed spread)%s\n", ARM, cmp,
                p$mse / a$mse, paste(p$chains, collapse = "/"), fmt(rc, 4), min(rc), max(rc), tag))
  }
}
cat(sprintf("== Arm %s against G (lead P2's files, read only). Roster exact for %s and G in all 8 cases (H07).%s\n", ARM, ARM,
            if (length(g5_missing)) paste0(" G5 missing (reported, not gating): ", paste(g5_missing, collapse = ", ")) else " G5 complete on S."))
cat("== Block A (data seed 1, 4 chains per arm): pre-registered rule\n")
verdA <- c()
for (cc in EXP$case[1:4]) {
  cat(sprintf("\n== %s\n", cc)); kG <- paste(cc, "G"); kP <- paste(cc, ARM)
  for (k in c(kG, paste(cc, "G5"), kP)) if (k %in% names(S)) show_arm(sub(".* ", "", k), S[[k]])   # G5: S cells, reported only
  g <- S[[kG]]; p <- S[[kP]]; pair_ok(kG, kP)
  fl <- floor_ok(p); cmpok <- comparator_ok(g)
  j <- c(`1 MSE<=1.05xG` = p$mse <= MSE_TOL * g$mse, `2 R-hat<=1.01` = mix_checks(p)[["R-hat"]], `3 ESS>=400` = mix_checks(p)[["ESS"]],
         `4 sanity` = p$n_ch == N_CHAIN_A && g$n_ch == N_CHAIN_A && finite_ok(p) && fl && cmpok)
  j[is.na(j)] <- FALSE
  if (!fl) cat("  SANITY: the ARM floor or a floor share is invalid (H08)\n")
  if (!cmpok) cat("  SANITY: the comparator G is unusable (missing fit or non-finite MSE) (H09)\n")
  if (!finite_ok(p)) cat("  SANITY: a non-finite ARM summary\n")
  if (!finite_ok(g)) cat("  FLAG (G, descriptive, no veto, H09): a non-finite G mixing summary\n")
  cat(sprintf("  MSE ratio %s/G %.3f\n", ARM, p$mse / g$mse))
  cat(sprintf("  %s checks:", ARM), paste(sprintf("%s %s", names(j), ifelse(j, "ok", "FAIL")), collapse = " | "), "\n")
  mg <- mix_checks(g); cat("  G  (no verdict):", paste(sprintf("%s %s", names(mg), ifelse(mg %in% TRUE, "ok", "FAIL")), collapse = " | "), "\n")
  cat(sprintf("  CELL VERDICT (%s): %s\n", ARM, if (all(j)) "PASS" else "FAIL")); verdA[cc] <- all(j)
  for (cmp in c("G", if (startsWith(cc, "S_")) "G5")) spread_line(cc, cmp)
}
cat(sprintf("\n== Decision: %s passes %d of %d Block A cells -> %s\n", ARM, sum(verdA), length(verdA),
  if (length(verdA) == 4L && all(verdA)) sprintf("%s WORKS WELL (PLAN_FINAL §3)", ARM) else sprintf("%s does NOT meet the pre-registered rule", ARM)))
cat(sprintf("\n== Block B (n = 1000, data seeds 2 and 3, 2 chains per arm; reported, no pass/fail)\n"))
for (cc in EXP$case[5:8]) {
  cat(sprintf("\n== %s\n", cc))
  for (k in c(paste(cc, "G"), paste(cc, "G5"), paste(cc, ARM))) if (k %in% names(S)) show_arm(sub(".* ", "", k), S[[k]])
  pair_ok(paste(cc, "G"), paste(cc, ARM))
  if (!floor_ok(S[[paste(cc, ARM)]])) cat("  SANITY: the ARM floor or a floor share is invalid (H08)\n")
}
cat(sprintf("\n== Block B with seed 1 (n = 1000): MSE ratio %s / G per data seed (no pass/fail)\n", ARM))
for (sgl in c("VS", "S")) {
  rr <- vapply(1:3, function(s) { cc <- sprintf("%s_n1000_s%d", sgl, s); S[[paste(cc, ARM)]]$mse / S[[paste(cc, "G")]]$mse }, 0)
  ms <- vapply(1:3, function(s) { cc <- sprintf("%s_n1000_s%d", sgl, s)
    sprintf("G %s %s %s", format(S[[paste(cc, "G")]]$mse, digits = 4), ARM, format(S[[paste(cc, ARM)]]$mse, digits = 4)) }, "")
  cat(sprintf("  %-2s | seed 1 %.3f (%s) | seed 2 %.3f (%s) | seed 3 %.3f (%s) | geometric mean %.3f\n", sgl,
    rr[1], ms[1], rr[2], ms[2], rr[3], ms[3], exp(mean(log(rr)))))
}
cat("\n== H01 scan (max |theta| per cell, saved draws at the 41 traced indices and band endpoints, against the truth range)\n")
for (k in sort(names(S))) cat(sprintf("  %-18s %-3s | max |theta| draws %.4g | band %.4g | truth range [%.4g, %.4g]\n",
                                      sub(" .*", "", k), S[[k]]$arm, S[[k]]$thmax, S[[k]]$bandmax, S[[k]]$trange[1], S[[k]]$trange[2]))
chA <- vapply(R[vapply(R, `[[`, "", "arm") == ARM], `[[`, 0, "coreh")
cat(sprintf("\n== Core-h (%s): total %.3f over %d result files\n", ARM, sum(chA), length(chA)))
