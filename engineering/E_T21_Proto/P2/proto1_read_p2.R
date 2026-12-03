# E-T21-2 prototype-1 reading (PROTOTYPE1_SPEC.md §5, rule frozen by HQ 12-03). Post-processing only, base R.
# P2-lead copy of engineering/E_T21_Audit/proto1/proto1_read.R. The rule and every constant are unchanged. The one addition
# (alignment register, optional item 5) asserts that, within each case, G (and G5) and P2 share the truth vector and the chain seeds (paired).
# Reported-only additions (HQ 12-03, P8; register pass 2): the secondary comparator G5 = Gamma(1, 5e-4) (S cells), and one spread line per
# Block A cell: n = 1000, ratio P2 / cmp for seeds 1 (Block A pooled), 2 and 3 (Block B pooled), their mean and range; n = 4000, the
# per-chain ratio range (paired chains; chain spread only, no seed spread). The spread format follows P3/proto_p3_read.R. The frozen
# verdict stays on G = Gamma(1, 1e-3), Block A seed 1.
# Usage: Rscript --vanilla proto1_read_p2.R RES_DIR CPU_CSV [G5_DIR]
#   RES_DIR holds the proto1_run.R result files (*.rds, any depth); G5_DIR (optional) the proto1g5_run.R files (G5_*.rds); CPU_CSV has
#   columns file,coreh (Slurm TotalCPU core-h per result file, file = basename of the .rds).
# Block A (data seed 1, 4 chains): P2 passes a cell iff
#   (1) MSE(P2) <= 1.05 MSE(G), MSE of the posterior mean pooled over the chains;
#   (2) split-R-hat <= 1.01 for U = ||D theta||_1, loglik, lambda, sigma and the max over the 41 traced theta indices;
#   (3) pooled ESS (sum over chains) >= 400 for U, loglik, lambda and the theta 5th percentile (per-coordinate ESS summed over chains);
#   (4) sanity: 4 chains present, every summary finite. Floor share is reported, not judged.
# P2 "works well" iff it passes all four Block A cells. The same R-hat and ESS checks are printed for G (no verdict).
# Block B (seeds 2, 3 at n = 1000, 2 chains) and seed 1 from Block A: per-seed MSE ratio P2 / G, no pass/fail.
# Implementation fixes, Astra-H review (ALIGNMENT_REVIEW_ASTRA.md, a42a2a8; ED head 12-03, mandatory; the rule is unchanged):
#   H07 exact roster: every expected (case, arm) set is present, with chain ids exactly 0-3 (Block A) or 0-1 (Block B), once each, and
#       chain seeds 30001 + 10 cell + 1e5 chain; G5 sets are expected on the S cases when G5_DIR is given. Anything else stops the read.
#   H08 check 4 also requires, for every P2 chain, a finite positive floor and a floor share in [0, 1].
#   H09 check 4 gates on the comparator only through a present, complete G set with a finite positive MSE; non-finite G mixing
#       diagnostics are printed as a flag and do not veto P2.
#   H10 coverage and width are labelled chain-average (exploratory): they average the per-chain intervals, not a pooled interval.
#   H11 ESS per core-hour printed for U, loglik, lambda, sigma, theta median and theta p05.
#   H01 scan (reported only): max |theta| over the 41 traced indices and all retained draws, max |posterior mean|, and max/median of
#       U = ||D theta||_1 over the retained draws (U covers all n coordinates), per cell and arm; and (CW Fable §7, sharper) the largest
#       one-sweep fall of the working log-likelihood per chain, next to each chain's loglik median (a chain apart from its cell shows there).
MSE_TOL <- 1.05; RHAT_MAX <- 1.01; ESS_MIN <- 400; N_CHAIN_A <- 4L
CELLS <- c(VS_n1000_s1 = 1L, VS_n4000_s1 = 2L, S_n1000_s1 = 3L, S_n4000_s1 = 4L,      # proto1_tasks() cell numbers
           VS_n1000_s2 = 5L, VS_n1000_s3 = 6L, S_n1000_s2 = 7L, S_n1000_s3 = 8L)
