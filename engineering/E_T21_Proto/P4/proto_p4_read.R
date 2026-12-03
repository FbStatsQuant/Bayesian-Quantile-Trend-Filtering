# E-T21 P4 lead: prototype reading for P4 against the shared G arm. Post-processing only, base R.
# Derived from engineering/E_T21_Audit/proto1/proto1_read.R; the pre-registered rule (PROTOTYPE1_SPEC.md §5, frozen by HQ 12-03) is
# unchanged. The tested arm and the comparison arm are parameters, and they are read from separate folders (the G arm is the P2 lead's,
# read-only).
# Usage: Rscript --vanilla proto_p4_read.R ARM_DIR COMP_DIR CPU_CSV [ARM] [COMP] [COMP2]
#   ARM_DIR   holds the proto_p4_run.R result files of the tested arm (ARM_*.rds, any depth); ARM defaults to "P4".
#   COMP_DIR  holds the comparison arm's result files (COMP_*.rds, any depth; only files named COMP_*.rds are read); COMP defaults to "G".
#   COMP2     a secondary comparison arm in COMP_DIR (COMP2_*.rds; default "G5" = Gamma(1, 5e-4), HQ 12-03). Reported, never judged;
#             absent files are fine.
#   CPU_CSV   columns file,coreh (Slurm TotalCPU core-h per result file, file = basename of the .rds). Required for every ARM file;
#             a COMP file without a row gets core-h NA (shown, never judged).
# Block A (data seed 1, 4 chains): ARM passes a cell iff
#   (1) MSE(ARM) <= 1.05 MSE(COMP), MSE of the posterior mean pooled over the chains;
#   (2) split-R-hat <= 1.01 for U = ||D theta||_1, loglik, lambda, sigma and the max over the 41 traced theta indices;
#   (3) pooled ESS (sum over chains) >= 400 for U, loglik, lambda and the theta 5th percentile (per-coordinate ESS summed over chains);
#   (4) sanity: 4 chains present in both arms, every summary finite. Floor share is reported, not judged.
# ARM "works well" iff it passes all four Block A cells. The same R-hat and ESS checks are printed for COMP (no verdict).
# Block B (seeds 2, 3 at n = 1000, 2 chains) and seed 1 from Block A: per-seed MSE ratio ARM / COMP, no pass/fail.
# MSE ratio with spread (HQ 12-03 report format), per design: n = 1000, the ratio for data seeds 1, 2 and 3 (seed 1 = Block A pooled over
# 4 chains, seeds 2 and 3 = Block B pooled over 2 chains), their mean and range; n = 4000, the per-chain ratio range of the paired chains
# ("chain spread only; no seed spread"). The same lines against COMP2 where its files exist (S cells). The verdict stays on COMP, seed 1.
# Also shown for the tested arm: the lambda-MH acceptance (lambda_acc) and the median K = n lambda^(-1/3), where present.
MSE_TOL <- 1.05; RHAT_MAX <- 1.01; ESS_MIN <- 400; N_CHAIN_A <- 4L
args <- commandArgs(TRUE); stopifnot(length(args) %in% 3:6)
dir_arm <- args[1]; dir_cmp <- args[2]; cpu <- read.csv(args[3], stringsAsFactors = FALSE)
ARM <- if (length(args) >= 4L) args[4] else "P4"; COMP <- if (length(args) >= 5L) args[5] else "G"
COMP2 <- if (length(args) >= 6L) args[6] else "G5"
stopifnot(ARM != COMP, COMP2 != COMP, COMP2 != ARM)
rhat <- function(chs) {                  # BDA3 split-R-hat over a list of chains (each split in half)
  hs <- unlist(lapply(chs, function(x) { h <- length(x) %/% 2L; list(x[seq_len(h)], x[h + seq_len(h)]) }), recursive = FALSE)
  n <- length(hs[[1]]); W <- mean(vapply(hs, var, 0)); B <- n * var(vapply(hs, mean, 0))
  if (!is.finite(W) || W == 0) return(NA_real_); sqrt(((n - 1) / n * W + B / n) / W)
}
pat <- function(a) paste0("^", a, "_.*[.]rds$")
fa <- list.files(dir_arm, pattern = pat(ARM), recursive = TRUE, full.names = TRUE)
fc <- list.files(dir_cmp, pattern = pat(COMP), recursive = TRUE, full.names = TRUE)
fc2 <- list.files(dir_cmp, pattern = pat(COMP2), recursive = TRUE, full.names = TRUE)
stopifnot(length(fa) > 0L, length(fc) > 0L)
load_one <- function(f, need_cpu) {
  r <- readRDS(f); ch <- cpu$coreh[cpu$file == basename(f)]
  if (length(ch) != 1L) { if (need_cpu) stop("no core-h for ", basename(f)); ch <- NA_real_ }
  r$coreh <- ch; r }
