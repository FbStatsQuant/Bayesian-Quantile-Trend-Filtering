# E-21 units check of the full fit() (HQ 2e1066b): VS, n = 1000, tau = 0.5, Normal noise; y vs c*y, internal rescaling on/off.
# Usage: Rscript fit_units_one.R CODE_DIR OUT_DIR RESCALE(0/1) C
a <- commandArgs(TRUE); code <- a[1]; out <- a[2]; resc <- a[3] == "1"; c_ <- as.numeric(a[4])
source(file.path(code, "engineering/E21_Hier_Lambda/e21_run.R")); e21_load_sampler(code); source(file.path(code, "engineering/E21_Hier_Lambda/fit.R"))
d <- e21_make_data("VS", 1000L, 1L, 0.5, noise = "normal")
t0 <- Sys.time(); f <- fit_core(d$x, c_ * d$y, 0.5, 2L, rescale = resc); f$wall <- as.numeric(difftime(Sys.time(), t0, units = "secs")); f$truth <- c_ * d$truth
saveRDS(f, file.path(out, sprintf("VS_resc%d_y%g.rds", resc, c_)))
cat(sprintf("rescale %d y x%g | %.1f min | doublings %d | rhat max %.3f | ESS min %.0f | psi med %.3g | sigma med %.4g | D2 %.3e | msg: %s\n", resc, c_, f$wall / 60,
  f$settings$doublings, f$settings$rhat_max, f$settings$ess_min_curve, f$settings$psi_median, f$settings$sigma_median, mean((f$curve - f$truth)^2) / c_^2,
  paste(f$message, collapse = " ")))