args <- commandArgs(TRUE); stopifnot(length(args) %in% 2:3)
dir <- args[1]; cpu <- read.csv(args[2], stringsAsFactors = FALSE)
rhat <- function(chs) {                  # BDA3 split-R-hat over a list of chains (each split in half)
  hs <- unlist(lapply(chs, function(x) { h <- length(x) %/% 2L; list(x[seq_len(h)], x[h + seq_len(h)]) }), recursive = FALSE)
  n <- length(hs[[1]]); W <- mean(vapply(hs, var, 0)); B <- n * var(vapply(hs, mean, 0))
  if (!is.finite(W) || W == 0) return(NA_real_); sqrt(((n - 1) / n * W + B / n) / W)
}
fs <- list.files(dir, pattern = "[.]rds$", recursive = TRUE, full.names = TRUE)
if (length(args) == 3L) fs <- c(fs, list.files(args[3], pattern = "^G5_.*[.]rds$", recursive = TRUE, full.names = TRUE))
stopifnot(length(fs) > 0L, !anyDuplicated(basename(fs)))
R <- lapply(fs, function(f) {
  r <- readRDS(f); ch <- cpu$coreh[cpu$file == basename(f)]
  if (length(ch) != 1L) stop("no core-h for ", basename(f)); r$coreh <- ch; r })
