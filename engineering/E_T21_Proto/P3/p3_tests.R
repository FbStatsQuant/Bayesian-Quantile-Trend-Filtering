# E-T21 P3: sampler tests on the P3-patched sampler (test 11 = test_floor, P1/P2 floors; test 14 = test_p3, the joint-floored two-level
# Gamma with its three WRONG controls). Loads the sampler's preamble (everything above "# ---- Main"), as the runners do.
# Usage, from the run folder:  Rscript --vanilla p3_tests.R CODE [TESTS]   (CODE = a run snapshot's code folder; TESTS = comma-separated,
# default test_floor,test_p3)
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) %in% 1:2)
tests <- if (length(args) == 2L) strsplit(args[2], ",", fixed = TRUE)[[1]] else c("test_floor", "test_p3")
stopifnot(all(tests %in% c("test_floor", "test_p3")))
code <- normalizePath(args[1], mustWork = TRUE)
sdir <- file.path(code, "method", "individual"); f_smp <- file.path(sdir, "Individual_Sampler_PMALA_Augmented.R"); lines <- readLines(f_smp)
stopifnot(any(grepl('flr <- hyper %in% c("p1", "p2", "p3")', lines, fixed = TRUE)))
cat(sprintf("sampler %s md5 %s | prox_admm_metric.cpp md5 %s\n", f_smp, unname(tools::md5sum(f_smp)),
            unname(tools::md5sum(file.path(sdir, "prox_admm_metric.cpp")))))
main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L)
old <- setwd(sdir); eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
options(rcpp.cache.dir = Sys.getenv("R_USER_CACHE_DIR", unset = tempdir())); load_prox_cpp(file.path(sdir, "prox_admm_metric.cpp")); setwd(old)
for (tst in tests) {
  t0 <- proc.time()[["elapsed"]]; get(tst)(); cat(sprintf("[%s: %.0f s]\n", tst, proc.time()[["elapsed"]] - t0))
}
cat(sprintf("P3 TESTS PASSED (%s)\n", paste(tests, collapse = ", ")))
