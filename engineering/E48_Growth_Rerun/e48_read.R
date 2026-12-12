# E48 reader: deliverables of the growth rerun from the per-task results of e48_run.R (and e48_lms.R's LMS centiles).
# Usage: Rscript --vanilla e48_read.R OUTDIR SUMMARYDIR [LMSDIR] [REFDIR]
#   OUTDIR  = the e48_run.R results (*.rds); one "arm" = one (scale, n_prior, kappa) combination, 10 fits (2 sexes x 5 levels)
#   LMSDIR  = folder with e48_lms.R's lms_<sex>.csv (default OUTDIR/../lms); skipped when absent
#   REFDIR  = folder with the published curves recovered from the paper figures (paper_<pmala|lms>_<sex>s.csv; default: the E48 folder's
#             reference/); skipped when absent
# Writes per arm: fits_<arm>.csv (per sex x tau: fraction below, lambda / ell_n, floor share, acceptance, ESS of log lambda, run time, ...),
# crossings_<arm>.csv, vs_lms_<arm>.csv (max / median |ours - LMS| on ages 1-18 and at the ends), vs_paper_<arm>.csv, the figures
# growth_<arm>_<boys|girls>.{png,pdf} and growth_lms_overlay_<arm>_<boys|girls>.{png,pdf}, and summary.txt (5 lines per arm).
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) >= 2L)
out <- normalizePath(args[1], mustWork = TRUE); sd_ <- args[2]; dir.create(sd_, showWarnings = FALSE, recursive = TRUE)
here <- dirname(normalizePath(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE))))
lmsdir <- if (length(args) >= 3L) args[3] else file.path(dirname(out), "lms")
refdir <- if (length(args) >= 4L) args[4] else file.path(here, "reference")
TAUS <- c(0.1, 0.3, 0.5, 0.7, 0.9); SEXES <- c("boy", "girl")
COLS <- c("10%" = "#0072B2", "30%" = "#009E73", "50%" = "#222222", "70%" = "#E69F00", "90%" = "#D55E00")   # the paper figures' palette

fs <- list.files(out, "\\.rds$", full.names = TRUE); stopifnot(length(fs) > 0L)
R <- lapply(fs, readRDS)
err <- vapply(R, function(r) !is.na(r$error), TRUE)
if (any(err)) { cat("FAILED tasks:\n"); for (r in R[err]) cat("  ", r$task$task, ":", r$error, "\n") }
R <- R[!err]
arm_of <- function(r) sprintf("%s_n%s_k%g", r$scale, r$n_prior, r$kappa)
arms <- unique(vapply(R, arm_of, ""))
lms <- setNames(lapply(SEXES, function(s) { f <- file.path(lmsdir, sprintf("lms_%s.csv", s)); if (file.exists(f)) read.csv(f) else NULL }), SEXES)
ref <- function(kind, s) { f <- file.path(refdir, sprintf("paper_%s_%ss.csv", kind, s)); if (!file.exists(f)) return(NULL)
  p <- read.csv(f); data.frame(slot = round(10 * p$age[p$curve == 1]), sapply(1:5, function(k) p$cm[p$curve == k])) }
