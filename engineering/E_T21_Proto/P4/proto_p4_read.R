# E-T21 P4 lead: prototype reading for P4 against the shared G arm. Post-processing only, base R.
# Derived from engineering/E_T21_Audit/proto1/proto1_read.R; the pre-registered rule (PROTOTYPE1_SPEC.md §5, frozen by HQ 12-03) is
# unchanged. Astra-H review (ALIGNMENT_REVIEW_ASTRA.md, a42a2a8) fixes to its IMPLEMENTATION, mandatory before the v1 read:
#   H06 the secondary arm is read from its own folder (P2's out_g5/), and a missing or incomplete secondary cell is reported explicitly;
#   H07 every arm must hold exactly the expected chains, once each, with the expected paired seeds (chain_seed = 30001 + 10 cell +
#       100000 chain); an incomplete or mispaired set of the tested or the comparator arm stops the read; spreads pair chains by roster;
#   H08 every tested-arm chain must carry a valid floor (finite, > 0, equal across chains) and a finite floor share in [0, 1] (check 4);
#   H09 a non-finite comparator MIXING diagnostic is a printed flag, not a veto; only a missing comparator fit (H07) or an unusable
#       comparator MSE fails check 4;
#   H10 coverage and width are labelled "chain-average (exploratory)": they average per-chain interval summaries (not pooled intervals);
#   H11 ESS per core-hour is printed for U, loglik, lambda, sigma, theta median and theta p05 (NA when a comparator has no timing).
# Also: H01 (shared line_core) scan: max |theta| per cell and arm over the 41 full traces, the band endpoints and the posterior mean,
# against max |truth|. Register §6: A4, y identical across arms when the files carry y (v1 files do not); I1, the burn-in / retained
# median lambda ratio when present (v2 runner).
# Usage: Rscript --vanilla proto_p4_read.R ARM_DIR COMP_DIR COMP2_DIR CPU_CSV [ARM] [COMP] [COMP2]
#   ARM_DIR   the tested arm's result files (ARM_*.rds, any depth); ARM defaults to "P4".
#   COMP_DIR  the comparator's result files (COMP_*.rds); COMP defaults to "G" (Gamma(1, 1e-3); the P2 lead's out/, read-only).
#   COMP2_DIR the secondary comparator's files (COMP2_*.rds); COMP2 defaults to "G5" (Gamma(1, 5e-4), HQ 12-03; P2's out_g5/, read-only).
#             Reported, never judged.
#   CPU_CSV   columns file,coreh (Slurm TotalCPU core-h per result file, file = basename). Required for every ARM file; a comparator file
#             without a row gets core-h NA.
# Block A (data seed 1, 4 chains): ARM passes a cell iff
#   (1) MSE(ARM) <= 1.05 MSE(COMP), MSE of the posterior mean pooled over the chains;
#   (2) split-R-hat <= 1.01 for U = ||D theta||_1, loglik, lambda, sigma and the max over the 41 traced theta indices;
#   (3) pooled ESS (sum over chains) >= 400 for U, loglik, lambda and the theta 5th percentile (per-coordinate ESS summed over chains);
#   (4) sanity: the exact roster in both arms (H07; enforced by stopping), every ARM summary finite, valid floor and floor shares (H08),
#       a finite comparator MSE (H09). Floor share is reported, not judged.
# ARM "works well" iff it passes all four Block A cells. The same R-hat and ESS checks are printed for COMP (no verdict).
# MSE ratio with spread (HQ 12-03 format): n = 1000, the ratios for data seeds 1, 2, 3 (seed 1 = Block A pooled over 4 chains, seeds 2, 3 =
# Block B pooled over 2 chains), their mean and range; n = 4000, the per-chain ratio range of the paired chains ("chain spread only; no
# seed spread"). The same lines against COMP2 where its cells are complete. The verdict stays on COMP, seed 1.
MSE_TOL <- 1.05; RHAT_MAX <- 1.01; ESS_MIN <- 400
CELLS <- data.frame(case = c("VS_n1000_s1", "VS_n4000_s1", "S_n1000_s1", "S_n4000_s1", "VS_n1000_s2", "VS_n1000_s3", "S_n1000_s2", "S_n1000_s3"),
                    cell = 1:8, nch = c(4L, 4L, 4L, 4L, 2L, 2L, 2L, 2L), stringsAsFactors = FALSE)   # the proto1 grid's cells
