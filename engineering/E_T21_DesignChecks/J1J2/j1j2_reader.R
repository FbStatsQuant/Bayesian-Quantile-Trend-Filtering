# E-T21-J1J2 reader. Usage: Rscript --vanilla j1j2_reader.R OUT_DIR
# Combines the 34 task files in OUT_DIR into j1_table.csv, j2_q_stats.csv, j2_exceedance.csv, j2_vstar.csv, j1j2_plots.pdf,
# j1j2_checks.csv and j1j2_report.txt, and prints PASS or FAIL for each check the dossier names (CHECK_DOSSIER.md section 4, J1 and J2).
# Check names starting with J1 or J2 are dossier checks; names starting with INT are internal consistency checks of this job.
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) >= 1L)
.here <- local({ a <- grep("^--file=", commandArgs(FALSE), value = TRUE); dirname(normalizePath(sub("^--file=", "", a[[1L]]))) })
source(file.path(.here, "j1j2_common.R"))
out <- args[1]; stopifnot(dir.exists(out))
sink(file.path(out, "j1j2_report.txt"), split = TRUE)
cat(sprintf("E-T21-J1J2 reader, %s, R %s\n\n", format(Sys.time(), "%Y-%m-%d %H:%M:%S"), getRversion()))

chk <- data.frame(check = character(), item = character(), pass = logical(), detail = character(), stringsAsFactors = FALSE)
add_many <- function(check, item, pass, detail = "") {
  if (!length(pass)) return(invisible(NULL))
  chk <<- rbind(chk, data.frame(check = check, item = item, pass = as.logical(pass), detail = rep_len(detail, length(pass)), stringsAsFactors = FALSE))
}
sig6 <- function(df) { num <- vapply(df, is.numeric, NA); df[num] <- lapply(df[num], signif, 6); df }

# ---- J1 ------------------------------------------------------------------------------------------------------------------------
j1f <- file.path(out, "j1_raw.rds")
if (!file.exists(j1f)) stop("j1_raw.rds is missing: task 1 (J1) did not finish")
j1 <- readRDS(j1f)$table
j1 <- j1[order(match(j1$family, NOISES), match(j1$tau, TAUS)), ]
phi <- j1$phi_z; fam <- j1$family; tt <- j1$tau
bnd_beta <- 11 / 12 * tt * (1 - tt)
j1$ref_h_lo <- ifelse(fam == "Normal", phi / 3, ifelse(fam == "Mixed", 0.6782 * phi, 0))
j1$ref_h_hi <- ifelse(fam == "Normal", phi / 3, ifelse(fam == "Mixed", 0.7072 * phi + 0.0223, bnd_beta))
j1$ref_m_lo <- ifelse(fam == "Normal", phi / 2, NA_real_)
j1$ref_m_hi <- ifelse(fam == "Normal", phi / 2, ifelse(fam == "Mixed", 0.7072 * phi + 0.0223, bnd_beta))
sl <- ifelse(fam == "Normal", 1e-8, 0) * phi + 1e-12            # relative 1e-8 for the exact Gaussian identities; 1e-12 slack otherwise
j1$ok_h <- j1$h >= j1$ref_h_lo - sl & j1$h <= j1$ref_h_hi + sl
j1$ok_m <- (is.na(j1$ref_m_lo) | j1$mbar >= j1$ref_m_lo - sl) & j1$mbar <= j1$ref_m_hi + sl
lab <- sprintf("tau=%.2f", tt)
sel <- function(f) fam == f
add_many("J1 Normal: h_tau = phi(z)/3",                         lab[sel("Normal")], j1$ok_h[sel("Normal")])
add_many("J1 Normal: mbar_tau = phi(z)/2",                      lab[sel("Normal")], j1$ok_m[sel("Normal")])
add_many("J1 Mixed: h_tau in [0.6782 phi, 0.7072 phi + 0.0223]", lab[sel("Mixed")],  j1$ok_h[sel("Mixed")])
add_many("J1 Mixed: mbar_tau <= 0.7072 phi + 0.0223",           lab[sel("Mixed")],  j1$ok_m[sel("Mixed")])
add_many("J1 Beta: h_tau <= (11/12) tau (1 - tau)",             lab[sel("Beta")],   j1$ok_h[sel("Beta")])
add_many("J1 Beta: mbar_tau <= (11/12) tau (1 - tau)",          lab[sel("Beta")],   j1$ok_m[sel("Beta")])
add_many("INT J1: adaptive quadrature agrees with midpoint rule on 1e5 points (rel 1e-8)", paste(fam, lab), abs(j1$h - j1$h_midpoint) / j1$h < 1e-8)
add_many("INT J1: closed form of m(u) agrees with direct integral of rho_tau (rel 1e-7)",   paste(fam, lab), j1$direct_relerr < 1e-7)
add_many("INT J1: integrate() finished without a warning message",                           paste(fam, lab), j1$h_msg == "OK")

