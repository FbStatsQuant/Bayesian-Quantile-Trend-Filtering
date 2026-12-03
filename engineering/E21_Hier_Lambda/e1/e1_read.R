# E-21 E1 reading (Theory rule, ENG_THEORY_PLAN 3fa1d9a). Post-processing only, base R.
# Usage: Rscript --vanilla e1_read.R RES_DIR CPU_CSV
#   RES_DIR holds a/*.rds (e1_m1_run) and b/<rough>_<asisq>/*.rds (capdiag_run v7); CPU_CSV has columns file,coreh (Slurm TotalCPU
#   core-hours per result file, file = path relative to RES_DIR).
# Each move arm (m1 / m2) is compared with rough = none in the same cell, same asis_q, same seeds. Pooled ESS per core-h = sum ESS / sum core-h.
args <- commandArgs(TRUE); stopifnot(length(args) == 2L)
dir <- args[1]; cpu <- read.csv(args[2], stringsAsFactors = FALSE)
rhat <- function(chs) {                  # BDA3 split-R-hat over a list of chains
  hs <- unlist(lapply(chs, function(x) { h <- length(x) %/% 2L; list(x[seq_len(h)], x[h + seq_len(h)]) }), recursive = FALSE)
  n <- length(hs[[1]]); W <- mean(vapply(hs, var, 0)); B <- n * var(vapply(hs, mean, 0))
  if (!is.finite(W) || W == 0) return(NA_real_); sqrt(((n - 1) / n * W + B / n) / W)
}
fs <- list.files(dir, pattern = "\\.rds$", recursive = TRUE)
rows <- lapply(fs, function(f) {
  r <- readRDS(file.path(dir, f)); k <- if (startsWith(f, "a/")) "a" else "b"
  ch <- cpu$coreh[cpu$file == f]; if (length(ch) != 1L) stop("no core-h for ", f)
  cell <- if (k == "a") sub("_(none|m1)(_ch[0-9]+)?$", "", r$case) else r$case
  list(f = f, kind = k, cell = cell, rough = if (is.null(r$rough)) "none" else r$rough, asis = if (k == "a") "fixed" else r$asis_q, chain = r$chain, coreh = ch, r = r)
})
key <- function(x) paste(x$kind, x$cell, x$asis, x$rough)
grp <- split(rows, vapply(rows, key, ""))
arm_stats <- function(g) {               # g: list of chains of one arm
  rr <- lapply(g, `[[`, "r"); ch <- vapply(g, `[[`, 0, "coreh")
  eU <- vapply(rr, function(r) r$ess_SD_full, 0); eL <- vapply(rr, function(r) { v <- r$ess_lambda_full; if (is.null(v)) NA_real_ else v }, 0)
  eTm <- vapply(rr, function(r) r$ess_theta_full[["Median"]], 0); eTp <- vapply(rr, function(r) r$ess_theta_full_p05, 0)
  U <- lapply(rr, `[[`, "SD_post"); L <- lapply(rr, `[[`, "lambda_post"); LL <- lapply(rr, `[[`, "loglik_post")
  learned <- length(unique(unlist(L))) > 1L
  mcU <- vapply(seq_along(rr), function(i) sd(U[[i]]) / sqrt(eU[i]), 0)
  list(n_ch = length(rr), coreh = ch, eU = eU, eL = eL, eTm = eTm, eTp = eTp, learned = learned,
       pU = sum(eU) / sum(ch), pL = sum(eL) / sum(ch), pTm = sum(eTm) / sum(ch), pTp = sum(eTp) / sum(ch),
       cU = eU / ch, cL = eL / ch,
       Umean = mean(unlist(U)), Umcse = sqrt(sum(mcU^2)) / length(rr), sdU = sd(unlist(U)),
       lam = median(unlist(L)), sdlogL = if (learned) sd(log(unlist(L))) else NA_real_, logL = log(unlist(L)),
       mse = mean(vapply(rr, `[[`, 0, "mse")),
       rU = rhat(U), rLL = rhat(LL), rL = if (learned) rhat(L) else NA_real_,
       q = vapply(rr, function(r) as.integer(r$line_q), 0L),
       sig = vapply(rr, function(r) { v <- r$line_sigma_tilde; if (is.null(v)) NA_real_ else v }, 0))
}
fmt <- function(x, d = 3) paste(formatC(x, digits = d, format = "g"), collapse = "/")
show_arm <- function(lab, s) cat(sprintf(
  "  %-11s chains %d | core-h %s | U ESS %s (pooled/h %.0f) | lambda ESS %s (pooled/h %s) | theta ESS med %s p05 %s (pooled/h %.0f / %.0f)\n              lambda~ %.4g sd(log lambda) %s | mean U %.5g (MCSE %.2g) sd(U) %.3g | mse %.4g | R-hat U %.4f loglik %.4f lambda %s | q %s | sigma~burn %s\n",
  lab, s$n_ch, fmt(s$coreh), fmt(s$eU, 4), s$pU, fmt(s$eL, 4), if (is.na(s$pL)) "NA" else sprintf("%.0f", s$pL), fmt(s$eTm, 4), fmt(s$eTp, 4), s$pTm, s$pTp,
  s$lam, if (is.na(s$sdlogL)) "NA" else sprintf("%.3g", s$sdlogL), s$Umean, s$Umcse, s$sdU, s$mse, s$rU, s$rLL,
  if (is.na(s$rL)) "NA" else sprintf("%.4f", s$rL), paste(s$q, collapse = "/"), fmt(s$sig)))
