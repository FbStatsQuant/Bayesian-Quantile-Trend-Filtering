# E32 T1 wrapper for the old joint sampler method/joint/Joint_Sampler_PMALA_Augmented.R (J), run from a snapshot copy; the file is not changed.
# Loads J as its own "test" branch does (definitions up to "# ---- Main", then load_box_cpp()), from the snapshot's method/joint.
# Usage: Rscript --vanilla run_oldjoint.R SNAP_CODE MODE
#   MODE prox_full : run_prox_tests() unchanged (= the file's test_prox mode). Stops at P3 if clarabel is missing.
#   MODE prox_nocl : run_prox_tests()'s statements evaluated in order, SKIPPING the sections that call the clarabel reference solver
#                    (P3, P4, and P6's fixture loop and its gate); P6's data / fit0 set-up lines are kept because P7 and P8 use them.
#                    Gates of P1, P2, P5, P7, P8 are the original stopifnot() calls, unchanged.
#   MODE tests     : run_tests() unchanged (T1-T4, the sampler exactness tests of the file's test mode).
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 2L)
code <- normalizePath(args[1], mustWork = TRUE); mode <- args[2]
jdir <- file.path(code, "method", "joint"); jfile <- file.path(jdir, "Joint_Sampler_PMALA_Augmented.R")
cat(sprintf("[%s] host=%s mode=%s\n", format(Sys.time(), "%Y-%m-%dT%H:%M:%S%z"), Sys.info()[["nodename"]], mode))
cat("sha256", system2("sha256sum", shQuote(c(jfile, file.path(jdir, "prox_box_metric.cpp"), file.path(code, "method", "individual", "prox_admm_metric.cpp"),
    file.path(code, "method", "individual", "Individual_Sampler_PMALA_Augmented.R"))), stdout = TRUE), sep = "\n")
cat("clarabel installed:", requireNamespace("clarabel", quietly = TRUE), "\n")
t_all <- proc.time()[["elapsed"]]
lines <- readLines(jfile); main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L)
old <- setwd(jdir); eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
options(rcpp.cache.dir = tempdir()); cat("kernel loader:", load_box_cpp(), "\n"); setwd(old)
cat(sprintf("load + compile: %.1f s\n", proc.time()[["elapsed"]] - t_all)); t0 <- proc.time()[["elapsed"]]
if (mode == "prox_full") { run_prox_tests()
} else if (mode == "tests") { run_tests()
} else if (mode == "prox_nocl") {
  st <- as.list(body(run_prox_tests))[-1L]
  hdr <- vapply(st, function(e) { if (is.call(e) && identical(e[[1L]], quote(cat)) && is.character(e[[2L]])) { m <- regmatches(e[[2L]], regexpr("^== P[0-9]+", e[[2L]])); if (length(m)) sub("== ", "", m) else "" } else "" }, "")
  sec <- character(length(st)); cur <- "pre"; for (i in seq_along(st)) { if (nzchar(hdr[i])) cur <- hdr[i]; sec[i] <- cur }
  keep <- sec %in% c("pre", "P1", "P2", "P5", "P7", "P8")
  p6set <- which(sec == "P6" & vapply(st, function(e) is.call(e) && identical(e[[1L]], quote(`<-`)) && deparse(e[[2L]]) %in% c("dat", "fit0", "nn_", "ord_"), TRUE))
  keep[p6set] <- TRUE
  last <- length(st); keep[last] <- FALSE                                            # invisible(list(small = worst, ...)): worst is P4's
  keep[vapply(st, function(e) any(grepl("all optimisation-kernel tests passed", deparse(e), fixed = TRUE)), TRUE)] <- FALSE
  stopifnot(!any(vapply(st[keep], function(e) any(grepl("ref_box_prox|clarabel", deparse(e))), TRUE)))
  cat("T1: kept P6 set-up statements:", paste(vapply(st[p6set], function(e) deparse(e[[2L]]), ""), collapse = ", "), "\n")
  cat("T1: skipped sections (need clarabel): P3, P4, P6 gate\n")
  env <- new.env(parent = globalenv()); env$ctrl <- box_ctrl
  for (i in which(keep)) eval(st[[i]], env)
  cat("T1: P1, P2, P5, P7, P8 passed (stopifnot gates unchanged)\n")
} else stop("unknown mode")
cat(sprintf("T1 RESULT: %s completed without error; test time %.1f s; total %.1f s\n", mode, proc.time()[["elapsed"]] - t0, proc.time()[["elapsed"]] - t_all))
