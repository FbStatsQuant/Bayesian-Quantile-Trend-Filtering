# E39 air data freeze (HQ 12-11): n in {500, 1000, 2000} x seeds 1-100, the E-18 air generator (simulate_air of
# experiments/air_simulation/drivers/individual_air_sim.R via e18_air_generator, as E35/E35b/E38/E42) + the sealed E-18 offset 0.25 qnorm(tau).
# Usage (NOTS compute node, one call per n):  Rscript --vanilla e39_air_freeze.R CODE FREEZE_ROOT N E35B_OUT
# Writes FREEZE_ROOT/AIR/air/n_NNNN.rds = list(y = n x 100 (columns seed_001..seed_100), truth = n x 100 x 3 array (seed, tau "0.01" "0.05" "0.10";
#   the air truth = baseline theta(seed) + offset(tau) is seed-specific), air_df, air_n_peaks (per seed), offsets, y_sha256 (e18_vector_sha per seed),
#   generator file and sha256, checks, created_utc). The response does not depend on tau.
# Checks: (1) the generator is deterministic (seed 1 drawn twice is identical); (2) seed 1 equals E35b's stored y for this n (identical());
#   (3) n = 500 only: every seed's y and baseline against the sealed E-18 Table 2 archive (sha identity per table2_data_sha256.csv, and the
#       max absolute difference to the archive itself; the audit already records 4.4e-16 differences, so sha identity is not expected): reported.
a <- commandArgs(trailingOnly = TRUE); stopifnot(length(a) == 4L)
code <- normalizePath(a[1], mustWork = TRUE); root <- a[2]; NN <- as.integer(a[3]); e35b <- a[4]; stopifnot(NN %in% c(500L, 1000L, 2000L))
E <- local({ env <- new.env(parent = globalenv()); sys.source(file.path(code, "engineering", "E18_Air_Refit", "e18_common.R"), envir = env); env })
gen <- E$e18_air_generator(code); taus <- E$e18_taus
off <- vapply(taus, function(t) E$e18_checked_offset(E$e18_table2_offsets(code)[match(t, taus)], qnorm(t)), 0)
seeds <- 1:100; cn <- sprintf("seed_%03d", seeds); tl <- sprintf("%.2f", taus)
Y <- matrix(NA_real_, NN, 100L, dimnames = list(NULL, cn)); TR <- array(NA_real_, c(NN, 100L, 3L), dimnames = list(NULL, cn, tl))
df <- setNames(vector("list", 100L), cn); np <- setNames(integer(100L), cn); th_sha <- y_sha <- setNames(character(100L), cn)
for (s in seeds) { g <- gen(s, NN); stopifnot(length(g$y) == NN, all(is.finite(g$y)), length(g$theta) == NN)
  Y[, s] <- g$y; for (k in 1:3) TR[, s, k] <- g$theta + off[k]; df[[s]] <- g$df; np[s] <- nrow(g$peaks)
  y_sha[s] <- E$e18_vector_sha(g$y); th_sha[s] <- E$e18_vector_sha(g$theta) }
chk <- list(deterministic = identical(gen(1L, NN)$y, unname(Y[, 1])))
f35 <- list.files(e35b, pattern = sprintf("_n%d_.*[.]rds$", NN), full.names = TRUE); f35 <- f35[grepl("s1[.]rds$|_s1_", f35)]
chk$e35b_file <- if (length(f35)) basename(f35[1]) else NA_character_
chk$seed1_equals_e35b <- if (length(f35)) identical(unname(readRDS(f35[1])$y), unname(Y[, 1])) else NA
if (NN == 500L) { au <- read.csv(file.path(code, "engineering", "E18_Air_Refit", "table2_data_sha256.csv"), stringsAsFactors = FALSE)
  chk$archive_y_match <- sum(y_sha == au$y_sha256[match(seeds, au$seed)]); chk$archive_baseline_match <- sum(th_sha == au$baseline_sha256[match(seeds, au$seed)])
  ar <- E$e18_table2_archive(code)$data                                       # the sealed archive itself (sha256 asserted by e18_table2_archive)
  chk$archive_y_maxabs <- max(vapply(seeds, function(s) max(abs(ar[[s]]$y - Y[, s])), 0))
  chk$archive_baseline_maxabs <- max(vapply(seeds, function(s) max(abs(ar[[s]]$theta - (TR[, s, 1] - off[1]))), 0)) }
stopifnot(chk$deterministic, !anyNA(Y), !anyNA(TR))
gsrc <- file.path(code, "experiments", "air_simulation", "drivers", "individual_air_sim.R")
z <- list(y = Y, truth = TR, air_df = df, air_n_peaks = np, offsets = setNames(off, tl), y_sha256 = y_sha, baseline_sha256 = th_sha,
          baseline = "AIR", n = NN, seeds = seeds, taus = taus, generator = list(file = "experiments/air_simulation/drivers/individual_air_sim.R",
          sha256 = E$e18_sha(gsrc), function_name = "simulate_air"), checks = chk, created_utc = format(Sys.time(), tz = "UTC", usetz = TRUE))
dir.create(file.path(root, "AIR", "air"), recursive = TRUE, showWarnings = FALSE); f <- file.path(root, "AIR", "air", sprintf("n_%04d.rds", NN))
saveRDS(z, paste0(f, ".tmp")); file.rename(paste0(f, ".tmp"), f)
cat(sprintf("AIR n=%d frozen: %s | deterministic %s | seed 1 == E35b (%s): %s%s\n", NN, f, chk$deterministic, chk$e35b_file, chk$seed1_equals_e35b,
  if (NN == 500L) sprintf(" | archive: sha-identical y %d/100, baseline %d/100; max |diff| y %.3g, baseline %.3g", chk$archive_y_match,
    chk$archive_baseline_match, chk$archive_y_maxabs, chk$archive_baseline_maxabs) else ""))