j1t <- data.frame(family = fam, tau = tt, z_tau = j1$z_tau, phi_z = phi, h_tau = j1$h, mbar_tau = j1$mbar, u_at_max = j1$u_at_max,
                  h_over_sigma1 = j1$h / 1, h_over_sigma0p15 = j1$h / SIG0, mbar_over_sigma1 = j1$mbar / 1, mbar_over_sigma0p15 = j1$mbar / SIG0,
                  ref_h_lo = j1$ref_h_lo, ref_h_hi = j1$ref_h_hi, ref_mbar_hi = j1$ref_m_hi,
                  check_h = ifelse(j1$ok_h, "PASS", "FAIL"), check_mbar = ifelse(j1$ok_m, "PASS", "FAIL"), stringsAsFactors = FALSE)
write.csv(sig6(j1t), file.path(out, "j1_table.csv"), row.names = FALSE)
cat("## J1: h_tau = int_0^1 m(u) du and mbar_tau = max_u m(u), six significant digits (sigma0 = 1 and 0.15)\n")
print(sig6(j1t[, c("family", "tau", "h_tau", "mbar_tau", "h_over_sigma1", "h_over_sigma0p15", "check_h", "check_mbar")]), row.names = FALSE)
cat("\n")

# ---- J2 ------------------------------------------------------------------------------------------------------------------------
exp_files <- as.vector(outer(NOISES, TAUS, function(a, b) sprintf("j2_%s_t%.2f.rds", a, b)))
have <- file.exists(file.path(out, exp_files))
add_many("INT J2: all 33 (noise, tau) task files present", exp_files, have)
qrows <- list(); erows <- list(); vrows <- list(); good <- logical(0)
for (f in exp_files[have]) {
  r <- readRDS(file.path(out, f))
  okr <- isTRUE(r$M == M_DEFAULT) && isTRUE(r$selftest) && isTRUE(all(r$n_grid == N_GRID)) && isTRUE(all(r$seeds == c(SEED0 + 1L, SEED0 + M_DEFAULT))) &&
         isTRUE(all(is.finite(unlist(r$Q)))) && isTRUE(all(is.finite(r$Vstar)))
  good[f] <- okr
  if (!okr) next
  sel1 <- j1$family == r$noise & abs(j1$tau - r$tau) < 1e-9
  h <- j1$h[sel1]; mb <- j1$mbar[sel1]; hs <- h / SIG0; ms <- mb / SIG0
  for (b in BASELINES) for (j in seq_along(N_GRID)) {
    n <- N_GRID[j]; q <- r$Q[[b]][, j]; qs <- q / SIG0
    st <- c(mean(q), sd(q), unname(quantile(q, 0.95)), unname(quantile(q, 0.99)), max(q))
    qrows[[length(qrows) + 1L]] <- data.frame(baseline = b, noise = r$noise, tau = r$tau, n = n, M = r$M, h_tau = h, h_over_sigma0 = hs,
      mu_exact_raw = r$mu_exact[[j]], mean_raw = st[1], sd_raw = st[2], q95_raw = st[3], q99_raw = st[4], max_raw = st[5],
      mean_s0 = st[1] / SIG0, sd_s0 = st[2] / SIG0, q95_s0 = st[3] / SIG0, q99_s0 = st[4] / SIG0, max_s0 = st[5] / SIG0,
      mean_over_limit = st[1] / h, z_vs_exact = (st[1] - r$mu_exact[[j]]) / (st[2] / sqrt(r$M)), stringsAsFactors = FALSE)
    thr <- c(1.02 * hs, 1.05 * hs, 1.13 * hs, ms + 0.1 / SIG0)         # thresholds in sigma0 units; the last is (mbar + 0.1) / sigma0
    fr <- vapply(thr, function(t) mean(qs > t), 0)
    erows[[length(erows) + 1L]] <- data.frame(baseline = b, noise = r$noise, tau = r$tau, n = n, M = r$M, h_over_sigma0 = hs, mbar_over_sigma0 = ms,
      thr_1.02h = thr[1], thr_1.05h = thr[2], thr_1.13h = thr[3], thr_mbar_plus_0.1 = thr[4],
      freq_1.02h = fr[1], freq_1.05h = fr[2], freq_1.13h = fr[3], freq_mbar_plus_0.1 = fr[4], stringsAsFactors = FALSE)
    rad <- unname(RADIUS[paste(b, r$noise, sep = ".")])
    vrows[[length(vrows) + 1L]] <- data.frame(baseline = b, noise = r$noise, tau = r$tau, n = n, Vstar = r$Vstar[b, j], radius = rad,
      ratio = r$Vstar[b, j] / rad, below_radius = r$Vstar[b, j] <= rad, stringsAsFactors = FALSE)
  }
}
add_many("INT J2: task files complete (M = 1000, seeds 100001-101000, 7 values of n, self-test passed, finite)", names(good), good)
if (!length(vrows)) stop("no usable J2 task file")
qs_df <- do.call(rbind, qrows); ex_df <- do.call(rbind, erows); vs_df <- do.call(rbind, vrows)
add_many("J2 part (1): V* below the radius of dossier section 3.1", sprintf("%s %s tau=%.2f n=%d", vs_df$baseline, vs_df$noise, vs_df$tau, vs_df$n), vs_df$below_radius)
add_many("INT J2: mean of Q*/n within 5 standard errors of the exact mean (1/n) sum m(i/n)", sprintf("%s %s tau=%.2f n=%d", qs_df$baseline, qs_df$noise, qs_df$tau, qs_df$n), abs(qs_df$z_vs_exact) < 5)
write.csv(sig6(qs_df), file.path(out, "j2_q_stats.csv"), row.names = FALSE)
write.csv(sig6(ex_df), file.path(out, "j2_exceedance.csv"), row.names = FALSE)
write.csv(sig6(vs_df), file.path(out, "j2_vstar.csv"), row.names = FALSE)

