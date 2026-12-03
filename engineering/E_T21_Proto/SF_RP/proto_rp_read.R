# E-T21 lead SF-RP reading: SF/sf_read.R (19ca7b4; SF_SPEC.md §6, pre-registered) with PROTO = "RP" and only these changes:
#   - RP files carry runner tag "proto_rp_run v1" (SF_RP/proto_rp_run.R); the comparators' files keep "sf_run v2" (lead SF-G's run folder,
#     read only). Core-h is required for the RP files only (the comparators' core-h is lead SF-G's to report; NA here).
#   - Files of arms other than RP, G, P2, G5 (e.g. SF-G's Gg) are ignored.
#   - RP extras, reported, not judged: the knee 2 ell_n, a_n, alpha, and the share of retained lambda below the knee per chain; the RP
#     structure check also requires knee = 2 ell_n, a_n = n log(en), alpha = 1 and a finite below-knee share.
#   - Astra-SF findings applied here: SF-10 (finite check also covers the per-chain MSEs) and SF-12 (the overall verdict needs PASS in the
#     four NAMED Block A cells VS/S x n1000/n4000 at data seed 1, and every file's case label must match its task fields).
# The original header follows.
# E-T21 SF reading (SF_SPEC.md §6, pre-registered before launch). Post-processing only, base R.
# Derived from engineering/E_T21_Audit/proto1/proto1_read.R: same split-R-hat and ESS, same thresholds; sigma is fixed in every arm, so
# sigma leaves the R-hat and ESS checks; comparator health, pairing checks, spread lines and the soft-floor observable are added.
# Usage: Rscript --vanilla proto_rp_read.R RES_DIRS CPU_CSV [PROTO]   (PROTO defaults to "RP" here)
#   RES_DIRS: one or more folders, comma-separated, holding sf_run.R-format result files (*.rds, any depth): the shared fixed-sigma
#     comparators (G, P2, G5; lead SF-G's run folder) and the prototype's files.
#   CPU_CSV: columns file,coreh[,job] (Slurm TotalCPU core-h per result file, file = basename of the .rds; job optional).
#   PROTO: the prototype arm, "Gg" (default, lead SF-G) or "RP" (lead SF-RP).
# Block A (data seed 1, 4 chains). PROTO passes a cell iff
#   (1) MSE(PROTO) <= 1.05 MSE(G), MSE of the posterior mean pooled over the 4 chains; G = Gamma(1, 1e-3) at the same fixed sigma;
#   (2) split-R-hat <= 1.01 for U = ||D theta||_1, loglik, lambda and the max over the 41 traced theta indices, both the classic BDA3
#       split-R-hat and the rank-normalised split-R-hat (Vehtari et al. 2021: max of bulk and folded; invariant to log lambda);
#   (3) pooled ESS (sum over chains) >= 400 for U, loglik, lambda, log lambda and the theta 5th percentile;
#   (4) sanity: chain IDs exactly 0-3 in PROTO and G; runner v2; finite summaries; every file at sigma_fixed = sigma_or(n); identical y
#       and truth, the expected chain seeds and lambda starts, paired with G.
#   Reported, not gating: per chain, median lambda over the second half of the post-hold burn-in (sweeps 5101-10000, the window the line
#   rule uses) / retained median lambda; FLAG if outside [0.9, 1.1] (the frozen q came from a transient).
#   Comparator health: if (1)-(4) hold but G's max split-R-hat over U, loglik, lambda, theta exceeds 1.05, the cell is INCONCLUSIVE.
# PROTO "works well" iff it PASSES all four Block A cells. P2 (all cells) and G5 (S cells) are secondary comparators: ratios reported only.
# Spread lines: n = 1000, MSE ratio PROTO / G per data seed 1-3 (Blocks A + B); n = 4000, per-chain ratio (paired chains), chains only.
MSE_TOL <- 1.05; RHAT_MAX <- 1.01; ESS_MIN <- 400; N_CHAIN_A <- 4L; RHAT_COMP_HEALTH <- 1.05
COMP <- "G"; SECOND <- c("P2", "G5")
sigma_or <- function(n) { x <- seq_len(n) / n; 0.5 * sqrt(2 / pi) * mean((1 + x^2) / 4) }   # as in sf_run.R
args <- commandArgs(TRUE); stopifnot(length(args) %in% 2:3)
dirs <- strsplit(args[1], ",", fixed = TRUE)[[1]]; cpu <- read.csv(args[2], stringsAsFactors = FALSE)
PROTO <- if (length(args) == 3L) args[3] else "RP"
RUNNER_TAG <- function(arm) if (identical(arm, "RP")) "proto_rp_run v1" else "sf_run v2"
rhat <- function(chs) {                  # BDA3 split-R-hat over a list of chains (each split in half)
  hs <- unlist(lapply(chs, function(x) { h <- length(x) %/% 2L; list(x[seq_len(h)], x[h + seq_len(h)]) }), recursive = FALSE)
  n <- length(hs[[1]]); W <- mean(vapply(hs, var, 0)); B <- n * var(vapply(hs, mean, 0))
  if (!is.finite(W) || W == 0) return(NA_real_); sqrt(((n - 1) / n * W + B / n) / W)
}
# Rank-normalised split-R-hat (Vehtari, Gelman, Simpson, Carpenter and Buerkner 2021): max of the bulk value (ranks of all draws,
# normal scores) and the folded value (the same on |x - median|), each through the BDA3 split-R-hat above.
rnrhat <- function(chs) {
  if (length(unique(unlist(chs))) < 2L) return(NA_real_)
  z <- function(cs) { v <- unlist(cs); r <- rank(v, ties.method = "average")
    split(qnorm((r - 3 / 8) / (length(v) + 1 / 4)), rep(seq_along(cs), lengths(cs))) }
  md <- median(unlist(chs)); max(rhat(z(chs)), rhat(z(lapply(chs, function(x) abs(x - md)))))
}
# ESS as coda::effectiveSize (spectral density at 0 from an AR fit chosen by AIC), in base R.
ess_ar <- function(x) { if (length(unique(x)) < 2L) return(NA_real_); a <- ar(x, aic = TRUE)
  s0 <- a$var.pred / (1 - sum(a$ar))^2; if (s0 == 0) 0 else length(x) * var(x) / s0 }
