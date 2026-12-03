# E-T21 H01 check (HQ GO 12-03): the line_core rising-segment fix in prox_admm_metric.cpp. Run on NOTS as a 1-CPU Slurm job.
# Usage: Rscript --vanilla h01_check.R CODE P2_OUT     (CODE = run snapshot code/ with the PATCHED kernel; P2_OUT = P2 v1 out/, read only)
# (1) test 10 (cap fix) on the patched kernel.
# (2) far-breakpoint test: a 4-point line with one breakpoint at -5e16 (u = 1e-17). Exact interval probabilities against the patched
#     draw (must pass) and the old formula via the test hook wrong = 2 (must fail: it inflates the far rising segment by e^0.5).
# (3) v1 impact: at each v1 cell's posterior-mean state (P2 and G chain 0), for every line direction, paired draws with the same seed
#     from the patched and the old formula. The two consume the same uniforms, so any difference means the old masses changed a selection.
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 2L)
code <- normalizePath(args[1], mustWork = TRUE); p2out <- normalizePath(args[2], mustWork = TRUE)
sdir <- file.path(code, "method", "individual"); lines <- readLines(file.path(sdir, "Individual_Sampler_PMALA_Augmented.R"))
main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L)
old <- setwd(sdir); eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
options(rcpp.cache.dir = Sys.getenv("R_USER_CACHE_DIR", unset = tempdir())); load_prox_cpp(file.path(sdir, "prox_admm_metric.cpp")); setwd(old)
cat("kernel sha256:", system2("sha256sum", file.path(sdir, "prox_admm_metric.cpp"), stdout = TRUE), "\n")
stopifnot(any(grepl("E-T21 H01", readLines(file.path(sdir, "prox_admm_metric.cpp")), fixed = TRUE)))   # the patched file

# (1) test 10
test_capfix()

# (2) far-breakpoint test
cat("== H01 (2): far-breakpoint line (breakpoints -5e16, -2, -1, 1; slopes 1.5, 1.5, 0.5, -0.5, -1.5) ==\n")
e <- c(-2, -1, -0.5, 1); u <- c(1, 1, 1e-17, 1)          # breakpoints e/u: -2, -1, -5e16, 1
lmass <- c(exp(-0.5) / 1.5, (1 - exp(-0.5)) / 0.5, (1 - exp(-1)) / 0.5, exp(-1) / 1.5)   # (-Inf,-2], [-2,-1], [-1,1], [1,Inf)
p_ex <- lmass / sum(lmass); brk <- c(-Inf, -2, -1, 1, Inf); N <- 200000L
for (wr in c(0L, 2L)) {
  set.seed(4101L); tt <- replicate(N, line_draw_c(e, u, numeric(0), numeric(0), 0.5, 1, 1, -Inf, Inf, wr))
  obs <- tabulate(findInterval(tt, brk[2:4]) + 1L, 4L); ch <- suppressWarnings(chisq.test(obs, p = p_ex))
  cat(sprintf("   %-17s | P(t<-2) %.4f (exact %.4f) | interval freqs %s | chi-sq p = %.3g | min t %.3g\n",
              if (wr == 0L) "patched" else "WRONG (old, hook 2)", obs[1] / N, p_ex[1], paste(sprintf("%.4f", obs / N), collapse = "/"), ch$p.value, min(tt)))
  if (wr == 0L) stopifnot(ch$p.value > 1e-3) else stopifnot(ch$p.value < 1e-8)
}

# (3) v1 impact: paired draws, patched vs old formula, at the v1 posterior-mean states
cat("== H01 (3): v1 impact at the v1 posterior-mean states (paired draws, patched vs old formula) ==\n")
defs <- parse(file.path(code, "experiments", "interior_quantiles", "individual_nots_20261003", "source", "Individual_Sampler_PMALA_Augmented.R"), keep.source = FALSE)
gen <- Filter(function(x) is.call(x) && identical(x[[1L]], quote(`<-`)) && identical(x[[2L]], quote(simulate_data)), as.list(defs))
genv <- new.env(parent = globalenv()); eval(gen[[1L]], genv)
tot_diff <- 0L; tot_draw <- 0L
for (cell in list(c("VS", 1000), c("S", 1000), c("VS", 4000), c("S", 4000))) {
  n <- as.integer(cell[2]); dat <- genv$simulate_data(seed = 1L, n = n, tau = 0.5, baseline_id = cell[1], noise_id = "Normal"); y <- dat$y
  for (arm in c("P2", "G")) {
    f <- file.path(p2out, sprintf("%s_%s_n%04d_s1_ch0.rds", arm, cell[1], n)); if (!file.exists(f)) { cat("   missing", basename(f), "\n"); next }
    r <- readRDS(f); stopifnot(isTRUE(all.equal(r$truth, dat$truth)))
    th <- r$est; lam <- r$lambda_median; sg <- r$sigma_median; q <- as.integer(r$line_q)
    LB <- line_basis(n, 2L, q); d <- as.numeric(diff(th, differences = 3L)); ee <- y - th
    nd <- 0L; nr <- 50L; minu <- Inf
    for (k in seq_len(q)) {
      uk <- LB$U[, k]; wk <- LB$W[, k]; minu <- min(minu, min(abs(uk[uk != 0])))
      for (j in seq_len(nr)) {
        set.seed(7000L + 100L * k + j); t0 <- line_draw_c(ee, uk, d, wk, 0.5, sg, lam, -Inf, Inf, 0L)
        set.seed(7000L + 100L * k + j); t2 <- line_draw_c(ee, uk, d, wk, 0.5, sg, lam, -Inf, Inf, 2L)
        nd <- nd + (t0 != t2)
      }
    }
    tot_diff <- tot_diff + nd; tot_draw <- tot_draw + q * nr
    cat(sprintf("   %s %s n%d | q %d, lambda %.3g, sigma %.3g | min |u_i| over directions %.2e | paired draws %d, differing %d\n",
                arm, cell[1], n, q, lam, sg, minu, q * nr, nd))
  }
}
cat(sprintf("== H01 (3) total: %d of %d paired draws differ between the patched and the old formula ==\n", tot_diff, tot_draw))
cat("H01 check done\n")