cat("## J2 part (1): V* (k = 2) over the eleven levels, against the paper's tab:ass:tv range and the certified radius\n")
paper <- list("500"   = c(VS.Normal = "7275.6", VS.Beta = "7282.9-7310.8", VS.Mixed = "7275.5-7275.9", S.Normal = "156.4", S.Beta = "141.8-177.1", S.Mixed = "156.3-156.6"),
              "16000" = c(VS.Normal = "7282.8", VS.Beta = "7290.6-7319.5", VS.Mixed = "7282.7-7283.1", S.Normal = "157.9", S.Beta = "143.5-179.2", S.Mixed = "157.8-158.1"))
for (nn in c(500L, 16000L)) for (b in BASELINES) for (nz in NOISES) {
  s <- vs_df[vs_df$n == nn & vs_df$baseline == b & vs_df$noise == nz, ]
  key <- paste(b, nz, sep = ".")
  cat(sprintf("n=%5d  %-2s %-6s  this run %9.2f - %9.2f   paper %-15s  radius %8.1f   max V*/radius %.4f\n", nn, b, nz, min(s$Vstar), max(s$Vstar), paper[[as.character(nn)]][[key]], RADIUS[[key]], max(s$ratio)))
}
cat("\n## J2 part (2): exceedance frequencies of Q*/n (VS rows; the S rows use the same draws), mean and max over the eleven levels\n")
exv <- ex_df[ex_df$baseline == "VS", ]
for (nz in NOISES) for (nn in c(250L, 1000L, 4000L, 16000L)) {
  s <- exv[exv$noise == nz & exv$n == nn, ]
  cat(sprintf("%-6s n=%5d  P(Q*/n > 1.02 h/s0): mean %.3f max %.3f | 1.05: mean %.3f max %.3f | 1.13: mean %.3f max %.3f | (mbar+0.1)/s0: mean %.3f max %.3f\n", nz, nn,
              mean(s$freq_1.02h), max(s$freq_1.02h), mean(s$freq_1.05h), max(s$freq_1.05h), mean(s$freq_1.13h), max(s$freq_1.13h),
              mean(s$freq_mbar_plus_0.1), max(s$freq_mbar_plus_0.1)))
}

