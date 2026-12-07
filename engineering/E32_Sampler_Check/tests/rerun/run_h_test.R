# E32 T1 wrapper: run ONE harness-sampler (H) test in this R process, loading H exactly as harness_run.R does
# (eval the file up to "# ---- Main", setwd to the snapshot's method/individual, load_prox_cpp).
# Usage: Rscript --vanilla run_h_test.R SNAP_CODE_DIR TEST
#   TEST in: t1_8 (the inline tests 1-8 of run_tests(), i.e. run_tests() with its calls to the standalone test functions removed in memory;
#            the sampler file is not changed), test_p4 (9), test_capfix (10), test_floor (11), test_fixed (12), test_rough (13),
#            test_p3 (14), test_rp (15)
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 2L)
code <- normalizePath(args[1], mustWork = TRUE); which <- args[2]
sdir <- file.path(code, "method", "individual"); sfile <- file.path(sdir, "Individual_Sampler_PMALA_Augmented_h.R")
kfile <- file.path(sdir, "prox_admm_metric.cpp")
cat(sprintf("[%s] host=%s R=%s test=%s\n", format(Sys.time(), "%Y-%m-%dT%H:%M:%S%z"), Sys.info()[["nodename"]], R.version.string, which))
cat("sha256 sampler", system2("sha256sum", shQuote(sfile), stdout = TRUE), "\n")
cat("sha256 kernel ", system2("sha256sum", shQuote(kfile), stdout = TRUE), "\n")
cat("sha256 boxkern", system2("sha256sum", shQuote(file.path(code, "method", "joint", "prox_box_metric.cpp")), stdout = TRUE), "\n")
t_all <- proc.time()[["elapsed"]]
lines <- readLines(sfile); main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L)
old <- setwd(sdir); eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
options(rcpp.cache.dir = tempdir()); load_prox_cpp(kfile); setwd(old)
stopifnot(any(grepl("E-T21 H01", readLines(kfile), fixed = TRUE)))
cat(sprintf("load + compile: %.1f s\n", proc.time()[["elapsed"]] - t_all))
t0 <- proc.time()[["elapsed"]]
if (which == "t1_8") {
  b <- body(run_tests); drop <- c("test_p4", "test_capfix", "test_floor", "test_p3", "test_fixed", "test_rough", "test_rp")
  keep <- vapply(as.list(b), function(e) !(is.call(e) && length(e) == 1L && as.character(e[[1L]]) %in% drop), TRUE)
  stopifnot(sum(!keep) == length(drop)); body(run_tests) <- as.call(as.list(b)[keep])
  run_tests()   # ends with cat("all tests passed") = tests 1-8 passed
} else {
  stopifnot(which %in% c("test_p4", "test_capfix", "test_floor", "test_fixed", "test_rough", "test_p3", "test_rp"))
  get(which)()
}
cat(sprintf("T1 RESULT: %s completed without error; test time %.1f s; total %.1f s\n", which, proc.time()[["elapsed"]] - t0, proc.time()[["elapsed"]] - t_all))