judge <- function(m, b, mv) {            # m = move arm, b = comparator; returns named logical checks
  tg <- if (mv == "m2") c("U", "L") else "U"
  r1 <- all(vapply(tg, function(t) { pm <- m[[paste0("p", t)]]; pb <- b[[paste0("p", t)]]; pm >= 3 * pb }, NA))
  r1c <- all(vapply(tg, function(t) all(m[[paste0("c", t)]] >= 2 * mean(b[[paste0("c", t)]])), NA))
  r1f <- if (mv == "m1" && mean(b$eU) < 50) all(m$eU >= 100) else TRUE   # floor applies to M1 only (Theory 3fa1d9a)
  r2 <- m$pTm >= 0.8 * b$pTm && m$pTp >= 0.8 * b$pTp
  r3L <- if (m$learned) { eM <- sum(m$eL); eB <- sum(b$eL); sdl <- sd(c(m$logL, b$logL))
    abs(log(m$lam) - log(b$lam)) <= 2 * sdl * sqrt(1 / eM + 1 / eB) } else TRUE
  r3U <- abs(m$Umean - b$Umean) <= 2 * sqrt(m$Umcse^2 + b$Umcse^2)
  r3m <- abs(m$mse / b$mse - 1) <= 0.05
  r4 <- all(c(m$rU, m$rLL, if (m$learned) m$rL) < 1.05)
  c(`1 pooled>=3x` = r1, `1 chain>=2x` = r1c, `1 floor100` = r1f, `2 theta>=0.8x` = r2, `3 lambda` = r3L, `3 U mean` = r3U,
    `3 mse 5%` = r3m, `4 R-hat` = r4)
}
pr_judge <- function(j, m, b, mv) {
  cat(sprintf("  ratios: U pooled/h %.2fx%s | theta med %.2fx p05 %.2fx | dU %.3g (2 MCSE %.3g) | mse %+.1f%%%s\n",
    m$pU / b$pU, if (mv == "m2") sprintf(", lambda pooled/h %.2fx", m$pL / b$pL) else "", m$pTm / b$pTm, m$pTp / b$pTp,
    m$Umean - b$Umean, 2 * sqrt(m$Umcse^2 + b$Umcse^2), 100 * (m$mse / b$mse - 1),
    if (m$learned) sprintf(" | dlog lambda %.3g (bound %.3g)", log(m$lam) - log(b$lam), 2 * sd(c(m$logL, b$logL)) * sqrt(1 / sum(m$eL) + 1 / sum(b$eL))) else ""))
  cat("  checks:", paste(sprintf("%s %s", names(j), ifelse(j, "ok", "FAIL")), collapse = " | "), "\n")
  cat(sprintf("  CELL VERDICT: %s\n", if (all(j)) "PASS" else "FAIL"))
}
S <- lapply(grp, arm_stats); info <- lapply(grp, function(g) g[[1]])
cells <- unique(vapply(info, function(x) paste(x$kind, x$cell, x$asis), ""))
verd <- list()
for (cc in sort(cells)) {
  ks <- names(S)[vapply(info, function(x) paste(x$kind, x$cell, x$asis), "") == cc]
  rough <- vapply(info[ks], `[[`, "", "rough"); cat(sprintf("\n== %s\n", cc))
  for (k in ks) show_arm(info[[k]]$rough, S[[k]])
  if (!"none" %in% rough || !any(rough != "none")) { cat("  (incomplete pair)\n"); next }
  b <- S[[ks[rough == "none"]]]; mk <- ks[rough != "none"]; mv <- info[[mk]]$rough; m <- S[[mk]]
  j <- judge(m, b, mv); pr_judge(j, m, b, mv); verd[[cc]] <- list(pass = all(j), m = m, b = b, mv = mv, kind = info[[mk]]$kind,
    cell = info[[mk]]$cell, asis = info[[mk]]$asis)
}
cat("\n== Decisions\n")
va <- Filter(function(v) v$kind == "a", verd)
if (length(va)) cat(sprintf("M1: passes in %d of %d cells (%s)%s\n", sum(vapply(va, `[[`, NA, "pass")), length(va),
  paste(vapply(va, function(v) paste(v$cell, if (v$pass) "PASS" else "FAIL"), ""), collapse = "; "),
  if (all(vapply(va, `[[`, NA, "pass"))) " -> default for DET/DETo" else ""))
