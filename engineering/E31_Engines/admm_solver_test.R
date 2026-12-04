# E33 follow-up: PIQP solver-variant test for the ADMM discards (all 156 failed grid points of the E33 pilot were "max iterations reached" at
# 50,000). For NOTS (admm_solver_test.slurm). NOT YET RUN. Usage (from the ENG run folder):
#   Rscript --vanilla code/E31_Engines/admm_solver_test.R RUN_DIR I        I = 1..414 (array index); I = 0 only prints the manifest
# Inputs (read only): RUN_DIR/admm_pilot/tasks/... (the pilot results: y, tau, n, the stored 1e-9 path and selected fit) and
# RUN_DIR/admm_pilot_summary/per_task.csv (which pilot tasks were discarded). Output: RUN_DIR/admm_solver_test/r_NNN.rds (one per array task).
# Manifest (deterministic, rebuilt identically by every array task from per_task.csv, ordered by pilot index):
#   set "failed":    the 108 discarded pilot tasks x variants
#                    i_cap300k     1e-9, ONLY the grid points that failed in the pilot, one solve with max_iter 300,000
#                    ii_tol1e8     the full 25-point path, eps (abs, rel, duality gap abs and rel) 1e-8, max_iter 5,000, retry 50,000
#                    iii_scalecost the full path, 1e-9, max_iter 5,000, retry 50,000, PIQP preconditioner_scale_cost = TRUE
#   set "agree":     30 non-discarded pilot tasks (10 per n: every top-of-grid pick with df > 0 first, then evenly spaced by index) x variants
#                    ref (the production settings, 1e-9, 5,000 / 50,000: reproduces the pilot and gives the 1e-9 theta at every lambda),
#                    ii_tol1e8, iii_scalecost
#   = 108 x 3 + 30 x 3 = 414 array tasks.
# HQ additions (O17/E34): (a) top-of-grid check: the agree tasks flagged top-of-grid with df > 0 at n >= 1000 (all of them are in the agree set)
#   also solve lambda = e^12.5 and e^13 under each of their variants (ref = 1e-9, ii, iii), and record the eBIC pick on the per-n grid of HQ's
#   ruling (log lambda 1..13) and whether it moves inside; (b) provisional picks: every task records the eBIC argmin over the stored pilot path's
#   solved points (for the discarded fits: is any pick at log lambda 0 or 0.5 at n >= 1000?). The pilot grid is taken from the stored path,
#   not from the config, so this test runs with either the E33 config or the per-n grid config. Acceptance rule: ADMM_SOLVER_TEST_README.md.
# Each task records, per grid point: status, iterations (both attempts), seconds, check loss, objective, df at df_tol/4, df_tol, 4 df_tol
# (df_tol = the production 1e-6 (500/n)^2), eBIC; the theta of every solved point; the selected point under the production rule (discard if
# any point fails); and the stored pilot path and selected fit for comparison. Nothing here changes the cycle code or config.
options(warn = 1)
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 2L)
run_root <- normalizePath(args[1], mustWork = TRUE); I <- as.integer(args[2]); code_root <- file.path(run_root, "code")
source(file.path(code_root, "E31_Engines", "config_cycle.R")); source(file.path(code_root, "E31_Engines", "common_cycle.R"))
source(file.path(code_root, "E31_Engines", "qtf_lp_ebic_cycle.R"))
VARIANTS <- list(
  ref           = list(tol = 1e-9, first = 5000L,   retry = 50000L, scale_cost = FALSE, only_failed = FALSE),
  i_cap300k     = list(tol = 1e-9, first = 300000L, retry = NA,     scale_cost = FALSE, only_failed = TRUE),
  ii_tol1e8     = list(tol = 1e-8, first = 5000L,   retry = 50000L, scale_cost = FALSE, only_failed = FALSE),
  iii_scalecost = list(tol = 1e-9, first = 5000L,   retry = 50000L, scale_cost = TRUE,  only_failed = FALSE))