exp_seed <- function(cell, chain) 30001L + 10L * cell + 100000L * chain
args <- commandArgs(TRUE); stopifnot(length(args) %in% 4:7)
dir_arm <- args[1]; dir_cmp <- args[2]; dir_cmp2 <- args[3]; cpu <- read.csv(args[4], stringsAsFactors = FALSE)
ARM <- if (length(args) >= 5L) args[5] else "P4"; COMP <- if (length(args) >= 6L) args[6] else "G"; COMP2 <- if (length(args) >= 7L) args[7] else "G5"
stopifnot(ARM != COMP, COMP2 != COMP, COMP2 != ARM)
rhat <- function(chs) {                  # BDA3 split-R-hat over a list of chains (each split in half)
  hs <- unlist(lapply(chs, function(x) { h <- length(x) %/% 2L; list(x[seq_len(h)], x[h + seq_len(h)]) }), recursive = FALSE)
  n <- length(hs[[1]]); W <- mean(vapply(hs, var, 0)); B <- n * var(vapply(hs, mean, 0))
  if (!is.finite(W) || W == 0) return(NA_real_); sqrt(((n - 1) / n * W + B / n) / W)
}
pat <- function(a) paste0("^", a, "_.*[.]rds$")
fa <- list.files(dir_arm, pattern = pat(ARM), recursive = TRUE, full.names = TRUE)
fc <- list.files(dir_cmp, pattern = pat(COMP), recursive = TRUE, full.names = TRUE)
fc2 <- if (dir.exists(dir_cmp2)) list.files(dir_cmp2, pattern = pat(COMP2), recursive = TRUE, full.names = TRUE) else character(0)
cat(sprintf("== files: %s %d (%s) | %s %d (%s) | %s %d (%s)\n", ARM, length(fa), dir_arm, COMP, length(fc), dir_cmp, COMP2, length(fc2), dir_cmp2))
stopifnot(length(fa) > 0L, length(fc) > 0L, !anyDuplicated(basename(c(fa, fc, fc2))))
load_one <- function(f, need_cpu) {
  r <- readRDS(f); ch <- cpu$coreh[cpu$file == basename(f)]
  if (length(ch) != 1L) { if (need_cpu) stop("no core-h for ", basename(f)); ch <- NA_real_ }
  r$coreh <- ch; r }
R <- c(lapply(fa, load_one, need_cpu = TRUE), lapply(fc, load_one, need_cpu = FALSE), lapply(fc2, load_one, need_cpu = FALSE))
stopifnot(all(vapply(R, `[[`, "", "arm") %in% c(ARM, COMP, COMP2)))
key <- vapply(R, function(r) paste(r$case, r$arm), "")
stopifnot(!anyDuplicated(paste(key, vapply(R, `[[`, 0L, "chain"))))
grp <- split(R, key)

# H07: exact roster per (case, arm): chains 0..nch-1 once each, with the expected paired seeds
roster_ok <- function(g, case) {
  i <- match(case, CELLS$case); if (is.na(i)) return(sprintf("unexpected case %s", case))
  ch <- sort(vapply(g, `[[`, 0L, "chain")); sd_ <- vapply(g, `[[`, 0L, "chain_seed")[order(vapply(g, `[[`, 0L, "chain"))]
  want <- seq_len(CELLS$nch[i]) - 1L
  if (!identical(as.integer(ch), want)) return(sprintf("chains %s, expected %s", paste(ch, collapse = ","), paste(want, collapse = ",")))
  if (!identical(as.integer(sd_), exp_seed(CELLS$cell[i], want))) return(sprintf("chain seeds %s, expected %s", paste(sd_, collapse = ","),
    paste(exp_seed(CELLS$cell[i], want), collapse = ",")))
  "ok" }
for (a in c(ARM, COMP)) for (cc in CELLS$case) {           # tested and comparator arms: every cell, exact roster, or stop
  k <- paste(cc, a); if (!k %in% names(grp)) stop(sprintf("H07: %s has no files for %s", a, cc))
  msg <- roster_ok(grp[[k]], cc); if (msg != "ok") stop(sprintf("H07: %s %s incomplete or mispaired: %s", a, cc, msg)) }
for (k in names(grp)) if (!sub(".* ", "", k) %in% c(ARM, COMP, COMP2) || (sub(".* ", "", k) %in% c(ARM, COMP) && !sub(" .*", "", k) %in% CELLS$case))
  stop(sprintf("H07: unexpected group %s", k))
comp2_use <- c()                                           # secondary arm: complete cells are used; others are reported explicitly
for (cc in CELLS$case[grepl("^S_", CELLS$case)]) {
  k <- paste(cc, COMP2)
  if (!k %in% names(grp)) { cat(sprintf("== %s %s: MISSING (no files in %s); not reported\n", COMP2, cc, dir_cmp2)); next }
  msg <- roster_ok(grp[[k]], cc)
  if (msg != "ok") cat(sprintf("== %s %s: INCOMPLETE or MISPAIRED (%s); not reported\n", COMP2, cc, msg)) else comp2_use <- c(comp2_use, k) }
