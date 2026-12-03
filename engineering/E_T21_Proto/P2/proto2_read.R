# E-T21 VS pilot v2 reading (VS_PILOT_V2_SPEC.md §5, fixed before launch). Post-processing only; base R + coda. Common to P2, P3, P4.
# Usage: Rscript --vanilla proto2_read.R ARM_DIR G_DIR CPU_CSV ARM
#   ARM in P2 / P3 / P4. ARM_DIR holds the arm's v2 result files; G_DIR lead P2's v2 output (G_*.rds), read only (for ARM = P2 both
#   are the same folder). CPU_CSV: columns file,coreh (Slurm TotalCPU core-h; required for every ARM file, optional for G files).
# Block A (VS, seed 1, 4 chains), ARM passes a cell iff
#   (1) MSE(ARM) <= 1.05 MSE(G), posterior mean pooled over the chains;
#   (2) R-hat <= 1.01 for U = ||D theta||_1, loglik, log lambda, sigma and the max over the 41 traced theta indices, where each R-hat is
#       max(classic split-R-hat [BDA3], rank-normalised split-R-hat [Vehtari et al. 2021, bulk]);
#   (3) pooled ESS (coda effectiveSize summed over chains) >= 400 for U, loglik, log lambda and the theta 5th percentile;
#   (4) sanity: exact roster (chains 0-3 once each, seeds 40001 + 10 cell + 1e5 chain) for ARM and G; y identical across all chains and
#       arms of a case; every judged summary finite; a finite positive floor and floor shares in [0, 1] for every ARM chain; G complete
#       with a finite positive MSE (G's own mixing diagnostics are printed as flags, never a veto).
# ARM "works well on VS" iff it passes both Block A cells. Reported, not judged: eq ratio per chain (|ratio - 1| <= 0.10, spec §4) and
# retained-quarter drift, the HQ spread lines (n = 1000: seeds 1-3; n = 4000: chain spread only), ESS per core-h, the H01 scan,
# coverage and width as chain averages (exploratory).
MSE_TOL <- 1.05; RHAT_MAX <- 1.01; ESS_MIN <- 400; N_CHAIN_A <- 4L; EQ_TOL <- 0.10; SEED0 <- 40001L
CELLS <- c(VS_n1000_s1 = 1L, VS_n4000_s1 = 2L, VS_n1000_s2 = 3L, VS_n1000_s3 = 4L)          # proto2_tasks() cell numbers
args <- commandArgs(TRUE); stopifnot(length(args) == 4L)
dirA <- args[1]; dirG <- args[2]; cpu <- read.csv(args[3], stringsAsFactors = FALSE); ARM <- args[4]
stopifnot(ARM %in% c("P2", "P3", "P4"), requireNamespace("coda", quietly = TRUE))
split_rhat <- function(chs) {            # BDA3 split-R-hat over a list of chains (each split in half)
  hs <- unlist(lapply(chs, function(x) { h <- length(x) %/% 2L; list(x[seq_len(h)], x[h + seq_len(h)]) }), recursive = FALSE)
  n <- length(hs[[1]]); W <- mean(vapply(hs, var, 0)); B <- n * var(vapply(hs, mean, 0))
  if (!is.finite(W) || W == 0) return(NA_real_); sqrt(((n - 1) / n * W + B / n) / W)
}
rank_rhat <- function(chs) {             # rank-normalised split-R-hat (bulk): joint ranks of all draws -> normal scores -> split-R-hat
  h <- min(lengths(chs)) %/% 2L; chs <- lapply(chs, function(x) x[seq_len(2L * h)])
  z <- qnorm((rank(unlist(chs), ties.method = "average") - 0.375) / (length(unlist(chs)) + 0.25))
  split_rhat(split(z, rep(seq_along(chs), each = 2L * h)))
}
rhat <- function(chs) c(classic = split_rhat(chs), rank = rank_rhat(chs))
ess <- function(x) if (length(unique(x)) > 1L) as.numeric(coda::effectiveSize(x)) else NA_real_
fA <- list.files(dirA, pattern = paste0("^", ARM, "_VS_.*[.]rds$"), recursive = TRUE, full.names = TRUE)
fG <- list.files(dirG, pattern = "^G_VS_.*[.]rds$", recursive = TRUE, full.names = TRUE)
stopifnot(length(fA) > 0L, length(fG) > 0L, !anyDuplicated(basename(c(fA, fG))))
rd <- function(f, need) {
  r <- readRDS(f); ch <- cpu$coreh[cpu$file == basename(f)]
  if (length(ch) != 1L) { if (need) stop("no core-h for ", basename(f)); ch <- NA_real_ }
  r$coreh <- ch; r }
