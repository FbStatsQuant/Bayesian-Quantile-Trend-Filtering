# E31 harness check (ED head): the patched rtgamma_lower (envelope only >= ~1 sd past the mode, else inverse CDF) against the exact
# truncated Gamma CDF, across regimes where ell sits below, at, and just past the mode (the S4 stall zone), plus test 11 (P1/P2 floor).
# Usage: Rscript --vanilla rtg_check.R CODE     (CODE = harness snapshot code/)
code <- normalizePath(commandArgs(TRUE)[1], mustWork = TRUE); sdir <- file.path(code, "method", "individual")
lines <- readLines(file.path(sdir, "Individual_Sampler_PMALA_Augmented_h.R")); main_at <- grep("^# ---- Main", lines)
old <- setwd(sdir); eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
options(rcpp.cache.dir = Sys.getenv("R_USER_CACHE_DIR", unset = tempdir())); load_prox_cpp(file.path(sdir, "prox_admm_metric.cpp")); setwd(old)
stopifnot(any(grepl("E31 (Lead A S4)", lines, fixed = TRUE)))
RNGkind("Mersenne-Twister", "Inversion", "Rejection"); set.seed(31004)
cat("== rtgamma_lower vs exact truncated Gamma (KS), N = 2e5 per row ==\n")
ok <- TRUE
for (sh in c(1, 2, 50, 1000, 20000)) { rate <- if (sh > 1) (sh - 1) else 1          # mode at 1 (sh > 1)
  sdv <- sqrt(max(sh - 1, 1)) / rate
  for (ofs in c(-3, -0.5, 0, 0.1, 0.5, 0.99, 1.01, 2, 5)) { ell <- max(1 + ofs * sdv, 1e-8)
    t0 <- proc.time()[["elapsed"]]; x <- replicate(2e5, rtgamma_lower(sh, rate, ell)); dt <- proc.time()[["elapsed"]] - t0
    Sl <- pgamma(ell, sh, rate, lower.tail = FALSE)
    Fx <- function(q) (pgamma(pmax(q, ell), sh, rate) - pgamma(ell, sh, rate)) / Sl
    p <- suppressWarnings(ks.test(x, Fx)$p.value); pass <- min(x) >= ell && p > 1e-3
    branch <- if (sh > 1 && rate * ell - (sh - 1) >= sqrt(sh - 1)) "envelope" else "invcdf"
    cat(sprintf("   sh %6g ell = mode %+5.2f sd | %-8s | KS p %.3f | min x/ell %.6f | %.2f us/draw | %s\n", sh, ofs, branch, p, min(x) / ell, 1e6 * dt / 2e5, if (pass) "ok" else "FAIL"))
    ok <- ok && pass } }
cat("== test 11 (P1/P2 floor) on the patched harness sampler ==\n"); test_floor()
cat(if (ok) "RTG CHECK PASSED\n" else "RTG CHECK FAILED\n"); if (!ok) quit(status = 1L)