key <- vapply(R, function(r) paste(r$case, r$arm), "")
grp <- split(R, key)
# H07: exact roster (expected keys, chain ids once each, expected chain seeds); stop on anything incomplete, extra or mispaired
expect <- unlist(lapply(names(CELLS), function(cc) paste(cc, c("G", "P2", if (length(args) == 3L && startsWith(cc, "S_")) "G5"))))
extra <- setdiff(names(grp), expect); missing <- setdiff(expect, names(grp))
if (length(extra) || length(missing)) stop("roster: unexpected sets [", paste(extra, collapse = ", "), "] missing sets [", paste(missing, collapse = ", "), "]")
for (k in names(grp)) {
  cc <- sub(" .*", "", k); want <- if (endsWith(cc, "_s1")) 0:3 else 0:1
  chn <- vapply(grp[[k]], function(r) as.integer(r$chain), 0L); sds <- vapply(grp[[k]], function(r) as.integer(r$chain_seed), 0L)
  if (!identical(sort(chn), want)) stop("roster: ", k, " has chains ", paste(sort(chn), collapse = ","), ", expected ", paste(want, collapse = ","))
  if (!identical(sds[order(chn)], 30001L + 10L * CELLS[[cc]] + 100000L * want)) stop("roster: ", k, " chain seeds not as specified (not paired)")
}
cat(sprintf("roster ok: %d sets, %d files; chain ids and seeds exactly as specified\n", length(grp), length(R)))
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
       rss = getv("peak_rss_mb"), secs = getv("seconds"),
       th_max = max(vapply(g, function(r) max(abs(r$theta_trace)), 0)), est_max = max(vapply(g, function(r) max(abs(r$est)), 0)),
       truth_max = max(abs(truth)), U_max = max(unlist(lapply(g, `[[`, "SD_post"))), U_med = median(unlist(lapply(g, `[[`, "SD_post"))),
       llfall = vapply(g, function(r) max(-diff(r$loglik_post)), 0), llmed = vapply(g, function(r) median(r$loglik_post), 0))
}
S <- lapply(grp, arm_stats)
for (cc in unique(vapply(R, `[[`, "", "case"))) for (cmp in c("G", "G5")) {   # pairing check across arms (P2 copy only)
  rG <- Filter(function(r) r$case == cc && r$arm == cmp, R); rP <- Filter(function(r) r$case == cc && r$arm == "P2", R)
  if (length(rG) == 0L || length(rP) == 0L) next
  stopifnot(identical(rG[[1]]$truth, rP[[1]]$truth))
  sd_G <- setNames(vapply(rG, function(r) as.integer(r$chain_seed), 0L), vapply(rG, `[[`, 0L, "chain"))
  sd_P <- setNames(vapply(rP, function(r) as.integer(r$chain_seed), 0L), vapply(rP, `[[`, 0L, "chain"))
  both <- intersect(names(sd_G), names(sd_P)); stopifnot(length(both) > 0L, identical(sd_G[both], sd_P[both]))
  cat(sprintf("pairing ok: %s %s vs P2 (truth identical; chain seeds %s)\n", cc, cmp, paste(sd_G[both], collapse = "/")))
}
fmt <- function(x, d = 3) paste(formatC(x, digits = d, format = "g"), collapse = "/")
show_arm <- function(lab, s) { h <- sum(s$coreh); cat(sprintf(paste0(
  "  %-3s chains %d | core-h %s (sum %.3f) | MSE pooled %.4g (chains %s) | cov %.3f width %.3g [chain-average (exploratory)]\n",
  "      split-R-hat U %.4f loglik %.4f lambda %.4f sigma %.4f theta max %.4f (index %d)\n",
  "      pooled ESS U %.0f loglik %.0f lambda %.0f sigma %.0f theta med %.0f p05 %.0f\n",
  "      ESS/core-h U %.0f loglik %.0f lambda %.0f sigma %.0f theta med %.0f p05 %.0f\n",
  "      q %s | lambda~burn %s | sigma~burn %s | lambda~ %.4g | floor %s share %s | acc %s | delta %s | sigma guard %s | peak RSS MB %s\n",
  "      H01 scan: max |theta| traced %.4g | max |post. mean| %.4g (max |truth| %.4g) | U max %.4g median %.4g (max/median %.3f)\n",
  "      H01 scan: largest one-sweep loglik fall per chain %s nats | loglik median per chain %s\n"),
  lab, s$n_ch, fmt(s$coreh), h, s$mse, fmt(s$mse_ch, 4), s$cov, s$width,
  s$rU, s$rLL, s$rL, s$rS, s$rTh, s$rTh_at,
  s$eU, s$eLL, s$eL, s$eS, s$eTm, s$eTp,
  s$eU / h, s$eLL / h, s$eL / h, s$eS / h, s$eTm / h, s$eTp / h,
  paste(s$q, collapse = "/"), fmt(s$lamt), fmt(s$sigt), s$lam, if (is.na(s$floor)) "NA" else format(s$floor, digits = 4),
  fmt(s$fshare), fmt(s$acc), fmt(s$delta), paste(s$guard, collapse = "/"), fmt(s$rss, 4),
  s$th_max, s$est_max, s$truth_max, s$U_max, s$U_med, s$U_max / s$U_med, fmt(s$llfall, 4), fmt(s$llmed, 7))) }
mix_checks <- function(s) c(`R-hat` = all(c(s$rU, s$rLL, s$rL, s$rS, s$rTh) <= RHAT_MAX),
                            `ESS` = all(c(s$eU, s$eLL, s$eL, s$eTp) >= ESS_MIN))