mm <- function(v) c(max = if (length(v)) max(v) else NA_real_, median = if (length(v)) median(v) else NA_real_)
cmp_curves <- function(x, est, other_slot, other) {            # |est - other| on the common grid, by age band; est, other: G x 5
  sl <- round(10 * x); j <- match(sl, other_slot); ok <- !is.na(j); D <- abs(est[ok, , drop = FALSE] - other[j[ok], , drop = FALSE]); a <- x[ok]
  band <- function(sel) do.call(rbind, lapply(seq_along(TAUS), function(k) mm(D[sel, k])))
  rbind(data.frame(band = "ages 1-18", tau = TAUS, band(a >= 1 & a <= 18)), data.frame(band = "below 1", tau = TAUS, band(a < 1)),
        data.frame(band = "above 18", tau = TAUS, band(a > 18)), data.frame(band = "first grid age", tau = TAUS, band(a == min(a))),
        data.frame(band = "last grid age", tau = TAUS, band(a == max(a))), data.frame(band = "all ages", tau = TAUS, band(rep(TRUE, length(a)))))
}
open_dev <- function(ff, w = 9, h = 5.6) {                    # headless node: cairo PNG (e45_read.R pattern)
  if (isTRUE(capabilities("cairo"))) png(paste0(ff, ".png"), width = w * 200, height = h * 200, res = 200, type = "cairo") else
    if (requireNamespace("ragg", quietly = TRUE)) ragg::agg_png(paste0(ff, ".png"), width = w * 200, height = h * 200, res = 200) else
      pdf(paste0(ff, "_png_fallback.pdf"), width = w, height = h)
}
plot_growth <- function(ff, r1, est, other = NULL, other_lab = NULL, main_lab = "Bayesian P-MALA (posterior mean)") {
  for (dev in c("png", "pdf")) {
    if (dev == "png") open_dev(ff) else pdf(paste0(ff, ".pdf"), width = 9, height = 5.6)
    par(mar = c(7.4, 4.2, 1, 1), mgp = c(2.6, .8, 0), las = 1)
    plot(r1$age, r1$y, pch = 21, cex = .45, col = adjustcolor("grey45", .45), bg = adjustcolor("grey70", .25),
         xlab = "", ylab = "Height (cm)", xaxt = "n", panel.first = { abline(h = axTicks(2), v = seq(0, 22, 2), col = "grey90", lwd = .75) })
    axis(1, at = seq(0, 22, 2)); mtext("Age (years)", side = 1, line = 2.4)
    for (k in 1:5) lines(r1$x, est[, k], col = COLS[k], lwd = 2.2)
    if (!is.null(other)) for (k in 1:5) lines(other$age, other[[k + 1L]], col = COLS[k], lwd = 1.6, lty = 2)
    legend("bottom", inset = c(0, -0.34), xpd = NA, horiz = TRUE, bty = "n", lwd = 2.2, col = COLS, legend = names(COLS), title = "Centile", cex = .9)
    if (!is.null(other)) legend("topleft", bty = "n", lty = c(1, 2), lwd = c(2.2, 1.6), legend = c(main_lab, other_lab), cex = .85)
    dev.off()
  }
}
summary_lines <- character(0)
for (arm in arms) {
  Ra <- R[vapply(R, arm_of, "") == arm]
  fits <- do.call(rbind, lapply(Ra, function(r) data.frame(arm = arm, sex = r$sex, tau = r$tau, N = r$N, G = r$G, n_prior = r$n_prior_value,
    kappa = r$kappa, prior_rate = r$prior_rate, ell_n = r$ell, frac_below = r$frac_below, lambda_median = r$lambda_median,
    lambda_over_ell = r$lambda_median_over_ell, floor_share = r$floor_share, acc_post = r$acc_post, ess_log_lambda = r$ess_log_lambda,
    ess_sigma = r$ess_sigma, ess_theta_thin_median = r$ess_theta_thin_med, ess_theta_thin_min = r$ess_theta_thin_min, sigma_mean = r$sigma_mean,
    line_q = r$line_q, delta_final = r$delta_final, n_sigma_guard = r$n_sigma_guard, n_sigma_guard_postburn = r$n_sigma_guard_postburn,
    iter = r$task$iter, burn = r$task$burn, fit_minutes = r$fit_seconds / 60, total_minutes = r$total_seconds / 60, host = r$host, cpu = r$cpu_model)))
  fits <- fits[order(fits$sex, fits$tau), ]; write.csv(fits, file.path(sd_, sprintf("fits_%s.csv", arm)), row.names = FALSE)
  cat(sprintf("\n==== arm %s ====\n", arm)); print(fits[, c("sex", "tau", "frac_below", "lambda_over_ell", "floor_share", "acc_post", "ess_log_lambda",
    "sigma_mean", "line_q", "fit_minutes")], digits = 4, row.names = FALSE)
  cr_all <- vl_all <- vp_all <- NULL; ncr <- setNames(rep(NA_integer_, 2), SEXES); nco <- ncr; lmsmax <- setNames(rep(NA_real_, 2), SEXES)
  for (s in SEXES) {
    Rs <- Ra[vapply(Ra, function(r) r$sex == s, TRUE)]
    if (length(Rs) != 5L || !setequal(vapply(Rs, `[[`, 0, "tau"), TAUS)) { cat("arm", arm, s, ": incomplete (", length(Rs), "fits)\n"); next }
    Rs <- Rs[order(vapply(Rs, `[[`, 0, "tau"))]; r1 <- Rs[[1]]; est <- sapply(Rs, `[[`, "est")
    cr <- do.call(rbind, lapply(1:4, function(j) { v <- est[, j] - est[, j + 1L]
      data.frame(arm = arm, sex = s, lower_tau = TAUS[j], upper_tau = TAUS[j + 1L], n_cross = sum(v > 0), n_compared = length(v),
                 max_violation_cm = max(0, v), ages = paste(sprintf("%.1f", r1$x[v > 0]), collapse = ";")) }))
    cr_all <- rbind(cr_all, cr); ncr[s] <- sum(cr$n_cross); nco[s] <- sum(cr$n_compared)
    write.csv(data.frame(age = r1$x, setNames(as.data.frame(est), paste0("q", 100 * TAUS)),
                         setNames(as.data.frame(sapply(Rs, `[[`, "lo")), paste0("lo", 100 * TAUS)),
                         setNames(as.data.frame(sapply(Rs, `[[`, "hi")), paste0("hi", 100 * TAUS))),
              file.path(sd_, sprintf("curves_%s_%s.csv", arm, s)), row.names = FALSE)
    if (!is.null(lms[[s]])) {
      L <- lms[[s]]; v <- cmp_curves(r1$x, est, round(10 * L$age), as.matrix(L[, paste0("q", 100 * TAUS)]))
      vl_all <- rbind(vl_all, data.frame(arm = arm, sex = s, v)); lmsmax[s] <- max(v$max[v$band == "ages 1-18"])
      plot_growth(file.path(sd_, sprintf("growth_lms_overlay_%s_%ss", arm, s)), r1, est, L[, c("age", paste0("q", 100 * TAUS))], "LMS (gamlss::lms)")
    }
    P <- ref("pmala", s)
    if (!is.null(P)) vp_all <- rbind(vp_all, data.frame(arm = arm, sex = s, cmp_curves(r1$x, est, P$slot, as.matrix(P[, -1]))))
    plot_growth(file.path(sd_, sprintf("growth_%s_%ss", arm, s)), r1, est)
  }
  write.csv(cr_all, file.path(sd_, sprintf("crossings_%s.csv", arm)), row.names = FALSE); cat("crossings:\n"); print(cr_all, row.names = FALSE)
  if (!is.null(vl_all)) { write.csv(vl_all, file.path(sd_, sprintf("vs_lms_%s.csv", arm)), row.names = FALSE); cat("|ours - LMS| (cm):\n"); print(vl_all, digits = 3, row.names = FALSE) }
  if (!is.null(vp_all)) { write.csv(vp_all, file.path(sd_, sprintf("vs_paper_%s.csv", arm)), row.names = FALSE); cat("|ours - paper fit| (cm):\n"); print(vp_all, digits = 3, row.names = FALSE) }
  fb <- function(s) paste(sprintf("%.3f", fits$frac_below[fits$sex == s]), collapse = ", ")
  summary_lines <- c(summary_lines, sprintf("[%s] (scale %s, n = %s in the prior, kappa %g)", arm, Ra[[1]]$scale, Ra[[1]]$n_prior, Ra[[1]]$kappa),
    sprintf("1. Fraction below (tau .1/.3/.5/.7/.9): boys %s; girls %s.", fb("boy"), fb("girl")),
    sprintf("2. lambda / ell_n median %.2f-%.2f, floor share %.2f-%.2f; acceptance %.2f-%.2f; ESS of log lambda %.0f-%.0f (of %d retained).",
      min(fits$lambda_over_ell), max(fits$lambda_over_ell), min(fits$floor_share), max(fits$floor_share), min(fits$acc_post), max(fits$acc_post),
      min(fits$ess_log_lambda), max(fits$ess_log_lambda), fits$iter[1] - fits$burn[1]),
    sprintf("3. Crossings of the posterior-mean curves: boys %s of %s, girls %s of %s adjacent comparisons.", ncr["boy"], nco["boy"], ncr["girl"], nco["girl"]),
    sprintf("4. Max |ours - LMS| on ages 1-18: boys %.2f cm, girls %.2f cm (ends in vs_lms_%s.csv).", lmsmax["boy"], lmsmax["girl"], arm),
    sprintf("5. Run time per fit %.1f-%.1f min (%s).", min(fits$fit_minutes), max(fits$fit_minutes), fits$cpu[1]))
}
writeLines(summary_lines, file.path(sd_, "summary.txt")); cat("\n", summary_lines, sep = "\n")
