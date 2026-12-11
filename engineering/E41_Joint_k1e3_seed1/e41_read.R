# E41 reader (Felipe 12-10 via HQ). Usage (NOTS compute node, from the run folder):
#   Rscript --vanilla e41_read.R JOINT_READ OUT MANIFEST SUMMARY_DIR
# Reuses read_run() and the diagnostics of E30's joint_read.R (ab33d2c3) unchanged: the file is evaluated up to, not including, its main
# block (the D1-D4 gates need 5 seeds and OLD/IND fits, and HQ ruled that no mixing criterion gates E41). Adds per (design, level):
# lambda median / ell_n, floor share (pooled share of retained lambda draws < 1.01 ell_n, as recorded by joint_run.R), and per-chain min gaps.
a <- commandArgs(trailingOnly = TRUE); stopifnot(length(a) == 4L)
jr <- a[1]; out <- a[2]; man_f <- a[3]; sdir <- a[4]; dir.create(sdir, showWarnings = FALSE, recursive = TRUE)
src <- readLines(jr); cut <- grep("^M <- read_run\\(", src); stopifnot(length(cut) == 1L)
commandArgs <- function(trailingOnly = TRUE) c(out, man_f, "e41")             # satisfies joint_read.R's argument check
eval(parse(text = src[seq_len(cut - 1L)]), envir = globalenv())
M <- read_run(out, man_f)
write.csv(M$chains, file.path(sdir, "e41_chains.csv"), row.names = FALSE)
F <- M$fits
# floor share and lambda / ell_n, pooled over the chains of each fit
man <- rd(man_f); ex <- do.call(rbind, lapply(split(man, paste(man$baseline, man$noise)), function(mk) {
  rr <- lapply(file.path(out, paste0(mk$task, ".rds")), function(f) if (file.exists(f)) readRDS(f) else NULL)
  if (any(vapply(rr, function(r) is.null(r) || !is.na(r$error), TRUE))) return(NULL)
  ell <- rr[[1]]$ell; J <- length(rr[[1]]$taus)
  do.call(rbind, lapply(seq_len(J), function(j) { L <- unlist(lapply(rr, function(r) r$lambda_post[, j]))
    data.frame(baseline = mk$baseline[1], noise = mk$noise[1], level = j, ell_n = ell, lambda_med_over_ell = median(L) / ell,
               floor_share = mean(L < 1.01 * ell), floor_share_c0 = rr[[1]]$share_below_1.01ell[j], floor_share_c1 = rr[[2]]$share_below_1.01ell[j],
               min_gap_draws = min(vapply(rr, `[[`, 0, "min_gap_draws")), min_gap_sweeps = min(vapply(rr, `[[`, 0, "min_gap_sweeps")),
               fit_seconds_c0 = rr[[1]]$seconds, fit_seconds_c1 = rr[[2]]$seconds) })) }))
F <- merge(F, ex, by = c("baseline", "noise", "level"), all.x = TRUE); F <- F[order(F$baseline, F$noise, F$level), ]
write.csv(F, file.path(sdir, "e41_fits.csv"), row.names = FALSE)
Q <- reshape(F[, c("baseline", "noise", "tau", "mse")], idvar = c("baseline", "noise"), timevar = "tau", direction = "wide")
write.csv(Q, file.path(sdir, "e41_quick_mse.csv"), row.names = FALSE)
print(M$chains[, c("task", "status", "min_gap_draws", "min_gap_sweeps", "n_z_guard", "seconds")])
options(width = 200); print(Q, row.names = FALSE, digits = 4)
print(F[, c("baseline", "noise", "tau", "mse", "coverage", "rhat_max", "essb_theta_med", "acc_post", "lambda_med_over_ell", "floor_share", "seconds_total")], row.names = FALSE, digits = 3)
