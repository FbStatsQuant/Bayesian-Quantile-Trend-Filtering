# E1 repro check (Theory 3ccf3b9): new code (sampler 9f2476f, capdiag_run v7, CAPDIAG_ROUGH = none) must reproduce the ee8e9d0 S0 chain bit for bit.
a <- readRDS(commandArgs(TRUE)[1]); b <- readRDS(commandArgs(TRUE)[2])
fl <- c("est", "lo", "hi", "lambda_post", "SD_post", "loglik_post", "line_q", "line_q_burn", "line_lambda_tilde", "mse", "acc_post", "delta_final")
ok <- vapply(fl, function(f) identical(a[[f]], b[[f]]), NA)
for (f in fl) cat(sprintf("%-18s identical %s\n", f, ok[[f]]))
cat(sprintf("new fields: rough %s, line_sigma_tilde %.4g, sigma_median %.4g\n", a$rough, a$line_sigma_tilde, a$sigma_median))
if (!all(ok)) { cat("REPRO FAIL\n"); quit(status = 1L) } else cat("REPRO PASS: rough = none path bit-identical to ee8e9d0\n")