BURN_WIN <- 5101:10000                   # second half of the post-hold burn-in (warm = hold = 200, burn = 10000)
fs <- unlist(lapply(dirs, list.files, pattern = "[.]rds$", recursive = TRUE, full.names = TRUE))
stopifnot(length(fs) > 0L, !anyDuplicated(basename(fs)))
R <- lapply(fs, function(f) {
  r <- readRDS(f); ch <- cpu$coreh[cpu$file == basename(f)]
  if (length(ch) != 1L) { if (identical(r$arm, PROTO)) stop("no core-h for ", basename(f)); ch <- NA_real_ }
  r$coreh <- ch; r })
R <- R[vapply(R, function(r) r$arm %in% c(PROTO, COMP, SECOND), NA)]
stopifnot(any(vapply(R, `[[`, "", "arm") == PROTO))
# SF-12: every file's case label must agree with its task fields (signal, n, data seed) before anything is grouped by it.
lab_ok <- vapply(R, function(r) identical(r$case, sprintf("%s_n%04d_s%d", r$task$signal, as.integer(r$task$n), as.integer(r$task$seed))) &&
                   identical(as.integer(r$n), as.integer(r$task$n)), NA)
if (!all(lab_ok)) stop("case label does not match task fields: ", paste(vapply(R[!lab_ok], `[[`, "", "id"), collapse = ", "))
key <- vapply(R, function(r) paste(r$case, r$arm), "")
grp <- split(R, key)
arm_stats <- function(g) {
  g <- g[order(vapply(g, function(r) as.integer(r$chain), 0L))]
  ch <- vapply(g, `[[`, 0, "coreh"); getv <- function(f) vapply(g, function(r) as.numeric(r[[f]]), 0)
  est <- Reduce(`+`, lapply(g, `[[`, "est")) / length(g); truth <- g[[1]]$truth
  stopifnot(all(vapply(g, function(r) identical(r$truth, truth), NA)))           # same truth in every chain
  y <- g[[1]]$y; y_ok <- !is.null(y) && all(vapply(g, function(r) identical(r$y, y), NA))   # same data y in every chain (A4)
  tr <- g[[1]]$theta_idx; stopifnot(all(vapply(g, function(r) identical(r$theta_idx, tr), NA)))
  rth <- vapply(seq_along(tr), function(j) rhat(lapply(g, function(r) r$theta_trace[, j])), 0)
  essT <- Reduce(`+`, lapply(g, `[[`, "ess_theta"))
  cl <- vapply(g, function(r) as.integer(r$task$cell), 0L); stopifnot(all(cl == cl[1]))
  rnth <- vapply(seq_along(tr), function(j) rnrhat(lapply(g, function(r) r$theta_trace[, j])), 0)
  list(n_ch = length(g), chains = vapply(g, function(r) as.integer(r$chain), 0L), coreh = ch, truth = truth, n = g[[1]]$n,
       arm = g[[1]]$arm, cell = cl[1], y = y, y_ok = y_ok, v2 = all(vapply(g, function(r) identical(r$runner, RUNNER_TAG(r$arm)), NA)),
       rnU = rnrhat(lapply(g, `[[`, "SD_post")), rnLL = rnrhat(lapply(g, `[[`, "loglik_post")),
       rnL = rnrhat(lapply(g, `[[`, "lambda_post")), rnTh = max(rnth),
       eLogL = sum(vapply(g, function(r) ess_ar(log(r$lambda_post)), 0)),
       br = vapply(g, function(r) median(r$lambda_burn[BURN_WIN]) / median(r$lambda_post), 0),
       mse = mean((est - truth)^2), mse_ch = getv("mse"), cov = mean(getv("coverage")), width = mean(getv("band_width")),
       eU = sum(getv("ess_SD_full")), eLL = sum(getv("ess_loglik_full")), eL = sum(getv("ess_lambda_full")),
       eTm = median(essT), eTp = unname(quantile(essT, .05)),
       rU = rhat(lapply(g, `[[`, "SD_post")), rLL = rhat(lapply(g, `[[`, "loglik_post")), rL = rhat(lapply(g, `[[`, "lambda_post")),
       rTh = max(rth), rTh_at = tr[which.max(rth)],
       q = getv("line_q"), lamt = getv("line_lambda_tilde"), lam = median(unlist(lapply(g, `[[`, "lambda_post"))),
       sig = getv("sigma_fixed"), sig_const = all(vapply(g, function(r) all(r$sigma_post == r$sigma_fixed), NA)),
       seeds = getv("chain_seed"), start = getv("lambda_start"), start_used = getv("lambda_start_used"), ell = g[[1]]$ell,
       below = getv("share_below_ell"), floor = g[[1]]$floor, fshare = getv("floor_share"), relsd = getv("lambda_rel_sd"),
       acc = getv("acc_post"), delta = getv("delta_final"), rss = getv("peak_rss_mb"), secs = getv("seconds"),
       knee = if (identical(g[[1]]$arm, "RP")) getv("rp_rho") else NA_real_, below_knee = if (identical(g[[1]]$arm, "RP")) getv("share_below_knee") else NA_real_,
       rp_an = if (identical(g[[1]]$arm, "RP")) g[[1]]$rp_a_n else NA_real_, rp_alpha = if (identical(g[[1]]$arm, "RP")) g[[1]]$rp_alpha else NA_real_)
}
S <- lapply(grp, arm_stats)
fmt <- function(x, d = 3) paste(formatC(x, digits = d, format = "g"), collapse = "/")
show_arm <- function(lab, s) cat(sprintf(paste0(
  "  %-3s chains %d | core-h %s (sum %.3f) | MSE pooled %.4g (chains %s) | cov %.3f width %.3g [exploratory]\n",
  "      split-R-hat U %.4f loglik %.4f lambda %.4f theta max %.4f (index %d)\n",
  "      pooled ESS U %.0f loglik %.0f lambda %.0f theta med %.0f p05 %.0f | theta p05 ESS/core-h %.0f\n",
  "      sigma fixed %s | lambda start %s (used %s) | q %s | lambda~burn %s | lambda~ %.4g (= %.3f x 2 ell_n; ell_n %.4g) | rel sd %s\n",
  "      share of lambda draws below ell_n %s | P2 floor share %s | acc %s | delta %s | peak RSS MB %s\n"),
  lab, s$n_ch, fmt(s$coreh), sum(s$coreh), s$mse, fmt(s$mse_ch, 4), s$cov, s$width,
  s$rU, s$rLL, s$rL, s$rTh, s$rTh_at,
  s$eU, s$eLL, s$eL, s$eTm, s$eTp, s$eTp / sum(s$coreh),
  fmt(s$sig, 6), fmt(s$start), fmt(s$start_used), paste(s$q, collapse = "/"), fmt(s$lamt), s$lam, s$lam / (2 * s$ell), s$ell, fmt(s$relsd),
  fmt(s$below), if (is.na(s$floor)) "NA" else fmt(s$fshare), fmt(s$acc), fmt(s$delta), fmt(s$rss, 4)))