R <- c(lapply(fA, rd, need = TRUE), lapply(fG, rd, need = FALSE))
grp <- split(R, vapply(R, function(r) paste(r$case, r$arm), ""))
expect <- unlist(lapply(names(CELLS), function(cc) paste(cc, c("G", ARM))))                 # exact roster (H07)
extra <- setdiff(names(grp), expect); missing <- setdiff(expect, names(grp))
if (length(extra) || length(missing)) stop("roster: unexpected sets [", paste(extra, collapse = ", "), "] missing sets [", paste(missing, collapse = ", "), "]")
for (k in names(grp)) {
  cc <- sub(" .*", "", k); want <- if (endsWith(cc, "_s1")) 0:3 else 0:1
  chn <- vapply(grp[[k]], function(r) as.integer(r$chain), 0L); sds <- vapply(grp[[k]], function(r) as.integer(r$chain_seed), 0L)
  if (!identical(sort(chn), want)) stop("roster: ", k, " has chains ", paste(sort(chn), collapse = ","), ", expected ", paste(want, collapse = ","))
  if (!identical(sds[order(chn)], SEED0 + 10L * CELLS[[cc]] + 100000L * want)) stop("roster: ", k, " chain seeds not as specified")
}
for (cc in names(CELLS)) {                                                                     # same data in every chain and arm (A4)
  rs <- Filter(function(r) r$case == cc, R); y0 <- rs[[1]]$y
  if (is.null(y0) || !all(vapply(rs, function(r) identical(r$y, y0) && identical(r$truth, rs[[1]]$truth), NA))) stop("data: y or truth differ within ", cc)
}
cat(sprintf("roster ok: %d sets, %d files; chain ids and seeds as specified; y identical within every case\n", length(grp), length(R)))
arm_stats <- function(g) {
  g <- g[order(vapply(g, `[[`, 0L, "chain"))]
  getv <- function(f) vapply(g, function(r) if (is.null(r[[f]])) NA_real_ else as.numeric(r[[f]]), 0)
  est <- Reduce(`+`, lapply(g, `[[`, "est")) / length(g); truth <- g[[1]]$truth
  tr <- g[[1]]$theta_idx; stopifnot(all(vapply(g, function(r) identical(r$theta_idx, tr), NA)))
  rth <- vapply(seq_along(tr), function(j) max(rhat(lapply(g, function(r) r$theta_trace[, j]))), 0)
  essT <- Reduce(`+`, lapply(g, `[[`, "ess_theta"))
  llam <- lapply(g, function(r) log(r$lambda_post))
  rU <- rhat(lapply(g, `[[`, "SD_post")); rLL <- rhat(lapply(g, `[[`, "loglik_post")); rL <- rhat(llam); rS <- rhat(lapply(g, `[[`, "sigma_post"))
  quarters <- lapply(g, function(r) { l <- r$lambda_post; vapply(split(l, rep(1:4, each = length(l) %/% 4L)[seq_along(l)]), median, 0) })
  list(n_ch = length(g), chains = vapply(g, `[[`, 0L, "chain"), coreh = getv("coreh"),
       mse = mean((est - truth)^2), mse_ch = getv("mse"), cov = mean(getv("coverage")), width = mean(getv("band_width")),
       eU = sum(getv("ess_SD_full")), eLL = sum(getv("ess_loglik_full")), eL = sum(vapply(llam, ess, 0)), eS = sum(getv("ess_sigma_full")),
       eTm = median(essT), eTp = unname(quantile(essT, .05)),
       rU = max(rU), rLL = max(rLL), rL = max(rL), rS = max(rS), rTh = max(rth), rTh_at = tr[which.max(rth)],
       rboth = rbind(U = rU, loglik = rLL, loglam = rL, sigma = rS),
       q = getv("line_q"), lamt = getv("line_lambda_tilde"), sigt = getv("line_sigma_tilde"), lam = median(unlist(lapply(g, `[[`, "lambda_post"))),
       eqr = getv("eq_ratio"), q41 = vapply(quarters, function(v) v[4] / v[1], 0), quarters = quarters,
       start = getv("start"), lst = getv("lambda_start"), lst_eff = getv("lambda_start_eff"),
       floor = g[[1]]$floor, fshare = getv("floor_share"), acc = getv("acc_post"), delta = getv("delta_final"), guard = getv("n_sigma_guard"),
       rss = getv("peak_rss_mb"),
       th_max = max(vapply(g, function(r) max(abs(r$theta_trace)), 0)), est_max = max(vapply(g, function(r) max(abs(r$est)), 0)),
       truth_max = max(abs(truth)), U_max = max(unlist(lapply(g, `[[`, "SD_post"))), U_med = median(unlist(lapply(g, `[[`, "SD_post"))),
       llfall = vapply(g, function(r) max(-diff(r$loglik_post)), 0), llmed = vapply(g, function(r) median(r$loglik_post), 0))
}
S <- lapply(grp, arm_stats)
fmt <- function(x, d = 3) paste(formatC(x, digits = d, format = "g"), collapse = "/")
show_arm <- function(lab, s) { h <- sum(s$coreh); hh <- function(e) if (is.finite(h)) sprintf("%.0f", e / h) else "NA"
  cat(sprintf(paste0(
    "  %-3s chains %d | core-h %s (sum %s) | MSE pooled %.4g (chains %s) | cov %.3f width %.3g [chain-average (exploratory)]\n",
    "      R-hat (max of classic, rank) U %.4f loglik %.4f log-lambda %.4f sigma %.4f theta max %.4f (index %d)\n",
    "        classic/rank: U %s | loglik %s | log-lambda %s | sigma %s\n",
    "      pooled ESS U %.0f loglik %.0f log-lambda %.0f sigma %.0f theta med %.0f p05 %.0f\n",
    "      ESS/core-h U %s loglik %s log-lambda %s sigma %s theta med %s p05 %s\n",
    "      starts %s (lambda nominal %s, used %s) | q %s | lambda~burn %s | sigma~burn %s | lambda~ %.4g\n",
    "      eq ratio %s (%s) | retained quarter drift Q4/Q1 %s\n",
    "      floor %s share %s | acc %s | delta %s | sigma guard %s | peak RSS MB %s\n",
    "      H01 scan: max |theta| traced %.4g | max |post. mean| %.4g (max |truth| %.4g) | U max %.4g median %.4g (max/median %.3f)\n",
    "      H01 scan: largest one-sweep loglik fall per chain %s nats | loglik median per chain %s\n"),
    lab, s$n_ch, fmt(s$coreh), if (is.finite(h)) sprintf("%.3f", h) else "NA", s$mse, fmt(s$mse_ch, 4), s$cov, s$width,
    s$rU, s$rLL, s$rL, s$rS, s$rTh, s$rTh_at,
    fmt(s$rboth["U", ], 5), fmt(s$rboth["loglik", ], 5), fmt(s$rboth["loglam", ], 5), fmt(s$rboth["sigma", ], 5),
    s$eU, s$eLL, s$eL, s$eS, s$eTm, s$eTp, hh(s$eU), hh(s$eLL), hh(s$eL), hh(s$eS), hh(s$eTm), hh(s$eTp),
    paste(s$start, collapse = "/"), fmt(s$lst), fmt(s$lst_eff), paste(s$q, collapse = "/"), fmt(s$lamt), fmt(s$sigt), s$lam,
    fmt(s$eqr, 4), if (all(abs(s$eqr - 1) <= EQ_TOL)) "all at equilibrium" else "q NOT AT EQUILIBRIUM in some chain", fmt(s$q41, 3),
    if (is.na(s$floor)) "NA" else format(s$floor, digits = 4), fmt(s$fshare), fmt(s$acc), fmt(s$delta), paste(s$guard, collapse = "/"),
    fmt(s$rss, 4), s$th_max, s$est_max, s$truth_max, s$U_max, s$U_med, s$U_max / s$U_med, fmt(s$llfall, 4), fmt(s$llmed, 7))) }
