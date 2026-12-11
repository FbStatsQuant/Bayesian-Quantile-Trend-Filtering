# E42 engine check (NOTS compute node). Usage: Rscript --vanilla e42_engine_check.R CODE_NEW CODE_OLD
#   CODE_NEW / CODE_OLD: snapshot roots holding engineering/E31_Engines/ at the E42 commit and at the pre-E42 commit (38efd799-era engine).
# (1) switches OFF: the new qtf_ebic_path must return a result identical() to the old one (same path data frame, est and every field).
# (2) switches ON (config_overlay_admm_fix.R): report path changes on two seed-1 cells with known problems:
#     S Beta n=500 tau=0.50 (top pick + 1 failed point), S Mixed n=1000 tau=0.95 (1 failed point).
a <- commandArgs(trailingOnly = TRUE); new <- a[1]; old <- a[2]
e31n <- file.path(new, "engineering", "E31_Engines"); e31o <- file.path(old, "engineering", "E31_Engines")
source(file.path(e31n, "config_cycle.R")); source(file.path(e31n, "common_cycle.R")); validate_config(cfg, production = TRUE)
envo <- new.env(); sys.source(file.path(e31o, "qtf_lp_ebic_cycle.R"), envir = envo)
envn <- new.env(); sys.source(file.path(e31n, "qtf_lp_ebic_cycle.R"), envir = envn)
cfg_fix <- local({ cfg <- cfg; source(file.path(e31n, "config_overlay_admm_fix.R"), local = TRUE); cfg })
cells <- list(list(b = "S", z = "Beta", n = 500L, tau = 0.50), list(b = "S", z = "Mixed", n = 1000L, tau = 0.95))
for (cl in cells) {
  y <- simulate_extreme(1L, cl$n, cl$b, cl$z, cfg$taus)$y
  p <- envn$admm_effective_params(cfg, cl$n); po <- envo$admm_effective_params(cfg, cl$n); stopifnot(identical(p, po))
  t0 <- proc.time()[[3]]; fo <- envo$qtf_ebic_path(y, cl$tau, 2L, po); t1 <- proc.time()[[3]]; fn <- envn$qtf_ebic_path(y, cl$tau, 2L, p); t2 <- proc.time()[[3]]
  same <- identical(fo$path, fn$path) && identical(fo$est, fn$est) && identical(names(fo), names(fn)) &&
          all(vapply(names(fo), function(k) identical(fo[[k]], fn[[k]]), TRUE))
  cat(sprintf("[OFF] %s %s n=%d tau=%.2f: identical to the old engine: %s (old %.0f s, new %.0f s) | pick log lam %.1f df %d boundary %s failed %d\n",
              cl$b, cl$z, cl$n, cl$tau, same, t1 - t0, t2 - t1, log(fn$lambda), fn$df_selected, fn$boundary, fn$n_failed))
  pf <- envn$admm_effective_params(cfg_fix, cl$n); t3 <- proc.time()[[3]]; ff <- envn$qtf_ebic_path(y, cl$tau, 2L, pf); t4 <- proc.time()[[3]]
  cat(sprintf("[ON]  pick log lam %.1f df %d | boundary_fix %s | failed %d rescued %d | ext up %d down %d stop %s | %d grid points | %.0f s | est diff vs OFF (max abs) %.3g\n",
              log(ff$lambda), ff$df_selected, ff$boundary_fix, ff$n_failed, ff$n_rescued, ff$grid_ext$steps_up, ff$grid_ext$steps_down, ff$grid_ext$stop,
              nrow(ff$path), t4 - t3, max(abs(ff$est - fn$est))))
  print(ff$path[ff$path$rescued | log(ff$path$lambda) > 11.9, c("lambda", "status", "rescued", "iterations_total", "df", "ebic")], digits = 6)
  stopifnot(same)
}
cat("ENGINE CHECK DONE\n")