mix_checks <- function(s) c(`R-hat` = all(c(s$rU, s$rLL, s$rL, s$rTh, s$rnU, s$rnLL, s$rnL, s$rnTh) <= RHAT_MAX),
                            `ESS` = all(c(s$eU, s$eLL, s$eL, s$eLogL, s$eTp) >= ESS_MIN))
show_extra <- function(s) cat(sprintf(
  "      rank-normalised split-R-hat U %.4f loglik %.4f lambda %.4f theta max %.4f | pooled ESS log lambda %.0f | burn/retained median lambda %s%s\n",
  s$rnU, s$rnLL, s$rnL, s$rnTh, s$eLogL, fmt(s$br, 4), if (any(!is.finite(s$br) | abs(s$br - 1) > 0.1)) "  FLAG (outside [0.9, 1.1])" else ""))
# Every reported summary must be finite (alignment review SF-10). Structural NAs are excluded: sigma's ESS and R-hat (sigma fixed) and the
# P2-only floor share in the other arms.
finite_ok <- function(s) all(is.finite(unlist(s[c("mse", "mse_ch", "rU", "rLL", "rL", "rTh", "rnU", "rnLL", "rnL", "rnTh", "eU", "eLL", "eL", "eLogL",
                                                  "eTp", "cov", "width", "below", "br")]))) &&
  (s$arm != "P2" || all(is.finite(s$fshare))) &&
  (s$arm != "RP" || (all(is.finite(s$below_knee)) && isTRUE(all.equal(s$knee, rep(2 * s$ell, length(s$knee)))) &&
                     isTRUE(all.equal(s$rp_an, s$n * log(exp(1) * s$n))) && identical(s$rp_alpha, 1)))
