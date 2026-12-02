# E-21 adviser "fable": table of every saved fit in out/ (ESS per 20k kept draws unless the fit is shorter; see columns sweeps/burn).
fs <- list.files("/home/fb31/bqtf-wt-e21/engineering/E21_Hier_Lambda/advisers/fable/out", "\\.rds$", full.names = TRUE)
R <- lapply(fs, readRDS); names(R) <- vapply(R, function(r) r$tag, "")
f0 <- function(v) paste(sprintf("%.0f", v), collapse = "/")
tab <- do.call(rbind, lapply(R, function(r) { m <- r$modes; data.frame(tag = r$tag, arm = r$arm, n = r$n, cap = r$cap, block = r$block, q = r$q, keep = r$sweeps - r$burn,
  sec = round(r$seconds), acc = round(r$acc_post, 3), delta = signif(r$delta_final, 3), lam_med = signif(r$lambda_q[3], 3), lam_lo = signif(r$lambda_q[1], 3), lam_hi = signif(r$lambda_q[5], 3),
  null_ess = f0(r$null_ess), m4_10 = f0(range(m$ess[4:10])), m11_40 = f0(range(m$ess[11:40])), m41_80 = f0(range(m$ess[41:80])), rough = f0(m$ess[m$j %in% c(200, 400, 800)]),
  comp = f0(c(r$comp_ess_med, r$comp_ess_min)), theta = f0(c(r$theta_ess_med, r$theta_ess_min)), SD = round(r$SD_ess), d2 = round(r$d2_ess), loglam = round(r$lambda_ess), sig = round(r$sigma_ess),
  d2_mean = signif(r$d2_mean, 3), d2_pm = signif(r$d2_postmean, 3), null_sd = paste(sprintf("%.3f", r$null_sd), collapse = "/"),
  d2_per_s = round(r$d2_ess / r$seconds, 3), nullmin_per_s = round(min(r$null_ess) / r$seconds, 4), thmin_per_s = round(r$theta_ess_min / r$seconds, 4)) }))
options(width = 400); print(tab, row.names = FALSE)
for (r in R) { cat(sprintf("\n-- %s: acceptance by decile of lambda (median lambda of the decile : mean acceptance)\n   ", r$tag))
  cat(paste(sprintf("%.2g:%.2f", r$lam_dec, r$acc_by_lam), collapse = "  "), "\n") }
jj <- c(1:12, 15, 20, 25, 30, 40, 50, 60, 80, 100, 200, 400, 800)
cat("\n-- ESS by mode index j (modes = eigenvectors of D'D by increasing eigenvalue; 1-3 = null space)\n")
E <- sapply(R, function(r) { m <- r$modes; round(m$ess[match(jj, m$j)]) }); print(cbind(j = jj, E))
cat("\n-- posterior sd of the mode coordinate, by mode index\n")
S <- sapply(R, function(r) { m <- r$modes; signif(m$sd[match(jj, m$j)], 3) }); print(cbind(j = jj, S))
cat("\n-- mean |per-sweep move| / sd, by mode index\n")
M <- sapply(R, function(r) { m <- r$modes; signif(m$move[match(jj, m$j)], 2) }); print(cbind(j = jj, M))
cat("\n-- half-chain means of mode coordinates 1-10 (h1 | h2), in units of the pooled sd\n")
for (r in R) { m <- r$modes[1:10, ]; cat(sprintf("%-22s %s\n", r$tag, paste(sprintf("%+.2f|%+.2f", m$h1 / m$sd, m$h2 / m$sd), collapse = "  "))) }
