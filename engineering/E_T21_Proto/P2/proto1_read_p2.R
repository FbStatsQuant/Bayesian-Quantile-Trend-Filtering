# E-T21-2 prototype-1 reading (PROTOTYPE1_SPEC.md §5, rule frozen by HQ 12-03). Post-processing only, base R.
# P2-lead copy of engineering/E_T21_Audit/proto1/proto1_read.R. The rule and every constant are unchanged. The one addition
# (alignment register, optional item 5) asserts that, within each case, G and P2 share the truth vector and the chain seeds (paired).
# Usage: Rscript --vanilla proto1_read_p2.R RES_DIR CPU_CSV
#   RES_DIR holds the proto1_run.R result files (*.rds, any depth); CPU_CSV has columns file,coreh (Slurm TotalCPU core-h per result
#   file, file = basename of the .rds).
# Block A (data seed 1, 4 chains): P2 passes a cell iff
#   (1) MSE(P2) <= 1.05 MSE(G), MSE of the posterior mean pooled over the chains;
#   (2) split-R-hat <= 1.01 for U = ||D theta||_1, loglik, lambda, sigma and the max over the 41 traced theta indices;
#   (3) pooled ESS (sum over chains) >= 400 for U, loglik, lambda and the theta 5th percentile (per-coordinate ESS summed over chains);
#   (4) sanity: 4 chains present, every summary finite. Floor share is reported, not judged.
# P2 "works well" iff it passes all four Block A cells. The same R-hat and ESS checks are printed for G (no verdict).
# Block B (seeds 2, 3 at n = 1000, 2 chains) and seed 1 from Block A: per-seed MSE ratio P2 / G, no pass/fail.
MSE_TOL <- 1.05; RHAT_MAX <- 1.01; ESS_MIN <- 400; N_CHAIN_A <- 4L
args <- commandArgs(TRUE); stopifnot(length(args) == 2L)
dir <- args[1]; cpu <- read.csv(args[2], stringsAsFactors = FALSE)
rhat <- function(chs) {                  # BDA3 split-R-hat over a list of chains (each split in half)
  hs <- unlist(lapply(chs, function(x) { h <- length(x) %/% 2L; list(x[seq_len(h)], x[h + seq_len(h)]) }), recursive = FALSE)
  n <- length(hs[[1]]); W <- mean(vapply(hs, var, 0)); B <- n * var(vapply(hs, mean, 0))
  if (!is.finite(W) || W == 0) return(NA_real_); sqrt(((n - 1) / n * W + B / n) / W)
}
fs <- list.files(dir, pattern = "[.]rds$", recursive = TRUE, full.names = TRUE)
stopifnot(length(fs) > 0L)
R <- lapply(fs, function(f) {
  r <- readRDS(f); ch <- cpu$coreh[cpu$file == basename(f)]
  if (length(ch) != 1L) stop("no core-h for ", basename(f)); r$coreh <- ch; r })
key <- vapply(R, function(r) paste(r$case, r$arm), "")
grp <- split(R, key)
arm_stats <- function(g) {
  g <- g[order(vapply(g, `[[`, 0L, "chain"))]
  ch <- vapply(g, `[[`, 0, "coreh"); getv <- function(f) vapply(g, function(r) as.numeric(r[[f]]), 0)
  est <- Reduce(`+`, lapply(g, `[[`, "est")) / length(g); truth <- g[[1]]$truth
  stopifnot(all(vapply(g, function(r) identical(r$truth, truth), NA)))           # same data in every chain
  tr <- g[[1]]$theta_idx; stopifnot(all(vapply(g, function(r) identical(r$theta_idx, tr), NA)))
  rth <- vapply(seq_along(tr), function(j) rhat(lapply(g, function(r) r$theta_trace[, j])), 0)
  essT <- Reduce(`+`, lapply(g, `[[`, "ess_theta"))
  list(n_ch = length(g), chains = vapply(g, `[[`, 0L, "chain"), coreh = ch,
       mse = mean((est - truth)^2), mse_ch = getv("mse"), cov = mean(getv("coverage")), width = mean(getv("band_width")),
       eU = sum(getv("ess_SD_full")), eLL = sum(getv("ess_loglik_full")), eL = sum(getv("ess_lambda_full")), eS = sum(getv("ess_sigma_full")),
       eTm = median(essT), eTp = unname(quantile(essT, .05)),
       rU = rhat(lapply(g, `[[`, "SD_post")), rLL = rhat(lapply(g, `[[`, "loglik_post")), rL = rhat(lapply(g, `[[`, "lambda_post")),
       rS = rhat(lapply(g, `[[`, "sigma_post")), rTh = max(rth), rTh_at = tr[which.max(rth)],
       q = getv("line_q"), lamt = getv("line_lambda_tilde"), sigt = getv("line_sigma_tilde"), lam = median(unlist(lapply(g, `[[`, "lambda_post"))),
       floor = g[[1]]$floor, fshare = getv("floor_share"), acc = getv("acc_post"), delta = getv("delta_final"), guard = getv("n_sigma_guard"),
       rss = getv("peak_rss_mb"), secs = getv("seconds"))
}
S <- lapply(grp, arm_stats)
for (cc in unique(vapply(R, `[[`, "", "case"))) {          # pairing check across arms (P2 copy only)
  rG <- Filter(function(r) r$case == cc && r$arm == "G", R); rP <- Filter(function(r) r$case == cc && r$arm == "P2", R)
  if (length(rG) == 0L || length(rP) == 0L) next
  stopifnot(identical(rG[[1]]$truth, rP[[1]]$truth))
  sd_G <- setNames(vapply(rG, `[[`, 0L, "chain_seed"), vapply(rG, `[[`, 0L, "chain"))
  sd_P <- setNames(vapply(rP, `[[`, 0L, "chain_seed"), vapply(rP, `[[`, 0L, "chain"))
  both <- intersect(names(sd_G), names(sd_P)); stopifnot(identical(sd_G[both], sd_P[both]))
  cat(sprintf("pairing ok: %s (truth identical; chain seeds %s)\n", cc, paste(sd_G[both], collapse = "/")))
}
fmt <- function(x, d = 3) paste(formatC(x, digits = d, format = "g"), collapse = "/")
show_arm <- function(lab, s) cat(sprintf(paste0(
  "  %-3s chains %d | core-h %s (sum %.3f) | MSE pooled %.4g (chains %s) | cov %.3f width %.3g [exploratory]\n",
  "      split-R-hat U %.4f loglik %.4f lambda %.4f sigma %.4f theta max %.4f (index %d)\n",
  "      pooled ESS U %.0f loglik %.0f lambda %.0f sigma %.0f theta med %.0f p05 %.0f | theta p05 ESS/core-h %.0f\n",
  "      q %s | lambda~burn %s | sigma~burn %s | lambda~ %.4g | floor %s share %s | acc %s | delta %s | sigma guard %s | peak RSS MB %s\n"),
  lab, s$n_ch, fmt(s$coreh), sum(s$coreh), s$mse, fmt(s$mse_ch, 4), s$cov, s$width,
  s$rU, s$rLL, s$rL, s$rS, s$rTh, s$rTh_at,
  s$eU, s$eLL, s$eL, s$eS, s$eTm, s$eTp, s$eTp / sum(s$coreh),
  paste(s$q, collapse = "/"), fmt(s$lamt), fmt(s$sigt), s$lam, if (is.na(s$floor)) "NA" else format(s$floor, digits = 4),
  fmt(s$fshare), fmt(s$acc), fmt(s$delta), paste(s$guard, collapse = "/"), fmt(s$rss, 4)))