sig_ok <- function(s) isTRUE(s$sig_const) && all(abs(s$sig - sigma_or(s$n)) <= 1e-12)
START_MULT <- c(0.5, 2, 8, 32)           # as in sf_run.R (SF_SPEC §4)
ch_exp <- function(cc) if (grepl("_s1$", cc)) 0:3 else 0:1   # Block A: chains 0-3; Block B: chains 0-1
# Structure of one arm in one cell (alignment review SF-07): exactly the expected chain IDs, once each; the expected chain seeds; ell_n as
# specified; the expected requested starts and the expected starts after support handling (P2: raised to 1.01 ell_n); sigma = sigma_or(n);
# every summary finite.
struct_ok <- function(s, ce) {
  isTRUE(identical(as.integer(s$chains), as.integer(ce))) && isTRUE(s$y_ok) && isTRUE(s$v2) &&
    isTRUE(all.equal(s$seeds, 30001 + 10 * s$cell + 100000 * ce)) &&
    isTRUE(all.equal(s$ell, 1e-4 * s$n^2.5)) &&
    isTRUE(all.equal(s$start, START_MULT[ce + 1L] * s$ell)) &&
    isTRUE(all.equal(s$start_used, if (identical(s$arm, "P2")) pmax(s$start, 1.01 * s$ell) else s$start)) &&
    sig_ok(s) && finite_ok(s)
}
paired <- function(p, g)                 # same data, chain IDs, chain seeds, requested starts and fixed sigma
  identical(p$truth, g$truth) && identical(p$y, g$y) && identical(p$chains, g$chains) && isTRUE(all.equal(p$seeds, g$seeds)) &&
    isTRUE(all.equal(p$start, g$start)) && isTRUE(all.equal(unique(p$sig), unique(g$sig)))