for (k in names(grp)) if (sub(".* ", "", k) == COMP2 && !k %in% comp2_use && grepl("^VS_", k)) cat(sprintf("== %s %s present; not requested (S only)\n", COMP2, sub(" .*", "", k)))

num_or_na <- function(r, f) if (is.null(r[[f]])) NA_real_ else as.numeric(r[[f]])
arm_stats <- function(g) {
  g <- g[order(vapply(g, `[[`, 0L, "chain"))]
  ch <- vapply(g, `[[`, 0, "coreh"); getv <- function(f) vapply(g, function(r) num_or_na(r, f), 0)
  est <- Reduce(`+`, lapply(g, `[[`, "est")) / length(g); truth <- g[[1]]$truth
  stopifnot(all(vapply(g, function(r) identical(r$truth, truth), NA)))           # same truth in every chain
  has_y <- all(vapply(g, function(r) !is.null(r$y), NA)); y <- if (has_y) g[[1]]$y else NULL
  if (has_y) stopifnot(all(vapply(g, function(r) identical(r$y, y), NA)))        # A4: same data in every chain
  tr <- g[[1]]$theta_idx; stopifnot(all(vapply(g, function(r) identical(r$theta_idx, tr), NA)))
  rth <- vapply(seq_along(tr), function(j) rhat(lapply(g, function(r) r$theta_trace[, j])), 0)
  essT <- Reduce(`+`, lapply(g, `[[`, "ess_theta"))
  fl <- getv("floor")
  list(n_ch = length(g), chains = vapply(g, `[[`, 0L, "chain"), seeds = vapply(g, `[[`, 0L, "chain_seed"), coreh = ch, truth = truth, y = y,
       mse = mean((est - truth)^2), mse_ch = getv("mse"), cov = mean(getv("coverage")), width = mean(getv("band_width")),
       eU = sum(getv("ess_SD_full")), eLL = sum(getv("ess_loglik_full")), eL = sum(getv("ess_lambda_full")), eS = sum(getv("ess_sigma_full")),
       eTm = median(essT), eTp = unname(quantile(essT, .05)),
       rU = rhat(lapply(g, `[[`, "SD_post")), rLL = rhat(lapply(g, `[[`, "loglik_post")), rL = rhat(lapply(g, `[[`, "lambda_post")),
       rS = rhat(lapply(g, `[[`, "sigma_post")), rTh = max(rth), rTh_at = tr[which.max(rth)],
       q = getv("line_q"), lamt = getv("line_lambda_tilde"), sigt = getv("line_sigma_tilde"), lam = median(unlist(lapply(g, `[[`, "lambda_post"))),
       sig = median(unlist(lapply(g, `[[`, "sigma_post"))),
       floor = fl[1], floor_ok = all(is.finite(fl)) && all(fl > 0) && length(unique(fl)) == 1L,
       fshare = getv("floor_share"), acc = getv("acc_post"), lacc = getv("lambda_acc"), Kmed = getv("K_median"),
       burn_ratio = getv("lambda_burn_ratio"),
       delta = getv("delta_final"), guard = getv("n_sigma_guard"), rss = getv("peak_rss_mb"), secs = getv("seconds"),
       th_max = max(abs(unlist(lapply(g, `[[`, "theta_trace")))), band_max = max(abs(unlist(lapply(g, function(r) c(r$lo, r$hi))))),
       est_max = max(abs(est)), truth_max = max(abs(truth)))
}
S <- lapply(grp, arm_stats)
fmt <- function(x, d = 3) paste(formatC(x, digits = d, format = "g"), collapse = "/")
per_ch <- function(e, s) if (all(is.finite(s$coreh))) format(e / sum(s$coreh), digits = 4) else "NA (no timing)"
show_arm <- function(lab, s) cat(sprintf(paste0(
  "  %-3s chains %s | core-h %s (sum %s) | MSE pooled %.4g (chains %s) | chain-average (exploratory): cov %.3f width %.3g\n",
  "      split-R-hat U %.4f loglik %.4f lambda %.4f sigma %.4f theta max %.4f (index %d)\n",
  "      pooled ESS U %.0f loglik %.0f lambda %.0f sigma %.0f theta med %.0f p05 %.0f\n",
  "      ESS/core-h U %s loglik %s lambda %s sigma %s theta med %s p05 %s\n",
  "      q %s | lambda~burn %s | sigma~burn %s | lambda~ %.4g | sigma~ %.4g | floor %s share %s | acc %s | lambda-MH acc %s | K~ %s%s\n",
  "      delta %s | sigma guard %s | peak RSS MB %s | H01 scan: max|theta| traced %.3g, band %.3g, mean %.3g (max|truth| %.3g)\n"),
  lab, paste(s$chains, collapse = ","), fmt(s$coreh), format(sum(s$coreh), digits = 4), s$mse, fmt(s$mse_ch, 4), s$cov, s$width,
  s$rU, s$rLL, s$rL, s$rS, s$rTh, s$rTh_at,
  s$eU, s$eLL, s$eL, s$eS, s$eTm, s$eTp,
  per_ch(s$eU, s), per_ch(s$eLL, s), per_ch(s$eL, s), per_ch(s$eS, s), per_ch(s$eTm, s), per_ch(s$eTp, s),
  paste(s$q, collapse = "/"), fmt(s$lamt), fmt(s$sigt), s$lam, s$sig, if (is.na(s$floor)) "NA" else format(s$floor, digits = 4),
  fmt(s$fshare), fmt(s$acc), fmt(s$lacc), fmt(s$Kmed),
  if (all(is.na(s$burn_ratio))) "" else sprintf(" | burn/retained median lambda %s", fmt(s$burn_ratio)),
  fmt(s$delta), paste(s$guard, collapse = "/"), fmt(s$rss, 4), s$th_max, s$band_max, s$est_max, s$truth_max))
