# E42 Amendment A1 test (ADMM_FIX_RULE.md): re-solve every residual failed grid point of the E42 ADMM fits under R1 step 4
# (eps 1e-9, preconditioner_scale_cost = TRUE, 300,000 iterations). Basis: solver behaviour only.
# Usage (NOTS compute node, from the run folder): Rscript --vanilla e42_step4_test.R CODE OUT OUT_CSV [TASK ...]
#   With no TASK names, every *ADMM*.rds in OUT with a residual failed point is taken. y is regenerated exactly as e42_run.R does and its md5
#   must equal the fit's stored y_md5.
a <- commandArgs(trailingOnly = TRUE); code <- normalizePath(a[1]); out <- a[2]; csv <- a[3]; only <- a[-(1:3)]
e31 <- file.path(code, "engineering", "E31_Engines")
source(file.path(e31, "config_cycle.R")); source(file.path(e31, "common_cycle.R")); source(file.path(e31, "qtf_lp_ebic_cycle.R"))
sha <- function(v) { f <- tempfile(); on.exit(unlink(f)); con <- file(f, "wb"); writeBin(as.numeric(v), con); close(con); unname(tools::md5sum(f)) }
fs <- list.files(out, pattern = "ADMM.*[.]rds$", full.names = TRUE)
if (length(only)) fs <- fs[sub("[.]rds$", "", basename(fs)) %in% only]
rows <- list()
for (f in fs) {
  r <- readRDS(f); P <- r$admm$path; if (is.null(P) || all(P$status == "solved")) next
  t <- r$task; NN <- as.integer(t$n); tau <- as.numeric(t$tau); seed <- as.integer(t$seed)
  y <- if (t$baseline != "AIR") simulate_extreme(seed, NN, t$baseline, t$noise, cfg$taus)$y else {
    E <- local({ env <- new.env(parent = globalenv()); sys.source(file.path(code, "engineering", "E18_Air_Refit", "e18_common.R"), envir = env); env })
    E$e18_air_generator(code)(seed, NN)$y }
  stopifnot("regenerated y differs from the fit's y" = identical(sha(y), r$y_md5))
  D <- qtf_D(NN, 2L); m <- nrow(D); A <- cbind(D, -D, Matrix::Diagonal(m), -Matrix::Diagonal(m)); b <- as.numeric(D %*% y)
  sig <- (1 - abs(1 - 2 * tau)) / 2; sel <- r$admm$selected
  for (k in which(P$status != "solved")) {
    t0 <- proc.time()[[3]]; s <- qtf_lp_solve(y, tau, P$lambda[k], D, A, b, 1e-9, 300000L, scale_cost = TRUE); secs <- proc.time()[[3]] - t0
    ok <- s$status == "solved" && !is.null(s$theta); df <- eb <- NA_real_
    if (ok) { rr <- y - s$theta; loss <- sum(rr * (tau - (rr < 0))); dth <- as.numeric(D %*% s$theta); df <- sum(abs(dth) > r$admm_df_tol)
              eb <- 2 * loss / sig + log(NN) * df + 2 * cfg$admm$ebic_gamma * lchoose(m, df) }
    rows[[length(rows) + 1L]] <- data.frame(task = t$task, n = NN, tau = tau, log_lambda = log(P$lambda[k]), pick_log_lambda = log(P$lambda[sel]),
      adjacent_to_pick = abs(k - sel) == 1L, status = s$status, iterations = s$iterations, seconds = secs, df = df, ebic = eb, ebic_pick = P$ebic[sel],
      pick_would_change = ok && eb < P$ebic[sel])
    print(tail(rows[[length(rows)]], 1), row.names = FALSE)
  }
}
X <- if (length(rows)) do.call(rbind, rows) else data.frame(); write.csv(X, csv, row.names = FALSE)
cat(sprintf("STEP4: %d residual points; rescued %d; picks that would change %d\n", nrow(X), sum(X$status == "solved"), sum(X$pick_would_change)))