# ---- plots -----------------------------------------------------------------------------------------------------------------------
pal <- setNames(rainbow(length(TAUS), end = 0.8), as.character(TAUS))
ncol3 <- c(Normal = "#1b7837", Beta = "#b2182b", Mixed = "#2166ac")
pdf(file.path(out, "j1j2_plots.pdf"), width = 10, height = 7)
op <- par(mfrow = c(1, 2), mar = c(4.2, 4.5, 2.5, 1))
for (b in BASELINES) {
  s <- vs_df[vs_df$baseline == b, ]
  plot(range(N_GRID), range(c(s$ratio, 1)), type = "n", log = "x", xlab = "n", ylab = "V* / certified radius", main = sprintf("%s: V* / radius, all 11 levels", b))
  for (nz in NOISES) for (tau in TAUS) { z <- s[s$noise == nz & s$tau == tau, ]; lines(z$n, z$ratio, col = ncol3[[nz]], type = "b", pch = 20, cex = 0.4) }
  abline(h = 1, lty = 3); legend("bottomright", NOISES, col = ncol3, lty = 1, bty = "n")
}
par(mfrow = c(1, 3))
qv <- qs_df[qs_df$baseline == "VS", ]; qv$q99_over_limit <- qv$q99_raw / qv$h_tau
for (nz in NOISES) {
  s <- qv[qv$noise == nz, ]
  plot(range(N_GRID), range(c(s$mean_over_limit, s$q99_over_limit, 1, 1.13)), type = "n", log = "x", xlab = "n", ylab = "Q*/n divided by its limit h_tau/sigma0",
       main = sprintf("%s: mean (solid), q99 (dashed)", nz))
  abline(h = c(1, 1.02, 1.05, 1.13), lty = 3, col = "grey50")
  for (tau in TAUS) { z <- s[s$tau == tau, ]; lines(z$n, z$mean_over_limit, col = pal[[as.character(tau)]], type = "b", pch = 20, cex = 0.4); lines(z$n, z$q99_over_limit, col = pal[[as.character(tau)]], lty = 2) }
  if (nz == NOISES[1]) legend("topright", sprintf("%.2f", sort(TAUS)), col = pal[as.character(sort(TAUS))], lty = 1, bty = "n", cex = 0.6, ncol = 2, title = "tau")
}
par(mfrow = c(3, 3), mar = c(4.2, 4.5, 2.5, 1))
for (cl in c("freq_1.05h", "freq_1.13h", "freq_mbar_plus_0.1")) for (nz in NOISES) {
  s <- exv[exv$noise == nz, ]
  plot(range(N_GRID), c(0, max(0.05, s[[cl]])), type = "n", log = "x", xlab = "n", ylab = "frequency", main = sprintf("%s: %s", nz, sub("freq_", "P(Q*/n > ", paste0(cl, ")"))))
  for (tau in TAUS) { z <- s[s$tau == tau, ]; lines(z$n, z[[cl]], col = pal[[as.character(tau)]], type = "b", pch = 20, cex = 0.4) }
}
par(op); invisible(dev.off())

# ---- check report ------------------------------------------------------------------------------------------------------------------
write.csv(chk, file.path(out, "j1j2_checks.csv"), row.names = FALSE)
cat("\n## Checks (PASS only if every item passes)\n")
for (ck in unique(chk$check)) {
  s <- chk[chk$check == ck, ]; ok <- all(s$pass)
  cat(sprintf("%s  %s  [%d/%d]%s\n", if (ok) "PASS" else "FAIL", ck, sum(s$pass), nrow(s), if (ok) "" else paste0("  failing: ", paste(head(s$item[!s$pass], 12), collapse = "; "))))
}
dos <- !grepl("^INT", chk$check)
cat(sprintf("\nDOSSIER CHECKS (J1, J2 part 1): %s   INTERNAL CHECKS: %s\n", if (all(chk$pass[dos])) "ALL PASS" else "SOME FAIL", if (all(chk$pass[!dos])) "ALL PASS" else "SOME FAIL"))
cat("Exceedance frequencies and Q*/n statistics are reported as numbers in j2_exceedance.csv and j2_q_stats.csv (no pass/fail).\n")
cat("Files in ", out, ": j1_table.csv j2_q_stats.csv j2_exceedance.csv j2_vstar.csv j1j2_plots.pdf j1j2_checks.csv j1j2_report.txt\n", sep = "")
sink()