mix_checks <- function(s) c(`R-hat` = all(c(s$rU, s$rLL, s$rL, s$rS, s$rTh) <= RHAT_MAX),
                            `ESS` = all(c(s$eU, s$eLL, s$eL, s$eTp) >= ESS_MIN))
finite_ok <- function(s) all(is.finite(unlist(s[c("mse", "rU", "rLL", "rL", "rS", "rTh", "eU", "eLL", "eL", "eS", "eTp")])))
floor_ok <- function(s) s$floor_ok && all(is.finite(s$fshare)) && all(s$fshare >= 0 & s$fshare <= 1)       # H08
same_data <- function(a, b) { stopifnot(identical(a$truth, b$truth))                               # same truth in both arms
  if (!is.null(a$y) && !is.null(b$y)) { stopifnot(identical(a$y, b$y)); "y identical" } else "y not stored (v1 files); truth identical" }
cat(sprintf("\n== %s against %s. Block A (data seed 1, 4 chains per arm): pre-registered rule\n", ARM, COMP))
verdA <- c()
for (cc in CELLS$case[CELLS$nch == 4L]) {
  cat(sprintf("\n== %s\n", cc)); kG <- paste(cc, COMP); kP <- paste(cc, ARM); k2 <- paste(cc, COMP2)
  show_arm(COMP, S[[kG]]); if (k2 %in% comp2_use) show_arm(COMP2, S[[k2]]); show_arm(ARM, S[[kP]])
  g <- S[[kG]]; p <- S[[kP]]
  cat(sprintf("  data: %s | chains paired by roster (H07): %s %s, seeds %s\n", same_data(g, p), ARM, paste(p$chains, collapse = ","), paste(p$seeds, collapse = ",")))
  if (!finite_ok(g)) cat(sprintf("  FLAG (H09, descriptive only): a %s mixing diagnostic is non-finite\n", COMP))
  j <- c(`1 MSE<=1.05xCOMP` = p$mse <= MSE_TOL * g$mse, `2 R-hat<=1.01` = mix_checks(p)[["R-hat"]], `3 ESS>=400` = mix_checks(p)[["ESS"]],
         `4 sanity` = finite_ok(p) && floor_ok(p) && is.finite(g$mse) && g$mse > 0)
  j[is.na(j)] <- FALSE
  cat(sprintf("  MSE ratio %s/%s %.3f\n", ARM, COMP, p$mse / g$mse))
  cat(sprintf("  %s checks:", ARM), paste(sprintf("%s %s", names(j), ifelse(j, "ok", "FAIL")), collapse = " | "), "\n")
  mg <- mix_checks(g); cat(sprintf("  %s (no verdict):", COMP), paste(sprintf("%s %s", names(mg), ifelse(mg %in% TRUE, "ok", "FAIL")), collapse = " | "), "\n")
  cat(sprintf("  CELL VERDICT (%s): %s\n", ARM, if (all(j)) "PASS" else "FAIL")); verdA[cc] <- all(j)
}
cat(sprintf("\n== Decision: %s passes %d of %d Block A cells -> %s\n", ARM, sum(verdA), length(verdA),
  if (length(verdA) == 4L && all(verdA)) sprintf("%s WORKS WELL (PLAN_FINAL §3)", ARM) else sprintf("%s does NOT meet the pre-registered rule", ARM)))