mix_checks <- function(s) c(`R-hat` = all(c(s$rU, s$rLL, s$rL, s$rS, s$rTh) <= RHAT_MAX),
                            `ESS` = all(c(s$eU, s$eLL, s$eL, s$eTp) >= ESS_MIN))
finite_ok <- function(s) all(is.finite(unlist(s[c("mse", "rU", "rLL", "rL", "rS", "rTh", "eU", "eLL", "eL", "eS", "eTp")])))
cases <- unique(vapply(R, `[[`, "", "case"))
cat("== Block A (data seed 1, 4 chains per arm): pre-registered rule\n")
verdA <- c()
for (cc in sort(cases[grepl("_s1$", cases)])) {
  cat(sprintf("\n== %s\n", cc)); kG <- paste(cc, "G"); kP <- paste(cc, "P2")
  for (k in c(kG, kP)) if (k %in% names(S)) show_arm(sub(".* ", "", k), S[[k]])
  if (!all(c(kG, kP) %in% names(S))) { cat("  (incomplete pair)\n"); verdA[cc] <- FALSE; next }
  g <- S[[kG]]; p <- S[[kP]]
  j <- c(`1 MSE<=1.05xG` = p$mse <= MSE_TOL * g$mse, `2 R-hat<=1.01` = mix_checks(p)[["R-hat"]], `3 ESS>=400` = mix_checks(p)[["ESS"]],
         `4 sanity` = p$n_ch == N_CHAIN_A && g$n_ch == N_CHAIN_A && finite_ok(p) && finite_ok(g))
  j[is.na(j)] <- FALSE
  cat(sprintf("  MSE ratio P2/G %.3f\n", p$mse / g$mse))
  cat("  P2 checks:", paste(sprintf("%s %s", names(j), ifelse(j, "ok", "FAIL")), collapse = " | "), "\n")
  mg <- mix_checks(g); cat("  G  (no verdict):", paste(sprintf("%s %s", names(mg), ifelse(mg %in% TRUE, "ok", "FAIL")), collapse = " | "), "\n")
  cat(sprintf("  CELL VERDICT (P2): %s\n", if (all(j)) "PASS" else "FAIL")); verdA[cc] <- all(j)
}
cat(sprintf("\n== Decision: P2 passes %d of %d Block A cells -> %s\n", sum(verdA), length(verdA),
  if (length(verdA) == 4L && all(verdA)) "P2 WORKS WELL (PLAN_FINAL §3)" else "P2 does NOT meet the pre-registered rule"))
cat("\n== Block B with seed 1 (n = 1000): MSE ratio P2 / G per data seed (no pass/fail)\n")
for (sgl in c("VS", "S")) {
  rr <- vapply(1:3, function(s) { cc <- sprintf("%s_n1000_s%d", sgl, s); kG <- paste(cc, "G"); kP <- paste(cc, "P2")
    if (all(c(kG, kP) %in% names(S))) S[[kP]]$mse / S[[kG]]$mse else NA_real_ }, 0)
  ms <- vapply(1:3, function(s) { cc <- sprintf("%s_n1000_s%d", sgl, s)
    sprintf("G %s P2 %s", if (paste(cc, "G") %in% names(S)) format(S[[paste(cc, "G")]]$mse, digits = 4) else "NA",
            if (paste(cc, "P2") %in% names(S)) format(S[[paste(cc, "P2")]]$mse, digits = 4) else "NA") }, "")
  cat(sprintf("  %-2s | seed 1 %.3f (%s) | seed 2 %.3f (%s) | seed 3 %.3f (%s) | geometric mean %.3f\n", sgl,
    rr[1], ms[1], rr[2], ms[2], rr[3], ms[3], exp(mean(log(rr), na.rm = TRUE))))
}
cat(sprintf("\n== Core-h: total %.3f over %d result files\n", sum(vapply(R, `[[`, 0, "coreh")), length(R)))
