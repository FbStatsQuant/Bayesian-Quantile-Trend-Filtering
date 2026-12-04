# E33 data freeze for the Sunday cycle: generate every replication once, with the paper's generator, and save it, so that every method fits the
# same data. For NOTS (data_freeze.slurm). NOT YET RUN. Usage (from the run folder):
#   Rscript --vanilla code/E31_Engines/data_freeze.R RUN_DIR CELL GEN_SRC GEN_SHA256
#   CELL       = 1..18, one (baseline, noise, n) cell: baseline in VS, S (slowest), noise in Normal, Beta, Mixed, n in 500, 1000, 2000 (fastest)
#   GEN_SRC    = the paper's generator file, experiments/interior_quantiles/individual_nots_20261003/source/Individual_Sampler_PMALA_Augmented.R
#                (staged under code/); only the simulate_data definition is parsed out and evaluated, the rest of the file is not run
#   GEN_SHA256 = its expected sha256 (refuses to run on any other file)
# Design (HQ E33): 3 noises x 5 taus x n 500, 1000, 2000 x VS, S x seeds 1:100 = 9,000 datasets. Seed convention of config_cycle.R and
# common_cycle.R: data seed = s for replication s (simulate_data sets Mersenne-Twister / Inversion / Rejection and set.seed(s)).
# The response y of simulate_data does not depend on tau (the RNG draws come before tau is used) and the truth does not depend on the seed;
# both are asserted here. So the 9,000 datasets are stored as 1,800 responses plus 90 truth curves: one file per cell,
#   RUN_DIR/data_freeze/<baseline>/<noise>/n_NNNN.rds = list(y = n x 100 matrix (columns seed_001..seed_100), truth = n x 5 (columns "0.05".."0.95"),
#                                                         baseline, x, seeds, taus, cell, generator text and sha256, checks, created_utc)
# Check against the cycle workers: for every (seed, tau) of the cell, simulate_data(s, n, tau, baseline, noise) (the paper) and
# simulate_extreme(s, n, baseline, noise, taus) (common_cycle.R, what worker_admm_cycle.R and worker_onizuka_cycle.R call) must give identical
# y, baseline and truth, and the frozen y and truth must be identical to them. data_freeze_check.R also compares the y and truth that
# finished worker tasks saved with the freeze.
options(warn = 1)
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 4L)
run_root <- normalizePath(args[1], mustWork = TRUE); cell <- as.integer(args[2]); gen_src <- args[3]; gen_sha <- args[4]
code_root <- file.path(run_root, "code")
source(file.path(code_root, "E31_Engines", "config_cycle.R")); source(file.path(code_root, "E31_Engines", "common_cycle.R"))
validate_config(cfg, production = TRUE)
cells <- expand.grid(n = cfg$ns, noise = cfg$noises, baseline = cfg$baselines, stringsAsFactors = FALSE)
stopifnot(nrow(cells) == 18L, !is.na(cell), cell %in% seq_len(nrow(cells)), identical(cfg$seeds, 1:100), length(cfg$taus) == 5L)
cl <- cells[cell, ]; n <- as.integer(cl$n); b <- cl$baseline; nz <- cl$noise; taus <- cfg$taus; seeds <- cfg$seeds
sha <- sub(" .*", "", system2("sha256sum", shQuote(gen_src), stdout = TRUE))
if (!identical(sha, gen_sha)) stop("generator file ", gen_src, " has sha256 ", sha, ", expected ", gen_sha)
defs <- parse(gen_src, keep.source = FALSE)
gen <- Filter(function(e) is.call(e) && identical(e[[1L]], quote(`<-`)) && identical(e[[2L]], quote(simulate_data)), as.list(defs))
stopifnot(length(gen) == 1L)
ref_env <- new.env(parent = globalenv()); eval(gen[[1L]], ref_env); simulate_data <- ref_env$simulate_data
cat(sprintf("[%s] cell %d: baseline %s, noise %s, n = %d; %d seeds x %d taus\n", utc(), cell, b, nz, n, length(seeds), length(taus)))
Y <- matrix(NA_real_, n, length(seeds), dimnames = list(NULL, sprintf("seed_%03d", seeds)))
TR <- matrix(NA_real_, n, length(taus), dimnames = list(NULL, tau_label(taus)))
base <- NULL; x <- NULL; n_checked <- 0L
for (s in seeds) {
  w <- simulate_extreme(s, n, b, nz, taus)                     # the cycle workers' generator
  for (t in taus) {
    r <- simulate_data(s, n, t, b, nz)                         # the paper's generator
    stopifnot("paper and worker generators differ (y)" = identical(r$y, w$y),
              "paper and worker generators differ (truth)" = identical(r$truth, unname(w$truth[, tau_label(t)])),
              "paper and worker generators differ (baseline)" = identical(r$baseline, w$baseline), identical(r$x, w$x))
    if (t == taus[1]) Y[, sprintf("seed_%03d", s)] <- r$y else stopifnot("y depends on tau" = identical(Y[, sprintf("seed_%03d", s)], r$y))
    if (s == seeds[1]) TR[, tau_label(t)] <- r$truth else stopifnot("truth depends on the seed" = identical(TR[, tau_label(t)], r$truth))
    n_checked <- n_checked + 1L
  }
  if (is.null(base)) { base <- w$baseline; x <- w$x } else stopifnot(identical(base, w$baseline))
}
stopifnot(all(is.finite(Y)), all(is.finite(TR)), n_checked == length(seeds) * length(taus), !anyDuplicated(t(Y)))
out_dir <- file.path(run_root, "data_freeze", b, nz); dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
out <- file.path(out_dir, sprintf("n_%04d.rds", n))
if (file.exists(out)) stop("refusing to overwrite ", out)
frz <- list(schema = "e33_data_freeze_v1", cell = list(baseline = b, noise = nz, n = n), seeds = seeds, taus = taus,
  y = Y, truth = TR, baseline = base, x = x,
  seed_convention = "replication s = data seed s: simulate_data(seed = s, n, tau, baseline, noise); y does not depend on tau; truth does not depend on s",
  generator = list(file = gen_src, sha256 = sha, simulate_data = deparse(gen[[1L]])),
  worker_generator_sha256 = system2("sha256sum", shQuote(file.path(code_root, "E31_Engines", "common_cycle.R")), stdout = TRUE),
  checks = list(paper_vs_worker_identical_cases = n_checked, y_tau_invariant = TRUE, truth_seed_invariant = TRUE),
  created_utc = utc(), host = Sys.info()[["nodename"]], R = R.version.string,
  slurm = Sys.getenv(c("SLURM_JOB_ID", "SLURM_ARRAY_JOB_ID", "SLURM_ARRAY_TASK_ID")))
atomic_rds(frz, out)
cat(sprintf("FREEZE_OK cell %d %s/%s/n_%04d: %d (seed, tau) datasets identical between simulate_data and simulate_extreme; %s, %.0f bytes\n",
            cell, b, nz, n, n_checked, out, file.size(out)))