FIN <- c("mse", "rU", "rLL", "rL", "rS", "rTh", "eU", "eLL", "eL", "eS", "eTp")
finite_ok <- function(s) all(is.finite(unlist(s[FIN])))
floor_ok <- function(s) is.finite(s$floor) && s$floor > 0 && all(is.finite(s$fshare) & s$fshare >= 0 & s$fshare <= 1)   # H08 (P2 chains)
cmp_ok <- function(s) s$n_ch == N_CHAIN_A && is.finite(s$mse) && s$mse > 0                                            # H09 (comparator)
cases <- unique(vapply(R, `[[`, "", "case"))
spread_line <- function(cc, cmp) {        # HQ 12-03 spread line, P2 / cmp; reported, not judged (pairing asserted above)
  tag <- if (cmp == "G") "" else " [secondary comparator, reported, not gating]"
  if (grepl("_n1000_", cc)) {
    rr <- vapply(1:3, function(sd) { c2 <- sub("_s1$", sprintf("_s%d", sd), cc); k1 <- paste(c2, cmp); k2 <- paste(c2, "P2")
      if (!all(c(k1, k2) %in% names(S))) NA_real_ else S[[k2]]$mse / S[[k1]]$mse }, 0)
    rg <- if (any(is.finite(rr))) range(rr, na.rm = TRUE) else c(NA_real_, NA_real_)
    cat(sprintf("  spread P2/%s: seed 1 %.3f | seed 2 %.3f | seed 3 %.3f | mean %.3f | range %.3f-%.3f%s\n", cmp, rr[1], rr[2], rr[3],
                mean(rr, na.rm = TRUE), rg[1], rg[2], tag))
  } else {
    k1 <- paste(cc, cmp); k2 <- paste(cc, "P2")
    if (!all(c(k1, k2) %in% names(S))) { cat(sprintf("  spread P2/%s: (%s missing)%s\n", cmp, cmp, tag)); return(invisible()) }
    a <- S[[k1]]; p <- S[[k2]]; ch <- intersect(a$chains, p$chains)
    rc <- p$mse_ch[match(ch, p$chains)] / a$mse_ch[match(ch, a$chains)]
    cat(sprintf("  spread P2/%s: pooled %.3f | per-chain (chains %s) %s | range %.3f-%.3f (chain spread only; no seed spread)%s\n", cmp,
                p$mse / a$mse, paste(ch, collapse = "/"), fmt(rc, 4), min(rc), max(rc), tag))
  }
}
cat("== Block A (data seed 1, 4 chains per arm): pre-registered rule\n")
verdA <- c()
for (cc in sort(cases[grepl("_s1$", cases)])) {
  cat(sprintf("\n== %s\n", cc)); kG <- paste(cc, "G"); kP <- paste(cc, "P2")
  for (k in c(kG, paste(cc, "G5"), kP)) if (k %in% names(S)) show_arm(sub(".* ", "", k), S[[k]])   # G5: S cells, reported only
  if (!all(c(kG, kP) %in% names(S))) { cat("  (incomplete pair)\n"); verdA[cc] <- FALSE; next }
  g <- S[[kG]]; p <- S[[kP]]
  j <- c(`1 MSE<=1.05xG` = p$mse <= MSE_TOL * g$mse, `2 R-hat<=1.01` = mix_checks(p)[["R-hat"]], `3 ESS>=400` = mix_checks(p)[["ESS"]],
         `4 sanity` = p$n_ch == N_CHAIN_A && finite_ok(p) && floor_ok(p) && cmp_ok(g))
  j[is.na(j)] <- FALSE
  cat(sprintf("  MSE ratio P2/G %.3f\n", p$mse / g$mse))
  cat("  P2 checks:", paste(sprintf("%s %s", names(j), ifelse(j, "ok", "FAIL")), collapse = " | "), "\n")
  mg <- mix_checks(g); cat("  G  (no verdict):", paste(sprintf("%s %s", names(mg), ifelse(mg %in% TRUE, "ok", "FAIL")), collapse = " | "), "\n")
  nfG <- FIN[!is.finite(unlist(g[FIN]))]
  if (length(nfG)) cat("  G  FLAG (descriptive, does not veto P2): non-finite", paste(nfG, collapse = ", "), "\n")
  cat(sprintf("  CELL VERDICT (P2): %s\n", if (all(j)) "PASS" else "FAIL")); verdA[cc] <- all(j)
  for (cmp in c("G", if (startsWith(cc, "S_")) "G5")) spread_line(cc, cmp)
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
arms <- vapply(R, `[[`, "", "arm"); chs <- vapply(R, `[[`, 0, "coreh")
for (a in unique(arms)) cat(sprintf("%s== Core-h (%s): total %.3f over %d result files\n", if (a == unique(arms)[1]) "\n" else "", a,
                                    sum(chs[arms == a]), sum(arms == a)))
cat(sprintf("== Core-h: total %.3f over %d result files\n", sum(chs), length(R)))