max_rhat <- function(s) max(c(s$rU, s$rLL, s$rL, s$rTh, s$rnU, s$rnLL, s$rnL, s$rnTh))
# A ratio is reported only for two valid, paired arms of the same case (alignment review SF-08); otherwise NA = unavailable.
ratio <- function(k1, k2) {
  if (!all(c(k1, k2) %in% names(S))) return(NA_real_)
  ce <- ch_exp(sub(" .*", "", k1)); a <- S[[k1]]; b <- S[[k2]]
  if (!(struct_ok(a, ce) && struct_ok(b, ce) && paired(a, b))) return(NA_real_)
  a$mse / b$mse
}
cases <- unique(vapply(R, `[[`, "", "case"))
CELLS_A <- c("S_n1000_s1", "S_n4000_s1", "VS_n1000_s1", "VS_n4000_s1")   # SF-12: the four named, pre-registered Block A cells
cat(sprintf("== Lead SF reading: prototype %s; comparator %s (gating); secondary %s (reported). sigma fixed at sigma_or(n) in every arm.\n",
            PROTO, COMP, paste(SECOND, collapse = ", ")))
cat("== Ratios are computed only for complete, validly paired arms (expected chains, seeds, starts, sigma; finite summaries). NA = unavailable.\n")
cat("== Block A (data seed 1, 4 chains per arm): pre-registered rule\n")
verdA <- c()
for (cc in CELLS_A) {
  cat(sprintf("\n== %s\n", cc)); kG <- paste(cc, COMP); kP <- paste(cc, PROTO)
  for (k in paste(cc, c(PROTO, COMP, SECOND))) if (k %in% names(S)) { show_arm(sub(".* ", "", k), S[[k]]); show_extra(S[[k]]) }
  if (!all(c(kG, kP) %in% names(S))) { cat("  (incomplete pair)\n"); verdA[cc] <- "FAIL"; next }
  g <- S[[kG]]; p <- S[[kP]]
  j <- c(`1 MSE<=1.05xG` = p$mse <= MSE_TOL * g$mse, `2 R-hat<=1.01` = mix_checks(p)[["R-hat"]], `3 ESS>=400` = mix_checks(p)[["ESS"]],
         `4 sanity` = p$n_ch == N_CHAIN_A && g$n_ch == N_CHAIN_A && struct_ok(p, 0:3) && struct_ok(g, 0:3) && paired(p, g))
  j[is.na(j)] <- FALSE
  health <- is.finite(max_rhat(g)) && max_rhat(g) <= RHAT_COMP_HEALTH
  cat(sprintf("  MSE ratio %s/G %.3f | %s/P2 %.3f%s\n", PROTO, ratio(kP, kG), PROTO, ratio(kP, paste(cc, "P2")),
              if (grepl("^S_", cc)) sprintf(" | %s/G5 %.3f", PROTO, ratio(kP, paste(cc, "G5"))) else ""))
  cat(sprintf("  soft-floor observable: share of %s lambda draws below ell_n per chain %s\n", PROTO, fmt(p$below)))
  if (identical(PROTO, "RP")) cat(sprintf("  RP: knee 2 ell_n %.5g | a_n %.5g | alpha %g | share of lambda draws below the knee per chain %s\n",
                                          p$knee[1], p$rp_an, p$rp_alpha, fmt(p$below_knee)))
  cat(sprintf("  %s checks: %s\n", PROTO, paste(sprintf("%s %s", names(j), ifelse(j, "ok", "FAIL")), collapse = " | ")))
  for (k in paste(cc, c(COMP, SECOND))) if (k %in% names(S)) {
    m <- mix_checks(S[[k]]); cat(sprintf("  %-3s (no verdict): %s | max split-R-hat %.4f | paired with %s %s\n", sub(".* ", "", k),
      paste(sprintf("%s %s", names(m), ifelse(m %in% TRUE, "ok", "FAIL")), collapse = " | "), max_rhat(S[[k]]), PROTO,
      if (struct_ok(S[[k]], 0:3) && paired(p, S[[k]])) "yes" else "NO")) }
  v <- if (!all(j)) "FAIL" else if (!health) "INCONCLUSIVE (G max split-R-hat > 1.05)" else "PASS"
  cat(sprintf("  CELL VERDICT (%s): %s\n", PROTO, v)); verdA[cc] <- v
}
cat(sprintf("\n== Decision: %s passes %d of %d Block A cells (%d inconclusive) -> %s\n", PROTO, sum(verdA == "PASS"), length(verdA),
  sum(grepl("^INCONCLUSIVE", verdA)),
  if (identical(sort(names(verdA)), sort(CELLS_A)) && all(verdA[CELLS_A] == "PASS")) paste(PROTO, "WORKS WELL at the fixed oracle sigma (SF_SPEC §6)") else
  paste(PROTO, "does NOT meet the pre-registered rule")))