cat("\n== Block B cells (seeds 2, 3 at n = 1000, 2 chains; no pass/fail)\n")
for (cc in CELLS$case[CELLS$nch == 2L]) {
  cat(sprintf("\n== %s\n", cc)); kG <- paste(cc, COMP); kP <- paste(cc, ARM); k2 <- paste(cc, COMP2)
  show_arm(COMP, S[[kG]]); if (k2 %in% comp2_use) show_arm(COMP2, S[[k2]]); show_arm(ARM, S[[kP]])
  cat(sprintf("  data: %s | %s floor and shares valid (H08): %s\n", same_data(S[[kG]], S[[kP]]), ARM, floor_ok(S[[kP]])))
}

cat(sprintf("\n== MSE ratio with spread (HQ 12-03 format; the verdict above stays on %s, seed 1)\n", COMP))
usable <- function(k, comp) if (comp == COMP2) k %in% comp2_use else k %in% names(S)
spread <- function(sgl, comp) {
  ks <- sprintf("%s_n1000_s%d", sgl, 1:3)
  r1 <- vapply(ks, function(cc) if (usable(paste(cc, comp), comp)) S[[paste(cc, ARM)]]$mse / S[[paste(cc, comp)]]$mse else NA_real_, 0)
  ms <- vapply(ks, function(cc) sprintf("%s %s %s %s", comp, if (usable(paste(cc, comp), comp)) format(S[[paste(cc, comp)]]$mse, digits = 4) else "NA",
                                        ARM, format(S[[paste(cc, ARM)]]$mse, digits = 4)), "")
  if (any(is.finite(r1))) cat(sprintf("  %-2s n1000 %s/%s | seed 1 %s (%s) | seed 2 %s (%s) | seed 3 %s (%s) | mean %s | range %s-%s%s\n", sgl, ARM, comp,
    format(r1[1], digits = 3), ms[1], format(r1[2], digits = 3), ms[2], format(r1[3], digits = 3), ms[3], format(mean(r1, na.rm = TRUE), digits = 3),
    format(min(r1, na.rm = TRUE), digits = 3), format(max(r1, na.rm = TRUE), digits = 3),
    if (any(!is.finite(r1))) " (missing seeds excluded from mean and range)" else ""))
  else cat(sprintf("  %-2s n1000 %s/%s: no usable %s cells\n", sgl, ARM, comp, comp))
  cc <- sprintf("%s_n4000_s1", sgl); kc <- paste(cc, comp); ka <- paste(cc, ARM)
  if (usable(kc, comp)) {
    a <- S[[ka]]; g <- S[[kc]]; stopifnot(identical(a$chains, g$chains), identical(a$seeds, g$seeds))   # paired by roster (H07)
    rr <- a$mse_ch / g$mse_ch
    cat(sprintf("  %-2s n4000 %s/%s | pooled %.3f | per-chain (paired chains %s) %s, range %.3f-%.3f (chain spread only; no seed spread)\n", sgl, ARM, comp,
      a$mse / g$mse, paste(a$chains, collapse = ","), paste(sprintf("%.3f", rr), collapse = "/"), min(rr), max(rr)))
  } else cat(sprintf("  %-2s n4000 %s/%s: %s cell not usable (missing or incomplete)\n", sgl, ARM, comp, comp))
}
for (sgl in c("VS", "S")) spread(sgl, COMP)
spread("S", COMP2)

cat("\n== Per-cell summary for the tested arm (lambda-MH acceptance, q, sigma~, median K)\n")
for (cc in CELLS$case) { s <- S[[paste(cc, ARM)]]
  cat(sprintf("  %-12s lambda-MH acc %s | q %s | sigma~burn %s | K~ %s | floor share %s | core-h %s\n", cc, fmt(s$lacc), paste(s$q, collapse = "/"),
    fmt(s$sigt), fmt(s$Kmed), fmt(s$fshare), fmt(s$coreh))) }
for (a in c(ARM, COMP, COMP2)) {
  ch <- vapply(Filter(function(r) r$arm == a, R), `[[`, 0, "coreh")
  cat(sprintf("\n== Core-h %s: total %s over %d result files (%d without a core-h row)", a, format(sum(ch, na.rm = TRUE), digits = 4),
    length(ch), sum(is.na(ch))))
}
cat("\n")
