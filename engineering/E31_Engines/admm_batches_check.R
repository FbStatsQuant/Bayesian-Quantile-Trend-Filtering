# Check of the 18 ADMM cycle batches (make_admm_batches.sh) against the config's task grid. No fit is run. NOT YET RUN. Usage (from code/):
#   Rscript --vanilla E31_Engines/admm_batches_check.R BATCHES_TSV        (BATCHES_TSV = cycle_batches/admm/batches.tsv)
# Each batch is 500 consecutive indices of ONE (admm, baseline, noise, n) block (5 taus x 100 seeds); the 18 batches cover the 9,000 ADMM
# tasks exactly once, ordered n = 500, 1000, 2000; production config (data freeze required). Reports whether the time limits are filled in.
options(warn = 1)
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 1L)
source("E31_Engines/config_cycle.R"); source("E31_Engines/common_cycle.R")
validate_config(cfg, production = TRUE)
g <- task_grid(cfg); b <- read.delim(args[1], stringsAsFactors = FALSE)
stopifnot(nrow(b) == 18L, identical(b$order, seq_len(18L)), all(b$tasks == 500L), all(b$method == "admm"), !is.unsorted(b$n))
covered <- integer(0)
for (k in seq_len(nrow(b))) {
  r <- g[g$index >= b$first[k] & g$index <= b$last[k], ]
  stopifnot(nrow(r) == 500L, all(r$method == "admm"), all(r$baseline == b$baseline[k]), all(r$noise == b$noise[k]), all(r$n == b$n[k]),
            setequal(r$tau, cfg$taus), setequal(r$seed, 1:100))
  covered <- c(covered, r$index)
}
stopifnot(!anyDuplicated(covered), setequal(covered, g$index[g$method == "admm"]), length(covered) == 9000L)
cat("CHECK_OK 18 ADMM batches of 500, one (baseline, noise, n) block each, cover the 9,000 ADMM tasks exactly once, n = 500 -> 1000 -> 2000\n")
unset <- b$time == "SET_FROM_PILOT"
cat(if (any(unset)) "NOT_READY" else "CHECK_OK", "time limits by n:", paste(unique(paste0(b$n, "=", b$time)), collapse = " "), "\n")
cat("ADMM_BATCHES_CHECK_", if (any(unset)) "INCOMPLETE" else "SUCCESS", "\n", sep = "")