R <- c(lapply(fa, load_one, need_cpu = TRUE), lapply(fc, load_one, need_cpu = FALSE), lapply(fc2, load_one, need_cpu = FALSE))
stopifnot(all(vapply(R, `[[`, "", "arm") %in% c(ARM, COMP, COMP2)))
key <- vapply(R, function(r) paste(r$case, r$arm), "")
stopifnot(!anyDuplicated(paste(key, vapply(R, `[[`, 0L, "chain"))))
grp <- split(R, key)
num_or_na <- function(r, f) if (is.null(r[[f]])) NA_real_ else as.numeric(r[[f]])
arm_stats <- function(g) {
  g <- g[order(vapply(g, `[[`, 0L, "chain"))]
  ch <- vapply(g, `[[`, 0, "coreh"); getv <- function(f) vapply(g, function(r) num_or_na(r, f), 0)
  est <- Reduce(`+`, lapply(g, `[[`, "est")) / length(g); truth <- g[[1]]$truth
  stopifnot(all(vapply(g, function(r) identical(r$truth, truth), NA)))           # same data in every chain
  tr <- g[[1]]$theta_idx; stopifnot(all(vapply(g, function(r) identical(r$theta_idx, tr), NA)))
  rth <- vapply(seq_along(tr), function(j) rhat(lapply(g, function(r) r$theta_trace[, j])), 0)
  essT <- Reduce(`+`, lapply(g, `[[`, "ess_theta"))
  list(n_ch = length(g), chains = vapply(g, `[[`, 0L, "chain"), seeds = vapply(g, `[[`, 0L, "chain_seed"), coreh = ch, truth = truth,
       mse = mean((est - truth)^2), mse_ch = getv("mse"), cov = mean(getv("coverage")), width = mean(getv("band_width")),
       eU = sum(getv("ess_SD_full")), eLL = sum(getv("ess_loglik_full")), eL = sum(getv("ess_lambda_full")), eS = sum(getv("ess_sigma_full")),
       eTm = median(essT), eTp = unname(quantile(essT, .05)),
       rU = rhat(lapply(g, `[[`, "SD_post")), rLL = rhat(lapply(g, `[[`, "loglik_post")), rL = rhat(lapply(g, `[[`, "lambda_post")),
       rS = rhat(lapply(g, `[[`, "sigma_post")), rTh = max(rth), rTh_at = tr[which.max(rth)],
       q = getv("line_q"), lamt = getv("line_lambda_tilde"), sigt = getv("line_sigma_tilde"), lam = median(unlist(lapply(g, `[[`, "lambda_post"))),
       sig = median(unlist(lapply(g, `[[`, "sigma_post"))),
       floor = num_or_na(g[[1]], "floor"), fshare = getv("floor_share"), acc = getv("acc_post"), lacc = getv("lambda_acc"), Kmed = getv("K_median"),
       delta = getv("delta_final"), guard = getv("n_sigma_guard"), rss = getv("peak_rss_mb"), secs = getv("seconds"))
}
S <- lapply(grp, arm_stats)
fmt <- function(x, d = 3) paste(formatC(x, digits = d, format = "g"), collapse = "/")
show_arm <- function(lab, s) cat(sprintf(paste0(
  "  %-3s chains %d | core-h %s (sum %s) | MSE pooled %.4g (chains %s) | cov %.3f width %.3g [exploratory]\n",
  "      split-R-hat U %.4f loglik %.4f lambda %.4f sigma %.4f theta max %.4f (index %d)\n",
  "      pooled ESS U %.0f loglik %.0f lambda %.0f sigma %.0f theta med %.0f p05 %.0f | theta p05 ESS/core-h %s\n",
  "      q %s | lambda~burn %s | sigma~burn %s | lambda~ %.4g | sigma~ %.4g | floor %s share %s | acc %s | lambda-MH acc %s | K~ %s\n",
  "      delta %s | sigma guard %s | peak RSS MB %s\n"),
  lab, s$n_ch, fmt(s$coreh), format(sum(s$coreh), digits = 4), s$mse, fmt(s$mse_ch, 4), s$cov, s$width,
  s$rU, s$rLL, s$rL, s$rS, s$rTh, s$rTh_at,
  s$eU, s$eLL, s$eL, s$eS, s$eTm, s$eTp, format(s$eTp / sum(s$coreh), digits = 4),
  paste(s$q, collapse = "/"), fmt(s$lamt), fmt(s$sigt), s$lam, s$sig, if (is.na(s$floor)) "NA" else format(s$floor, digits = 4),
  fmt(s$fshare), fmt(s$acc), fmt(s$lacc), fmt(s$Kmed),
  fmt(s$delta), paste(s$guard, collapse = "/"), fmt(s$rss, 4)))
