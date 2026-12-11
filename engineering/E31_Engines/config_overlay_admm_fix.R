# Overlay (E42, Felipe 12-10 via HQ): the ADMM grid and solver fix of engineering/E42_n4000_confirm/ADMM_FIX_RULE.md.
#   R1 rescue: a grid point failing both production attempts (eps 1e-9, 5,000 then 300,000 iterations) gets a third attempt with PIQP
#      preconditioner_scale_cost = TRUE (E33 variant iii), 300,000 iterations (Amendment A1; 50,000 in the E42 runs). Points production solves are unchanged.
#   R2 grid: the per-n base grid (unchanged; n = 4000 gets an explicit entry equal to the n >= 1000 grid) extended upward by 0.5 in log lambda
#      while the eBIC pick is the highest solved point with df > 0 (cap log lambda 20), downward while it is the lowest (cap -6).
# NOTE: validate_config(production = TRUE) rejects these fields (HQ O17/E34 pins variant (i) and the three grids); E42 applies this overlay
# to its ADMM tasks after validation. Production use (E39) needs HQ's amendment of that check.
cfg$admm$rescue_scale_cost <- TRUE
cfg$admm$piqp_rescue_max_iter <- 300000L   # Amendment A1 (HQ 12-11): was 50,000 in the E42 runs
cfg$admm$grid_extend <- TRUE
cfg$admm$grid_extend_max_log <- 20
cfg$admm$grid_extend_min_log <- -6
cfg$admm$lambda_log_grid_by_n[["4000"]] <- seq(1, 13, by = 0.5)
