# E31 Lead B, round 2 (E32): tests on the harness sampler at 6dffccb (sha256 0f6cc26d..., md5 a8b888f01fd3f8ac2ff89a15229d663b), which adds
# rp with sigma learned (one line) and, at 563a700, the rtgamma_lower envelope rule of Lead A's S4 (same law, different RNG path for the
# floored draws: so P3's test 14 and P4's test 9 are rerun on it), as staged in the harness snapshot code/method/individual (ED 12-04),
# with the H01 kernel there.
#   test_p3 = test 14 (P3)   test_p4 = test 9 (P4)   test_rp_c_C / test_rp_c_D = test 15C (b_test15c.R: P6 with sigma learned)
# Usage:  Rscript --vanilla b2_tests.R CODE TESTS
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 2L)
code <- normalizePath(args[1], mustWork = TRUE); tests <- strsplit(args[2], ",", fixed = TRUE)[[1]]
f_smp <- file.path(code, "method", "individual", "Individual_Sampler_PMALA_Augmented_h.R")
stopifnot(length(tests) > 0L, all(tests %in% c("test_p3", "test_p4", "test_rp_c_C", "test_rp_c_D")))
here <- dirname(normalizePath(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE))))
sdir <- file.path(code, "method", "individual"); f_cpp <- file.path(sdir, "prox_admm_metric.cpp")
lines <- readLines(f_smp)
cat(sprintf("sampler %s md5 %s (expected a8b888f01fd3f8ac2ff89a15229d663b)\nkernel %s md5 %s (expected 408cf0b54d59ab3a0e13da8daf0cf465)\n",
            f_smp, unname(tools::md5sum(f_smp)), f_cpp, unname(tools::md5sum(f_cpp))))
stopifnot(unname(tools::md5sum(f_smp)) == "a8b888f01fd3f8ac2ff89a15229d663b", unname(tools::md5sum(f_cpp)) == "408cf0b54d59ab3a0e13da8daf0cf465",
          any(grepl("E-T21 H01", readLines(f_cpp), fixed = TRUE)), any(grepl("is.null(sigma_fixed) || pos1(sigma_fixed)", lines, fixed = TRUE)))
main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L)
old <- setwd(sdir); eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
options(rcpp.cache.dir = Sys.getenv("R_USER_CACHE_DIR", unset = tempdir())); load_prox_cpp(f_cpp); setwd(old)
sys.source(file.path(here, "b_test15c.R"), envir = globalenv())
for (tst in tests) {
  t0 <- proc.time()[["elapsed"]]; get(tst)(); cat(sprintf("[%s: %.0f s]\n", tst, proc.time()[["elapsed"]] - t0))
}
cat(sprintf("E31-B ROUND 2 TESTS PASSED (%s)\n", paste(tests, collapse = ", ")))
