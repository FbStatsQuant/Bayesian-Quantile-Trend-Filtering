# Check of the E33 data freeze (after data_freeze.slurm), and optionally of finished worker tasks against it. For NOTS. NOT YET RUN. Usage:
#   Rscript --vanilla code/E31_Engines/data_freeze_check.R RUN_DIR [TASK_RUN_ROOT ...]
#   RUN_DIR       = the run folder holding code/ and data_freeze/ (made by data_freeze.R)
#   TASK_RUN_ROOT = optional run folders with finished cycle tasks (tasks/<method>/...), e.g. the ADMM pilot folder: the y and truth that each
#                   finished task saved (what the worker generated and fitted) must be identical to the frozen y and truth of its replication.
# 1. All 18 cell files exist, with y n x 100 (seeds 1:100), truth n x 5 (the cycle taus), the generator sha256 the same in every file.
# 2. Spot check: simulate_extreme (the workers' generator, from this code/) reproduces the frozen y and truth for seeds 1, 50 and 100 of each cell.
# 3. Optional: every finished task's saved y and truth equal the freeze. Prints the storage of the freeze.
options(warn = 1)
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) >= 1L)
run_root <- normalizePath(args[1], mustWork = TRUE); code_root <- file.path(run_root, "code")
source(file.path(code_root, "E31_Engines", "config_cycle.R")); source(file.path(code_root, "E31_Engines", "common_cycle.R"))
cells <- expand.grid(n = cfg$ns, noise = cfg$noises, baseline = cfg$baselines, stringsAsFactors = FALSE)
fz_path <- function(b, nz, n) file.path(run_root, "data_freeze", b, nz, sprintf("n_%04d.rds", n))
frz <- list(); bytes <- 0; gen_sha <- character(0)
for (i in seq_len(nrow(cells))) {
  b <- cells$baseline[i]; nz <- cells$noise[i]; n <- as.integer(cells$n[i]); f <- fz_path(b, nz, n)
  if (!file.exists(f)) stop("missing freeze file ", f)
  z <- readRDS(f); bytes <- bytes + file.size(f)
  stopifnot(z$schema == "e33_data_freeze_v1", identical(z$cell, list(baseline = b, noise = nz, n = n)), identical(z$seeds, 1:100),
            identical(z$taus, cfg$taus), identical(dim(z$y), c(n, 100L)), identical(dim(z$truth), c(n, 5L)),
            identical(colnames(z$truth), tau_label(cfg$taus)), all(is.finite(z$y)), all(is.finite(z$truth)),
            z$checks$paper_vs_worker_identical_cases == 500L)
  gen_sha <- c(gen_sha, z$generator$sha256)
  for (s in c(1L, 50L, 100L)) {
    w <- simulate_extreme(s, n, b, nz, cfg$taus)
    stopifnot("worker generator does not reproduce the frozen y" = identical(w$y, unname(z$y[, sprintf("seed_%03d", s)])),
              "worker generator does not reproduce the frozen truth" = identical(unname(w$truth), unname(z$truth)))
  }
  frz[[paste(b, nz, n, sep = "|")]] <- z
}
stopifnot(length(unique(gen_sha)) == 1L)
cat(sprintf("CHECK_OK data freeze: 18 cell files = 1,800 responses (y) and 90 truth curves = 9,000 (seed, tau) datasets; generator sha256 %s\n", gen_sha[1]))
cat(sprintf("CHECK_OK spot check: simulate_extreme reproduces the frozen y and truth (seeds 1, 50, 100 of every cell)\n"))
cat(sprintf("STORAGE data_freeze: %.1f MB in 18 files\n", bytes / 1e6))
for (tr in args[-1]) {
  tr <- normalizePath(tr, mustWork = TRUE)
  marks <- list.files(file.path(tr, "tasks"), pattern = "^SUCCESS$", recursive = TRUE, full.names = TRUE)
  bad <- 0L
  for (m in marks) {
    x <- read_task_result(dirname(m)); r <- x$task; z <- frz[[paste(r$baseline, r$noise, r$n, sep = "|")]]
    okk <- identical(x$y, unname(z$y[, sprintf("seed_%03d", r$seed)])) &&
           identical(unname(x$truth), unname(z$truth[, colnames(x$truth), drop = FALSE]))
    if (!okk) { bad <- bad + 1L; cat("MISMATCH", dirname(m), "\n") }
  }
  cat(sprintf("%s %s: %d finished tasks, %d with y or truth different from the freeze\n", if (bad) "FAIL" else "CHECK_OK", tr, length(marks), bad))
  if (bad) quit(status = 1L)
}
cat("DATA_FREEZE_CHECK_SUCCESS\n")