cat("\n== Spread lines (one per cell; no pass/fail)\n")
for (sgl in c("VS", "S")) {
  rr <- vapply(1:3, function(s) ratio(paste(sprintf("%s_n1000_s%d", sgl, s), PROTO), paste(sprintf("%s_n1000_s%d", sgl, s), COMP)), 0)
  r2 <- vapply(1:3, function(s) ratio(paste(sprintf("%s_n1000_s%d", sgl, s), PROTO), paste(sprintf("%s_n1000_s%d", sgl, s), "P2")), 0)
  cat(sprintf("  %-2s n1000 | %s/G by data seed 1/2/3: %.3f / %.3f / %.3f | min %.3f max %.3f geometric mean %.3f | %s/P2: %.3f / %.3f / %.3f\n",
    sgl, PROTO, rr[1], rr[2], rr[3], min(rr, na.rm = TRUE), max(rr, na.rm = TRUE), exp(mean(log(rr), na.rm = TRUE)), PROTO, r2[1], r2[2], r2[3]))
  if (sgl == "S") { r5 <- vapply(1:3, function(s) ratio(paste(sprintf("S_n1000_s%d", s), PROTO), paste(sprintf("S_n1000_s%d", s), "G5")), 0)
    cat(sprintf("  S  n1000 | %s/G5 by data seed 1/2/3: %.3f / %.3f / %.3f\n", PROTO, r5[1], r5[2], r5[3])) }
  kP <- paste(sprintf("%s_n4000_s1", sgl), PROTO); kG <- paste(sprintf("%s_n4000_s1", sgl), COMP)
  if (is.finite(ratio(kP, kG))) {
    cm <- S[[kP]]$chains
    pr <- S[[kP]]$mse_ch / S[[kG]]$mse_ch
    cat(sprintf("  %-2s n4000 | %s/G per paired chain %s: %s | min %.3f max %.3f [across chains only, one data set]\n",
      sgl, PROTO, paste(cm, collapse = "/"), fmt(pr, 4), min(pr), max(pr)))
  } else cat(sprintf("  %-2s n4000 | (pair incomplete or invalid)\n", sgl))
}
cat("\n== Block B (data seeds 2, 3; n = 1000; chains 0-1): per-arm MSE and R-hat (no pass/fail)\n")
for (cc in sort(cases[!grepl("_s1$", cases)])) for (a in c(PROTO, COMP, SECOND)) { k <- paste(cc, a)
  if (k %in% names(S)) cat(sprintf("  %-14s %-3s chains %d | MSE pooled %.4g | max split-R-hat %.4f | q %s | lambda~ %.4g | below ell_n %s | core-h %.3f\n",
    cc, a, S[[k]]$n_ch, S[[k]]$mse, max_rhat(S[[k]]), paste(S[[k]]$q, collapse = "/"), S[[k]]$lam, fmt(S[[k]]$below), sum(S[[k]]$coreh)))
  if (a == "RP" && k %in% names(S)) cat(sprintf("  %-14s RP  below the knee %s\n", cc, fmt(S[[k]]$below_knee))) }
cat("\n== Core-h\n")
arms_all <- vapply(R, `[[`, "", "arm"); ch_all <- vapply(R, `[[`, 0, "coreh")
for (a in sort(unique(arms_all))) cat(sprintf("  arm %-3s %3d files %.3f core-h%s\n", a, sum(arms_all == a), sum(ch_all[arms_all == a]),
                                               if (a == PROTO) "" else " (comparator: lead SF-G's files; NA = not in this CPU_CSV)"))
if ("job" %in% names(cpu)) { jj <- cpu$job[match(vapply(fs, basename, ""), cpu$file)]
  for (jb in sort(unique(jj))) cat(sprintf("  job %s %3d files %.3f core-h\n", jb, sum(jj %in% jb), sum(ch_all[jj %in% jb]))) }
cat(sprintf("  total %s %.3f core-h over %d result files\n", PROTO, sum(ch_all[arms_all == PROTO]), sum(arms_all == PROTO)))