per <- read.csv(file.path(run_root, "admm_pilot_summary", "per_task.csv"), stringsAsFactors = FALSE)
per <- per[order(per$index), ]; stopifnot(is.logical(per$discarded), !anyNA(per$discarded))
disc <- per[per$discarded, ]
agr <- do.call(rbind, lapply(c(500L, 1000L, 2000L), function(nn) {
  p <- per[!per$discarded & per$n == nn, ]; top <- head(p[p$top_df_pos %in% TRUE, ], 10L); rest <- p[!(p$index %in% top$index), ]
  k <- 10L - nrow(top); rbind(top, if (k > 0L) rest[unique(round(seq(1, nrow(rest), length.out = k))), ] else NULL)
}))
man <- rbind(
  data.frame(set = "failed", index = rep(disc$index, 3L), variant = rep(c("i_cap300k", "ii_tol1e8", "iii_scalecost"), each = nrow(disc))),
  data.frame(set = "agree", index = rep(agr$index, 3L), variant = rep(c("ref", "ii_tol1e8", "iii_scalecost"), each = nrow(agr))),
  stringsAsFactors = FALSE)
man$I <- seq_len(nrow(man))
top_hi <- per$index[per$top_df_pos %in% TRUE & per$n >= 1000L]
man$top_ext <- man$set == "agree" & man$index %in% top_hi                    # (a): solve e^12.5 and e^13 as well
stopifnot(nrow(man) <= 500L, !anyDuplicated(man[c("index", "variant")]), nrow(agr) == 30L, all(top_hi %in% agr$index))
if (I == 0L) { print(table(man$set, man$variant)); cat("manifest rows:", nrow(man), "\n"); quit(status = 0L) }
cnt <- Sys.getenv("SLURM_ARRAY_TASK_COUNT")
if (nzchar(cnt)) stopifnot("array size differs from the manifest" = as.integer(cnt) == nrow(man))
stopifnot(I %in% man$I)
mrow <- man[I, ]; v <- VARIANTS[[mrow$variant]]
grid <- task_grid(cfg); row <- grid[grid$index == mrow$index, , drop = FALSE]; stopifnot(nrow(row) == 1L, row$method == "admm")
x <- read_task_result(task_root_of(file.path(run_root, "admm_pilot"), row))
y <- x$y; tau <- row$tau; n <- row$n; stopifnot(length(y) == n)
p <- admm_effective_params(cfg, n)                                         # df_tol(n) = 1e-6 (500/n)^2, gamma; the grid comes from the pilot
stored <- x$diag$path; stopifnot(nrow(stored) == 25L, isTRUE(all.equal(log(stored$lambda), seq(0, 12, by = 0.5))))
stopifnot(isTRUE(all.equal(p$df_tol, 1e-6 * (500 / n)^2)))
lam_grid <- c(stored$lambda, if (mrow$top_ext) exp(c(12.5, 13))); K <- length(lam_grid)
D <- qtf_D(n, cfg$order); m <- nrow(D); N <- 2L * n + 2L * m
A <- cbind(D, -D, Matrix::Diagonal(m), -Matrix::Diagonal(m)); b <- as.numeric(D %*% y); sig <- (1 - abs(1 - 2 * tau)) / 2
lp_solve <- function(lam, tol, max_iter, scale_cost) {     # qtf_lp_solve of qtf_lp_ebic_cycle.R, plus timing and the scale_cost switch
  st <- list(verbose = FALSE, eps_abs = tol, eps_rel = tol, eps_duality_gap_abs = tol, eps_duality_gap_rel = tol, max_iter = max_iter)
  if (scale_cost) st$preconditioner_scale_cost <- TRUE
  t0 <- proc.time()[["elapsed"]]
  mdl <- piqp::piqp(P = Matrix::Diagonal(N, 0), c = c(rep(tau, n), rep(1 - tau, n), rep(lam, 2L * m)), A = A, b = b, x_l = rep(0, N),
                    settings = st, backend = "sparse")
  f <- solve(mdl); xx <- f$x
  list(status = f$info$status_desc, iterations = f$info$iter, seconds = proc.time()[["elapsed"]] - t0,
       theta = if (length(xx) == N && all(is.finite(xx))) y - (xx[seq_len(n)] - xx[n + seq_len(n)]) else NULL)
}
todo <- if (v$only_failed) which(stored$status != "solved") else seq_len(K)
stopifnot(length(todo) >= 1L)
theta <- matrix(NA_real_, n, K)
rows <- lapply(seq_len(K), function(k) {
  if (!(k %in% todo)) return(data.frame(k = k, lambda = lam_grid[k], resolved = FALSE, status = stored$status[k], retried = NA, iterations = NA_real_,
    seconds = NA_real_, check_loss = stored$check_loss[k], objective = stored$objective[k], df_q = NA_real_, df = stored$df[k], df_4 = NA_real_,
    ebic = stored$ebic[k]))
  s <- lp_solve(lam_grid[k], v$tol, v$first, v$scale_cost); it <- s$iterations; sec <- s$seconds; retried <- FALSE
  if ((s$status != "solved" || is.null(s$theta)) && !is.na(v$retry)) {
    s <- lp_solve(lam_grid[k], v$tol, v$retry, v$scale_cost); it <- it + s$iterations; sec <- sec + s$seconds; retried <- TRUE
  }
  ok <- s$status == "solved" && !is.null(s$theta)
  if (!ok) return(data.frame(k = k, lambda = lam_grid[k], resolved = TRUE, status = s$status, retried = retried, iterations = it, seconds = sec,
    check_loss = NA_real_, objective = NA_real_, df_q = NA_real_, df = NA_real_, df_4 = NA_real_, ebic = NA_real_))
  theta[, k] <<- s$theta
  r <- y - s$theta; loss <- sum(r * (tau - (r < 0))); dth <- abs(as.numeric(D %*% s$theta)); df <- sum(dth > p$df_tol)
  data.frame(k = k, lambda = lam_grid[k], resolved = TRUE, status = s$status, retried = retried, iterations = it, seconds = sec,
    check_loss = loss, objective = loss + lam_grid[k] * sum(dth), df_q = sum(dth > p$df_tol / 4), df = df, df_4 = sum(dth > 4 * p$df_tol),
    ebic = 2 * loss / sig + log(n) * df + 2 * p$ebic_gamma * lchoose(m, df))
})
path <- do.call(rbind, rows)
ok <- path$status == "solved"
sel <- if (all(ok[1:25])) which.min(path$ebic[1:25]) else NA_integer_        # production rule on the pilot grid: discard if any point fails
# (a) the pick on HQ's n >= 1000 grid, log lambda 1..13 = points 3..27 (only for top_ext tasks); inside = below the top
sel_hq <- if (mrow$top_ext && all(ok[3:27])) 2L + which.min(path$ebic[3:27]) else NA_integer_
sok <- stored$status == "solved"; prov <- which(sok)[which.min(stored$ebic[sok])]   # (b) eBIC argmin over the pilot's solved points
stored_sel <- if (isTRUE(x$discarded)) NA_integer_ else x$diag$selected
out <- list(manifest_row = mrow, n_manifest = nrow(man), variant = mrow$variant, settings = v, task = row, n = n, tau = tau, y_sd = sd(y),
  df_tol = p$df_tol, path = path, theta = theta, selected = sel, discarded = !all(ok[1:25]), top_ext = mrow$top_ext,
  selected_hq_grid = sel_hq, log_lambda_hq_pick = if (is.na(sel_hq)) NA_real_ else log(lam_grid[sel_hq]), hq_pick_inside = if (is.na(sel_hq)) NA else sel_hq < 27L,
  provisional_pick = prov, provisional_log_lambda = log(stored$lambda[prov]), formerly_failed = which(stored$status != "solved"),
  stored_path = stored, stored_selected = stored_sel, stored_est = if (isTRUE(x$discarded)) NULL else as.numeric(x$est),
  piqp_version = as.character(utils::packageVersion("piqp")), host = Sys.info()[["nodename"]], finished_utc = utc(),
  slurm = Sys.getenv(c("SLURM_JOB_ID", "SLURM_ARRAY_JOB_ID", "SLURM_ARRAY_TASK_ID")))
od <- file.path(run_root, "admm_solver_test"); dir.create(od, showWarnings = FALSE)
atomic_rds(out, file.path(od, sprintf("r_%03d.rds", I)))
cat(sprintf("SOLVER_TEST_OK I=%d %s %s index=%d n=%d: re-solved %d points, solved %d/%d, discarded %s, %.0f s\n", I, mrow$set, mrow$variant,
            mrow$index, n, length(todo), sum(path$resolved & ok), length(todo), !all(ok), sum(path$seconds, na.rm = TRUE)))
