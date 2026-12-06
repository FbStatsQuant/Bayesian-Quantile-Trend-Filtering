# E30: build the validation manifests of VALIDATION_PLAN.md section 4 (and the staged production manifest).
# Usage: Rscript --vanilla engineering/E30_Joint/make_val_manifests.R <out folder>
args <- commandArgs(trailingOnly = TRUE); out <- if (length(args)) args[1] else "engineering/E30_Joint/manifests"
dir.create(out, showWarnings = FALSE, recursive = TRUE)
LEV <- "0.90;0.93;0.96;0.97;0.98;0.99"; levs <- c("0.90", "0.93", "0.96", "0.97", "0.98", "0.99")
des <- expand.grid(noise = c("Normal", "Beta", "Mixed"), baseline = c("VS", "S"), stringsAsFactors = FALSE)
row <- function(id, arm, sampler, b, nz, lev, seed, ch, iter = 30000L, burn = 10000L, thin = 5L)
  data.frame(task = id, arm = arm, sampler = sampler, baseline = b, n = 500L, noise = nz, levels = lev, data_seed = seed, chain = ch,
             iter = iter, burn = burn, thin = thin, stringsAsFactors = FALSE)
A <- list(); B <- list(); P <- list()
for (d in seq_len(nrow(des))) for (s in 1:5) for (ch in 0:3) {
  b <- des$baseline[d]; nz <- des$noise[d]
  A[[length(A) + 1L]] <- row(sprintf("A_e30_%s_%s_s%03d_c%d", b, nz, s, ch), "P2", "e30", b, nz, LEV, s, ch)
  A[[length(A) + 1L]] <- row(sprintf("A_old_%s_%s_s%03d_c%d", b, nz, s, ch), "OLD", "old", b, nz, LEV, s, ch) }
for (d in seq_len(nrow(des))) for (s in 1:5) for (l in levs) for (ch in 0:1) {
  b <- des$baseline[d]; nz <- des$noise[d]
  B[[length(B) + 1L]] <- row(sprintf("B_ind_%s_%s_s%03d_t%s_c%d", b, nz, s, sub("0.", "", l, fixed = TRUE), ch), "P2", "e30", b, nz, l, s, ch) }
for (d in seq_len(nrow(des))) for (s in 1:100) for (ch in 0:3) {
  b <- des$baseline[d]; nz <- des$noise[d]
  P[[length(P) + 1L]] <- row(sprintf("P_e30_%s_%s_s%03d_c%d", b, nz, s, ch), "P2", "e30", b, nz, LEV, s, ch) }
A <- do.call(rbind, A); B <- do.call(rbind, B); P <- do.call(rbind, P)
write.csv(A, file.path(out, "val_A.csv"), row.names = FALSE); write.csv(B, file.path(out, "val_B.csv"), row.names = FALSE)
for (k in seq_len(ceiling(nrow(P) / 480))) write.csv(P[((k - 1) * 480 + 1):min(k * 480, nrow(P)), ], file.path(out, sprintf("prod_%d.csv", k)), row.names = FALSE)
cat(sprintf("val_A %d tasks, val_B %d tasks, production %d tasks in %d files (staged only)\n", nrow(A), nrow(B), nrow(P), ceiling(nrow(P) / 480)))
