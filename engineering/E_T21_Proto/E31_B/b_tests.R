# E31 Lead B: sampler tests on the MERGED harness sampler (engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R,
# a745240), on the H01-patched kernel. Loads the sampler's preamble (everything above "# ---- Main") into the global environment, as
# harness_run.R does, then b_test15b.R (test 15B) next to this script.
#   test_floor  = test 11 (P1/P2 floors)          test_p3 = test 14 (P3, two-level Gamma, joint floor; H02 accept-reject reference)
#   test_rp     = test 15 (ramp-Pareto, X4)       test_rp_b_A / test_rp_b_B = test 15B (b_test15b.R: alpha = 1, exact reference, M1, ASIS alone)
# Usage:  Rscript --vanilla b_tests.R CODE TESTS     (CODE = the harness run snapshot's code/ folder; TESTS = comma list of the names above)
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 2L)
code <- normalizePath(args[1], mustWork = TRUE); tests <- strsplit(args[2], ",", fixed = TRUE)[[1]]
stopifnot(length(tests) > 0L, all(tests %in%c("test_floor", "test_p3", "test_rp", "test_rp_b_A", "test_rp_b_B")))
here <- dirname(normalizePath(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE))))
sdir <- file.path(code, "method", "individual"); f_smp <- file.path(sdir, "Individual_Sampler_PMALA_Augmented_h.R"); f_cpp <- file.path(sdir, "prox_admm_metric.cpp")
lines <- readLines(f_smp)
stopifnot(any(grepl('rp <- identical(hyper, "rp")', lines, fixed = TRUE)),                       # the merged sampler: rp ...
          any(grepl('hier <- hyper %in% c("gamma_rate", "p3")', lines, fixed = TRUE)),             # ... and p3 ...
          any(grepl("gibbs_pmala_aug <- function(y, tau, order = 2L,", lines, fixed = TRUE)),     # ... and the O16 default
          any(grepl("E-T21 H01", readLines(f_cpp), fixed = TRUE)))                                 # the H01-patched kernel
cat(sprintf("sampler %s md5 %s (expected e69388fe725e4865a8fb778a1645276b)\nkernel %s md5 %s (expected 408cf0b54d59ab3a0e13da8daf0cf465)\n",
            f_smp, unname(tools::md5sum(f_smp)), f_cpp, unname(tools::md5sum(f_cpp))))
stopifnot(unname(tools::md5sum(f_smp)) == "e69388fe725e4865a8fb778a1645276b", unname(tools::md5sum(f_cpp)) == "408cf0b54d59ab3a0e13da8daf0cf465")
main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L)
old <- setwd(sdir); eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
options(rcpp.cache.dir = Sys.getenv("R_USER_CACHE_DIR", unset = tempdir())); load_prox_cpp(f_cpp); setwd(old)
sys.source(file.path(here, "b_test15b.R"), envir = globalenv())
for (tst in tests) {
  t0 <- proc.time()[["elapsed"]]; get(tst)(); cat(sprintf("[%s: %.0f s]\n", tst, proc.time()[["elapsed"]] - t0))
}
cat(sprintf("E31-B TESTS PASSED (%s)\n", paste(tests, collapse = ", ")))