vb <- Filter(function(v) v$kind == "b", verd)
for (aq in c("poly", "fixed")) {
  v <- Filter(function(x) x$asis == aq, vb); if (!length(v)) next
  ok <- all(vapply(v, `[[`, NA, "pass")); worst <- min(vapply(v, function(x) min(x$m$pU, x$m$pL), 0))
  cat(sprintf("M2 asis_q %s: %d of %d cells pass -> %s; worst-cell min(U, lambda) pooled ESS/h %.0f\n", aq,
    sum(vapply(v, `[[`, NA, "pass")), length(v), if (ok && length(v) == 3L) "PASS" else "FAIL", worst))
}
# poly winner must also beat production (none, fixed); side reading none+poly vs none+fixed
for (cl in unique(vapply(vb, `[[`, "", "cell"))) {
  kp <- paste("b", cl, "poly", "m2"); kf <- paste("b", cl, "fixed", "none"); knp <- paste("b", cl, "poly", "none")
  if (all(c(kp, kf) %in% names(S))) { j <- judge(S[[kp]], S[[kf]], "m2"); cat(sprintf("M2+poly vs production (none, fixed), %s: %s [%s]\n", cl,
    if (all(j)) "PASS" else "FAIL", paste(names(j)[!j], collapse = ", "))) }
  if (all(c(knp, kf) %in% names(S))) cat(sprintf("side: none+poly vs none+fixed, %s: U %.2fx, lambda %.2fx%s\n", cl,
    S[[knp]]$pU / S[[kf]]$pU, S[[knp]]$pL / S[[kf]]$pL, if (S[[knp]]$pU >= 3 * S[[kf]]$pU && S[[knp]]$pL >= 3 * S[[kf]]$pL) " (separate candidate)" else ""))
}