FIN <- c("mse", "rU", "rLL", "rL", "rS", "rTh", "eU", "eLL", "eL", "eS", "eTp")
finite_ok <- function(s) all(is.finite(unlist(s[FIN])))
floor_ok <- function(s) is.finite(s$floor) && s$floor > 0 && all(is.finite(s$fshare) & s$fshare >= 0 & s$fshare <= 1)
cmp_ok <- function(s) s$n_ch == N_CHAIN_A && is.finite(s$mse) && s$mse > 0
spread_line <- function(cc) {
  if (grepl("_n1000_", cc)) {
    rr <- vapply(1:3, function(sd) { c2 <- sub("_s1$", sprintf("_s%d", sd), cc); S[[paste(c2, ARM)]]$mse / S[[paste(c2, "G")]]$mse }, 0)
    cat(sprintf("  spread %s/G: seed 1 %.3f | seed 2 %.3f | seed 3 %.3f | mean %.3f | range %.3f-%.3f\n", ARM, rr[1], rr[2], rr[3], mean(rr), min(rr), max(rr)))
  } else {
    a <- S[[paste(cc, "G")]]; p <- S[[paste(cc, ARM)]]; rc <- p$mse_ch / a$mse_ch            # rosters exact, chains aligned 0-3
    cat(sprintf("  spread %s/G: pooled %.3f | per-chain (chains 0/1/2/3) %s | range %.3f-%.3f (chain spread only; no seed spread)\n",
                ARM, p$mse / a$mse, fmt(rc, 4), min(rc), max(rc)))
  }
}
cat(sprintf("== VS pilot v2: arm %s against G (lead P2's v2 files)\n== Block A (VS, data seed 1, 4 chains per arm): pre-registered v2 rule\n", ARM))
verdA <- c()
for (cc in c("VS_n1000_s1", "VS_n4000_s1")) {
  cat(sprintf("\n== %s\n", cc)); g <- S[[paste(cc, "G")]]; p <- S[[paste(cc, ARM)]]
  show_arm("G", g); show_arm(ARM, p)
  j <- c(`1 MSE<=1.05xG` = p$mse <= MSE_TOL * g$mse, `2 R-hat<=1.01` = all(c(p$rU, p$rLL, p$rL, p$rS, p$rTh) <= RHAT_MAX),
         `3 ESS>=400` = all(c(p$eU, p$eLL, p$eL, p$eTp) >= ESS_MIN), `4 sanity` = p$n_ch == N_CHAIN_A && finite_ok(p) && floor_ok(p) && cmp_ok(g))
  j[is.na(j)] <- FALSE
  cat(sprintf("  MSE ratio %s/G %.3f\n", ARM, p$mse / g$mse))
  cat(sprintf("  %s checks:", ARM), paste(sprintf("%s %s", names(j), ifelse(j, "ok", "FAIL")), collapse = " | "), "\n")
  mg <- c(`R-hat` = all(c(g$rU, g$rLL, g$rL, g$rS, g$rTh) <= RHAT_MAX), ESS = all(c(g$eU, g$eLL, g$eL, g$eTp) >= ESS_MIN))
  cat("  G  (no verdict):", paste(sprintf("%s %s", names(mg), ifelse(mg %in% TRUE, "ok", "FAIL")), collapse = " | "), "\n")
  nfG <- FIN[!is.finite(unlist(g[FIN]))]; if (length(nfG)) cat("  G  FLAG (descriptive, no veto): non-finite", paste(nfG, collapse = ", "), "\n")
  eqf <- c(G = !all(abs(g$eqr - 1) <= EQ_TOL), A = !all(abs(p$eqr - 1) <= EQ_TOL))
  cat(sprintf("  CELL VERDICT (%s): %s%s\n", ARM, if (all(j)) "PASS" else "FAIL",
              if (any(eqf)) sprintf("  [q not at equilibrium: %s]", paste(c("G", ARM)[eqf], collapse = ", ")) else ""))
  verdA[cc] <- all(j); spread_line(cc)
}
cat(sprintf("\n== Decision (v2, VS): %s passes %d of 2 Block A cells -> %s\n", ARM, sum(verdA),
  if (all(verdA)) sprintf("%s WORKS WELL ON VS", ARM) else sprintf("%s does NOT meet the v2 rule on VS", ARM)))
cat("\n== Block B (VS n1000, seeds 2 and 3, 2 chains, starts 0 and 3): reported, no pass/fail\n")
for (cc in c("VS_n1000_s2", "VS_n1000_s3")) { cat(sprintf("-- %s\n", cc)); show_arm("G", S[[paste(cc, "G")]]); show_arm(ARM, S[[paste(cc, ARM)]]) }
chA <- vapply(Filter(function(r) r$arm == ARM, R), `[[`, 0, "coreh"); chG <- vapply(Filter(function(r) r$arm == "G", R), `[[`, 0, "coreh")
cat(sprintf("\n== Core-h: %s total %.3f over %d files | G total %s over %d files\n", ARM, sum(chA), length(chA),
            if (all(is.finite(chG))) sprintf("%.3f", sum(chG)) else "NA (not in CPU_CSV)", length(chG)))
