# E47 data-identity check (HQ 12-11): for all 100 seeds x 6 designs x 6 levels, the data E47 fits (the generator joint_run.R and e47_run_ind.R use:
# experiments/interior_quantiles/individual_nots_20261003/source/Individual_Sampler_PMALA_Augmented.R simulate_data) must equal the data of the
# published Table 2/3 runs:
#   (B) the individual/Onizuka/ADMM extreme campaign generator: experiments/extreme_quantiles/packages/Extreme_Individual/common_extreme.R simulate_extreme
#       (E15: verified against the Oct 7 / Oct 21 archive hashes);
#   (C) the published joint campaign generator: experiments/extreme_quantiles/packages/Extreme_Joint_Sampler/source/Joint/Joint_Sampler_PMALA_Augmented.R;
#   (D) method/joint/Joint_Sampler_PMALA_Augmented.R (the generator joint_run.R cross-checks on every task).
# y: identical(). truth: identical() is reported; all.equal(tol 1e-10) is the gate (joint_run.R's own tolerance). Writes a per-(design, seed, tau) hash CSV.
# Usage (repo root, light: data generation only):  Rscript --vanilla engineering/E47_Extreme_Ours_n500/e47_ycheck.R . OUT_CSV
a <- commandArgs(trailingOnly = TRUE); root <- normalizePath(a[1], mustWork = TRUE)
gen_from <- function(path) { ex <- Filter(function(e) is.call(e) && identical(e[[1L]], quote(`<-`)) && identical(e[[2L]], quote(simulate_data)),
  as.list(parse(path, keep.source = FALSE))); stopifnot(length(ex) == 1L); env <- new.env(parent = globalenv()); eval(ex[[1L]], env); env$simulate_data }
genA <- gen_from(file.path(root, "experiments/interior_quantiles/individual_nots_20261003/source/Individual_Sampler_PMALA_Augmented.R"))
genC <- gen_from(file.path(root, "experiments/extreme_quantiles/packages/Extreme_Joint_Sampler/source/Joint/Joint_Sampler_PMALA_Augmented.R"))
genD <- gen_from(file.path(root, "method/joint/Joint_Sampler_PMALA_Augmented.R"))
envB <- new.env(parent = globalenv()); sys.source(file.path(root, "experiments/extreme_quantiles/packages/Extreme_Individual/common_extreme.R"), envir = envB)
TAUS <- c(.90, .93, .96, .97, .98, .99)
hv <- function(x) digest::digest(writeBin(as.double(x), raw(), size = 8L, endian = "little"), algo = "sha256", serialize = FALSE)
rows <- list(); bad <- 0L; n_y <- 0L; n_t_ident <- 0L; max_dt <- 0
for (b in c("VS", "S")) for (z in c("Normal", "Mixed", "Beta")) for (s in 1:100) {
  C <- genC(s, 500L, TAUS, b, z); D <- genD(s, 500L, TAUS, b, z)
  for (j in seq_along(TAUS)) {
    A <- genA(seed = s, n = 500L, tau = TAUS[j], baseline_id = b, noise_id = z)
    B <- envB$simulate_extreme(s, 500L, b, z, TAUS[j]); Bt <- unname(B$truth[, 1L])
    y_ok <- identical(A$y, B$y) && identical(A$y, C$y) && identical(A$y, D$y)
    tC <- unname(C$truth[, j]); tD <- unname(D$truth[, j])
    t_ident <- identical(A$truth, Bt) && identical(A$truth, tC) && identical(A$truth, tD)
    dt <- max(abs(A$truth - Bt), abs(A$truth - tC), abs(A$truth - tD)); max_dt <- max(max_dt, dt)
    ok <- y_ok && dt <= 1e-10 * max(1, max(abs(A$truth)))
    n_y <- n_y + y_ok; n_t_ident <- n_t_ident + t_ident; if (!ok) { bad <- bad + 1L; cat("MISMATCH", b, z, s, TAUS[j], "y", y_ok, "dtruth", dt, "\n") }
    rows[[length(rows) + 1L]] <- data.frame(baseline = b, noise = z, seed = s, tau = TAUS[j], y_sha256 = hv(A$y), truth_sha256 = hv(A$truth),
                                            y_identical_ABCD = y_ok, truth_identical_ABCD = t_ident, max_abs_truth_diff = dt)
  }
}
out <- do.call(rbind, rows); write.csv(out, a[2], row.names = FALSE)
# y does not depend on tau (one response per design and seed)
ys <- tapply(out$y_sha256, paste(out$baseline, out$noise, out$seed), function(v) length(unique(v)))
cat(sprintf("E47 ycheck: %d (design, seed, tau) cells; y identical A=B=C=D in %d; truth identical in %d (max |diff| %.3g); y constant over tau in %d/%d groups; FAILURES %d\n",
            nrow(out), n_y, n_t_ident, max_dt, sum(ys == 1L), length(ys), bad))
cat("hash CSV sha256", digest::digest(file = a[2], algo = "sha256"), "\n")
if (bad > 0L || any(ys != 1L)) quit(status = 1L)
