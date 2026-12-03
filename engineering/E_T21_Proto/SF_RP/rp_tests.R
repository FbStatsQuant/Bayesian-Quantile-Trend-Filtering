# E-T21 SF-RP: sampler tests on the RP-patched sampler (test 11 = test_floor, P1/P2 floors, unchanged; test 15 = test_rp, the ramp-Pareto
# soft floor with its WRONG controls). Loads the sampler's preamble (everything above "# ---- Main"), as the runners do.
# Usage, from the run folder:  Rscript --vanilla rp_tests.R CODE [TESTS]   (CODE = the run snapshot's code/ folder; TESTS = comma list,
#   default "test_floor,test_rp")
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) %in% 1:2)
code <- normalizePath(args[1], mustWork = TRUE)
tests <- if (length(args) == 2L) strsplit(args[2], ",", fixed = TRUE)[[1]] else c("test_floor", "test_rp")
sdir <- file.path(code, "method", "individual"); f_smp <- file.path(sdir, "Individual_Sampler_PMALA_Augmented.R"); lines <- readLines(f_smp)
stopifnot(any(grepl('rp <- identical(hyper, "rp")', lines, fixed = TRUE)))   # the RP-patched sampler, not 9f2476f
cat(sprintf("sampler %s md5 %s\n", f_smp, unname(tools::md5sum(f_smp))))
main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L)
old <- setwd(sdir); eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
options(rcpp.cache.dir = Sys.getenv("R_USER_CACHE_DIR", unset = tempdir())); load_prox_cpp(file.path(sdir, "prox_admm_metric.cpp")); setwd(old)
for (tst in tests) {
  t0 <- proc.time()[["elapsed"]]; get(tst)(); cat(sprintf("[%s: %.0f s]\n", tst, proc.time()[["elapsed"]] - t0))
}
cat(sprintf("SF-RP TESTS PASSED (%s)\n", paste(tests, collapse = ", ")))
