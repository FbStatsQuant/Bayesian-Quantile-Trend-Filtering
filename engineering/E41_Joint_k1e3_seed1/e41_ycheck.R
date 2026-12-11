# E41: confirm E41 seed-1 data equal validation A seed-1 data (same joint_run.R generator), per design: identical() on y and truth from the .rds files.
# Usage: Rscript --vanilla e41_ycheck.R E41_OUT VALA_OUT
a <- commandArgs(trailingOnly = TRUE)
for (b in c("VS", "S")) for (z in c("Normal", "Mixed", "Beta")) {
  e <- readRDS(file.path(a[1], sprintf("e41_%s_%s_s1_c0.rds", b, z))); v <- readRDS(file.path(a[2], sprintf("A_e30_%s_%s_s001_c0.rds", b, z)))
  cat(sprintf("%s %s: y %s | truth %s | ell E41 %.1f valA %.1f\n", b, z, if (identical(e$y, v$y)) "IDENTICAL" else "DIFFER", if (identical(e$truth, v$truth)) "IDENTICAL" else "DIFFER", e$ell, v$ell)) }