mix_checks <- function(s) c(`R-hat` = all(c(s$rU, s$rLL, s$rL, s$rS, s$rTh) <= RHAT_MAX),
                            `ESS` = all(c(s$eU, s$eLL, s$eL, s$eTp) >= ESS_MIN))
finite_ok <- function(s) all(is.finite(unlist(s[c("mse", "rU", "rLL", "rL", "rS", "rTh", "eU", "eLL", "eL", "eS", "eTp")])))
cases <- unique(vapply(R, `[[`, "", "case"))
cat(sprintf("== %s against %s. Block A (data seed 1, 4 chains per arm): pre-registered rule\n", ARM, COMP))
verdA <- c()
for (cc in sort(cases[grepl("_s1$", cases)])) {
  cat(sprintf("\n== %s\n", cc)); kG <- paste(cc, COMP); kP <- paste(cc, ARM)
  for (k in c(kG, paste(cc, COMP2), kP)) if (k %in% names(S)) show_arm(sub(".* ", "", k), S[[k]])
  if (!all(c(kG, kP) %in% names(S))) { cat("  (incomplete pair)\n"); verdA[cc] <- FALSE; next }
  g <- S[[kG]]; p <- S[[kP]]
  stopifnot(identical(g$truth, p$truth))                                           # the same data in both arms
  if (!identical(g$chains, p$chains) || !identical(g$seeds, p$seeds)) cat("  NOTE: chain seeds differ between the arms (not paired)\n")
  j <- c(`1 MSE<=1.05xCOMP` = p$mse <= MSE_TOL * g$mse, `2 R-hat<=1.01` = mix_checks(p)[["R-hat"]], `3 ESS>=400` = mix_checks(p)[["ESS"]],
         `4 sanity` = p$n_ch == N_CHAIN_A && g$n_ch == N_CHAIN_A && finite_ok(p) && finite_ok(g))
  j[is.na(j)] <- FALSE
  cat(sprintf("  MSE ratio %s/%s %.3f\n", ARM, COMP, p$mse / g$mse))
  cat(sprintf("  %s checks:", ARM), paste(sprintf("%s %s", names(j), ifelse(j, "ok", "FAIL")), collapse = " | "), "\n")
  mg <- mix_checks(g); cat(sprintf("  %s (no verdict):", COMP), paste(sprintf("%s %s", names(mg), ifelse(mg %in% TRUE, "ok", "FAIL")), collapse = " | "), "\n")
  cat(sprintf("  CELL VERDICT (%s): %s\n", ARM, if (all(j)) "PASS" else "FAIL")); verdA[cc] <- all(j)
}
cat(sprintf("\n== Decision: %s passes %d of %d Block A cells -> %s\n", ARM, sum(verdA), length(verdA),
  if (length(verdA) == 4L && all(verdA)) sprintf("%s WORKS WELL (PLAN_FINAL §3)", ARM) else sprintf("%s does NOT meet the pre-registered rule", ARM)))
