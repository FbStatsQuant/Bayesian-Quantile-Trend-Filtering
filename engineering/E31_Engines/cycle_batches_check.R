# Checks of the Onizuka cycle batch plan against the config's task grid, and the data-freeze check. For NOTS or the PC (no sampler is run;
# it only builds the grid). NOT YET RUN. Usage (from the snapshot's code directory):
#   cd code && Rscript --vanilla E31_Engines/cycle_batches_check.R BATCHES_TSV [PILOT_INDICES] [HARNESS_MANIFEST]
#   BATCHES_TSV      = cycle_batches/banded/batches.tsv (or pinned)
#   PILOT_INDICES    = cycle_pilot_indices.txt (optional)
#   HARNESS_MANIFEST = an E-T21 harness manifest CSV (optional; columns baseline, n, noise, data_seed) to check that the candidate cycle uses the
#                      same data seeds on the same cells.
# 1. validate_config(cfg, production = TRUE); the grid index equals the closed form used by make_cycle_batches.sh.
# 2. Every batch is 500 consecutive indices of ONE (method, baseline, noise, n) block (all 5 taus and 100 seeds), at most 500 tasks, with a time and a
#    memory limit; the 36 batches cover every Onizuka task exactly once; ADMM tasks are not in them.
# 3. Data freeze: the Onizuka and ADMM tasks of the grid have identical sets of (baseline, noise, n, seed); the seed is the data seed of
#    simulate_extreme (identical to simulate_data of the interior harness, checked by validate_cycle_checks.R); the Onizuka MCMC seed is seed + 1000.
# 4. The pilot indices (if given) are a subset of the Onizuka grid with the intended design.
options(warn = 1)
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) >= 1L)
source("E31_Engines/config_cycle.R"); source("E31_Engines/common_cycle.R")
validate_config(cfg, production = TRUE)
g <- task_grid(cfg)
form <- 1 + (g$seed - 1) + 100 * (match(g$tau, cfg$taus) - 1) + 500 * (match(g$noise, c("Normal", "Beta", "Mixed")) - 1) +
  1500 * (match(g$n, c(500L, 1000L, 2000L)) - 1) + 4500 * (match(g$baseline, c("VS", "S")) - 1) + 9000 * (match(g$method, c("admm", "onizuka_lap", "onizuka_hs")) - 1)
stopifnot(identical(as.numeric(g$index), as.numeric(form)), identical(cfg$methods, c("admm", "onizuka_lap", "onizuka_hs")), identical(cfg$seeds, 1:100))
cat("CHECK_OK grid index equals the closed form; production config valid; grid size", nrow(g), "\n")

b <- read.delim(args[1], stringsAsFactors = FALSE)
stopifnot(nrow(b) == 36L, all(b$tasks <= 500L), !anyNA(b$time), "time limits not set from the pilot (make_cycle_batches.sh)" = all(grepl("^[0-9]{2}:[0-5][0-9]:[0-5][0-9]$", b$time)), !anyNA(b$mem), !anyDuplicated(b$first), identical(b$order, seq_len(36L)))
covered <- integer(0)
for (k in seq_len(nrow(b))) {
  r <- g[g$index >= b$first[k] & g$index <= b$last[k], ]
  stopifnot(nrow(r) == b$tasks[k], nrow(r) == 500L, length(unique(r$method)) == 1L, length(unique(r$baseline)) == 1L,
            length(unique(r$noise)) == 1L, length(unique(r$n)) == 1L, setequal(r$tau, cfg$taus), setequal(r$seed, 1:100),
            r$method[1] == c(lap = "onizuka_lap", hs = "onizuka_hs")[[b$method[k]]], r$baseline[1] == b$baseline[k], r$noise[1] == b$noise[k], r$n[1] == b$n[k])
  covered <- c(covered, r$index)
}
onz <- g$index[g$method %in% c("onizuka_lap", "onizuka_hs")]
stopifnot(!anyDuplicated(covered), setequal(covered, onz), length(onz) == 18000L)
cat("CHECK_OK", nrow(b), "batches of 500, each one (method, baseline, noise, n) block; they cover the", length(onz), "Onizuka tasks exactly once\n")
print(table(b$n, b$time)); print(table(b$n, b$mem))

key <- function(d) paste(d$baseline, d$noise, d$n, d$seed, sep = "|")
ka <- key(g[g$method == "admm", ]); ko <- key(g[g$method %in% c("onizuka_lap", "onizuka_hs"), ])
stopifnot(setequal(ka, ko), length(unique(ko)) == 2L * 3L * 3L * 100L)
cat("CHECK_OK data freeze: ADMM, Onizuka Laplace and Onizuka HS fit the same", length(unique(ko)), "replications (baseline, noise, n, seed)\n")
cat("SEED MAP: replication s (1..100) = data seed s for baseline in {VS, S}, noise in {Normal, Beta, Mixed}, n in {500, 1000, 2000};",
    "data = simulate_extreme(s, n, baseline, noise, taus) = simulate_data(seed = s, n, tau, baseline, noise) (identity checked by validate_cycle_checks.R);",
    "Onizuka MCMC seed = s + 1000; the ADMM fit has no random numbers.\n")
if (length(args) >= 3L) {
  hm <- read.csv(args[3], stringsAsFactors = FALSE)
  stopifnot(all(c("baseline", "n", "noise", "data_seed") %in% names(hm)))
  hk <- unique(paste(hm$baseline, hm$noise, hm$n, hm$data_seed, sep = "|"))
  miss <- setdiff(unique(ko), hk)
  cat(if (length(miss)) "WARN" else "CHECK_OK", "harness manifest", args[3], ":", length(hk), "(baseline, noise, n, data_seed) combinations;",
      length(miss), "of the cycle's replications are not in it\n")
  if (length(miss)) { cat("first missing:", paste(head(miss, 8), collapse = "  "), "\n"); quit(status = 1L) }
}
if (length(args) >= 2L) {
  pidx <- as.integer(readLines(args[2])); pg <- g[match(pidx, g$index), ]
  stopifnot(!anyNA(pidx), !anyDuplicated(pidx), length(pidx) == 72L, all(pg$method %in% c("onizuka_lap", "onizuka_hs")), all(pg$noise == "Normal"),
            setequal(pg$n, c(500L, 1000L, 2000L)), setequal(pg$tau, c(0.05, 0.5, 0.95)), setequal(pg$seed, 1:2), setequal(pg$baseline, c("VS", "S")))
  cat("CHECK_OK pilot indices:", length(pidx), "tasks = 2 priors x 2 baselines x 3 n x 3 taus x 2 seeds, Normal noise\n")
}
cat("CYCLE_BATCHES_CHECK_SUCCESS\n")