cat(sprintf("\n== Block B with seed 1 (n = 1000): MSE ratio %s / %s per data seed (no pass/fail)\n", ARM, COMP))
for (sgl in c("VS", "S")) {
  rr <- vapply(1:3, function(s) { cc <- sprintf("%s_n1000_s%d", sgl, s); kG <- paste(cc, COMP); kP <- paste(cc, ARM)
    if (all(c(kG, kP) %in% names(S))) S[[kP]]$mse / S[[kG]]$mse else NA_real_ }, 0)
  ms <- vapply(1:3, function(s) { cc <- sprintf("%s_n1000_s%d", sgl, s)
    sprintf("%s %s %s %s", COMP, if (paste(cc, COMP) %in% names(S)) format(S[[paste(cc, COMP)]]$mse, digits = 4) else "NA",
            ARM, if (paste(cc, ARM) %in% names(S)) format(S[[paste(cc, ARM)]]$mse, digits = 4) else "NA") }, "")
  cat(sprintf("  %-2s | seed 1 %.3f (%s) | seed 2 %.3f (%s) | seed 3 %.3f (%s) | geometric mean %.3f\n", sgl,
    rr[1], ms[1], rr[2], ms[2], rr[3], ms[3], exp(mean(log(rr), na.rm = TRUE))))
}
cat("
== MSE ratio with spread (HQ 12-03 format; the verdict above stays on", COMP, "seed 1)
")
spread <- function(sgl, comp) {
  r1 <- vapply(1:3, function(s) { cc <- sprintf("%s_n1000_s%d", sgl, s); kc <- paste(cc, comp); ka <- paste(cc, ARM)
    if (all(c(kc, ka) %in% names(S))) S[[ka]]$mse / S[[kc]]$mse else NA_real_ }, 0)
  if (any(is.finite(r1))) cat(sprintf("  %-2s n1000 %s/%s | seed 1 %s | seed 2 %s | seed 3 %s | mean %s | range %s-%s
", sgl, ARM, comp,
    format(r1[1], digits = 3), format(r1[2], digits = 3), format(r1[3], digits = 3), format(mean(r1, na.rm = TRUE), digits = 3),
    format(min(r1, na.rm = TRUE), digits = 3), format(max(r1, na.rm = TRUE), digits = 3)))
  cc <- sprintf("%s_n4000_s1", sgl); kc <- paste(cc, comp); ka <- paste(cc, ARM)
  if (all(c(kc, ka) %in% names(S))) {
    a <- S[[ka]]; g <- S[[kc]]; ch <- intersect(a$chains, g$chains)
    rr <- a$mse_ch[match(ch, a$chains)] / g$mse_ch[match(ch, g$chains)]
    cat(sprintf("  %-2s n4000 %s/%s | pooled %.3f | per-chain (paired chains %s) %s, range %.3f-%.3f (chain spread only; no seed spread)
", sgl, ARM, comp,
      a$mse / g$mse, paste(ch, collapse = ","), paste(sprintf("%.3f", rr), collapse = "/"), min(rr), max(rr)))
  }
}
for (sgl in c("VS", "S")) for (comp in c(COMP, COMP2)) spread(sgl, comp)
for (a in c(ARM, COMP, COMP2)) {
  ch <- vapply(Filter(function(r) r$arm == a, R), `[[`, 0, "coreh")
  cat(sprintf("\n== Core-h %s: total %s over %d result files (%d without a core-h row)", a, format(sum(ch, na.rm = TRUE), digits = 4),
    length(ch), sum(is.na(ch))))
}
cat("\n")
