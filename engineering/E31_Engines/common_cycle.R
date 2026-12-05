# Shared code for the E31 engine cycle (Onizuka Laplace/HS and ADMM). Copy of
# experiments/extreme_quantiles/packages/Extreme_Individual/common_extreme.R. Changes against that file:
#   - n is a per-task value (row$n), no cfg$n anywhere (was CE:79, 85, 144, 156);
#   - run_extreme_task is renamed run_cycle_task; it stores lo, hi, coverage and MCIW when the fit returns an interval;
#   - the processing script keys on n, and summarises coverage, MCIW and the Onizuka ESS;
#   - simulate_extreme is VERBATIM (generator identity is checked by validate_cycle_checks.R);
#   - the PMALA and joint-sampler diagnostics are removed (not part of this cycle).

utc <- function() format(Sys.time(), "%Y-%m-%dT%H:%M:%SZ", tz = "UTC")

atomic_rds <- function(x, path, compress = TRUE) {
  tmp <- paste0(path, ".tmp-", Sys.getpid())
  saveRDS(x, tmp, compress = compress)
  # Verify after write (HQ 12-04, after the full /projects quota silently truncated saveRDS files): size > 0, readable, same top-level
  # names, and the key fields identical; only then rename. A failure stops the task (run_cycle_task exits non-zero, no SUCCESS marker).
  ok <- isTRUE(file.info(tmp)$size > 0) && tryCatch({
    y <- readRDS(tmp)
    if (is.list(x) && !is.null(names(x))) identical(names(y), names(x)) &&
      all(vapply(intersect(c("task", "MSE", "MAD", "est", "lo", "hi", "data_freeze"), names(x)), function(k) identical(y[[k]], x[[k]]), NA)) else TRUE
  }, error = function(e) FALSE)
  if (!ok) { unlink(tmp); stop("write verification failed for ", path) }
  if (!file.rename(tmp, path)) stop("Cannot finalize ", path)
}

hash_files <- function(files, destination) {
  hashes <- system2("sha256sum", shQuote(files), stdout = TRUE)
  if (!is.null(attr(hashes, "status"))) stop("Output hashing failed")
  writeLines(hashes, destination)
}

tau_label <- function(tau) sprintf("%.2f", tau)

# Data generator: the same code and RNG convention as simulate_data() in
# Individual_Sampler_PMALA_Augmented.R and Joint_Sampler_PMALA_Augmented.R.
# The response depends only on (seed, baseline, noise); truth has one column per tau.
simulate_extreme <- function(seed, n, baseline, noise, taus) {
  RNGkind("Mersenne-Twister", "Inversion", "Rejection")
  set.seed(seed)
  x <- seq_len(n); xs <- x / n
  base <- switch(baseline,
    VS = 2 + sin(4 * xs - 2) + 2 * exp(-30 * (4 * xs - 2)^2),
    S  = sin(2 * pi * x / n),
    stop("Unknown baseline ", baseline))
  if (noise == "Mixed") {
    eps <- vapply(xs, function(xi) if (runif(1) < xi) rnorm(1, -.2, sqrt(.5)) else rnorm(1, .2, sqrt(.5)), numeric(1))
    q <- vapply(taus, function(t) vapply(xs, function(xi) uniroot(function(u) xi * pnorm(u, -.2, sqrt(.5)) +
                  (1 - xi) * pnorm(u, .2, sqrt(.5)) - t, c(-10, 10))$root, numeric(1)), numeric(n))
  } else if (noise == "Beta") {
    eps <- vapply(xs, function(xi) rbeta(1, 1, 11 - 10 * xi), numeric(1))
    q <- vapply(taus, function(t) qbeta(t, 1, 11 - 10 * xs), numeric(n))
  } else if (noise == "Normal") {
    s <- (1 + xs^2) / 4
    eps <- rnorm(n, 0, s)
    q <- vapply(taus, function(t) qnorm(t) * s, numeric(n))
  } else stop("Unknown noise ", noise)
  q <- matrix(q, n, length(taus), dimnames = list(NULL, tau_label(taus)))
  list(x = x, y = base + eps, baseline = base, truth = base + q, taus = taus)
}

# Frozen data (HQ O17; data_freeze.R writes one file per (baseline, noise, n): y = n x 100 (columns seed_001..), truth = n x 5 (tau labels)).
# With cfg$data_freeze == "required", the task's y and truth are taken from the file, after asserting they are identical to the regenerated
# dat; the file's sha256 is returned for the task output. An absent file stops the task (no silent regeneration). "off": dat unchanged.
freeze_file_of <- function(run_root, row) file.path(run_root, "data_freeze", row$baseline, row$noise, sprintf("n_%04d.rds", row$n))
apply_data_freeze <- function(dat, run_root, row, cfg, report_taus) {
  if (identical(cfg$data_freeze, "off")) return(list(dat = dat, info = list(mode = "off")))
  stopifnot(identical(cfg$data_freeze, "required"))
  f <- freeze_file_of(run_root, row)
  if (!file.exists(f)) stop("frozen data file missing: ", f, " (cfg$data_freeze = 'required'; run data_freeze.slurm first, or use config_overlay_nofreeze.R for a pilot)")
  sha <- sub(" .*", "", system2("sha256sum", shQuote(f), stdout = TRUE))
  z <- readRDS(f); col <- sprintf("seed_%03d", row$seed); lab <- tau_label(report_taus)
  stopifnot(z$schema == "e33_data_freeze_v1", identical(z$cell, list(baseline = row$baseline, noise = row$noise, n = row$n)),
            col %in% colnames(z$y), all(lab %in% colnames(z$truth)), nchar(sha) == 64L)
  y <- unname(z$y[, col]); truth <- z$truth[, lab, drop = FALSE]
  stopifnot("frozen y differs from the regenerated y" = identical(y, dat$y),
            "frozen truth differs from the regenerated truth" = identical(unname(truth), unname(dat$truth)),
            "frozen baseline differs" = identical(z$baseline, dat$baseline))
  dat$y <- y; dat$truth <- matrix(truth, nrow(truth), ncol(truth), dimnames = list(NULL, lab))
  list(dat = dat, info = list(mode = "required", file = file.path("data_freeze", row$baseline, row$noise, basename(f)), sha256 = sha))
}

# Crossings between posterior-mean curves at the reported levels only.
# est: n x J matrix, columns in increasing tau. A crossing between levels a < b at index i is
# est[i, a] > est[i, b] (ties are not crossings). For level j, "neighbor" sums the crossings with
# the adjacent reported levels (j - 1, j + 1); "all" sums the crossings with every other reported level.
crossing_counts <- function(est, taus) {
  J <- ncol(est); stopifnot(J == length(taus), all(diff(taus) > 0))
  pair <- matrix(0L, J, J, dimnames = list(tau_label(taus), tau_label(taus)))
  for (a in seq_len(J - 1L)) for (b in (a + 1L):J) pair[a, b] <- pair[b, a] <- sum(est[, a] > est[, b])
  neighbor <- vapply(seq_len(J), function(j) {
    nb <- intersect(c(j - 1L, j + 1L), seq_len(J)); sum(pair[j, nb])
  }, numeric(1))
  list(per_level = data.frame(tau = taus, crossings_neighbor = neighbor, crossings_all = rowSums(pair)),
       pairs = pair)
}

# Per-task framework: lock, attempt directory, result file, output hashes, SUCCESS marker.
# fit_fun(dat, row) must return list(est = numeric(n), diag = list(...)) and may also return lo and hi
# (numeric(n), pointwise 95% interval). The sample size is the task's own: n <- row$n.
run_cycle_task <- function(run_root, code_root, row, task_root, cfg, report_taus, fit_fun, method) {
  dir.create(task_root, recursive = TRUE, showWarnings = FALSE)
  if (file.exists(file.path(task_root, "SUCCESS"))) stop("Task complete; refusing to overwrite ", task_root)
  lock <- file.path(task_root, "worker.lock")
  if (!dir.create(lock, showWarnings = FALSE)) stop("Task locked; confirm the old job has ended before removing ", lock)
  on.exit(unlink(lock, recursive = TRUE), add = TRUE)
  attempt <- file.path(task_root, paste0("attempt_", format(Sys.time(), "%Y%m%dT%H%M%S", tz = "UTC"),
    "_", Sys.getenv("SLURM_JOB_ID", "manual"), "_", Sys.getpid()))
  stopifnot(dir.create(attempt))
  meta <- list(started_utc = utc(), host = Sys.info()[["nodename"]], pid = Sys.getpid(),
    command = commandArgs(), method = method, task = row,
    slurm = Sys.getenv(c("SLURM_JOB_ID", "SLURM_ARRAY_JOB_ID", "SLURM_ARRAY_TASK_ID")),
    threads = Sys.getenv(c("OMP_NUM_THREADS", "OPENBLAS_NUM_THREADS", "MKL_NUM_THREADS")))
  dput(meta, file = file.path(attempt, "metadata.txt"))
  status <- tryCatch({
    n <- row$n
    dat <- simulate_extreme(row$seed, n, row$baseline, row$noise, report_taus)
    fz <- apply_data_freeze(dat, run_root, row, cfg, report_taus); dat <- fz$dat     # HQ O17: frozen data, or stop
    started <- proc.time()[["elapsed"]]
    out <- fit_fun(dat, row)
    seconds <- proc.time()[["elapsed"]] - started
    as_col <- function(v) if (is.null(dim(v))) matrix(v, ncol = 1L) else v
    # A discarded replication (ADMM: a grid point failed to converge, the paper's rule; HQ 12-04 (c)) is recorded as a
    # completed task with discarded = TRUE and an all-NA estimate; the processing script excludes it from every average.
    discarded <- isTRUE(out$discarded)
    truth <- dat$truth[, tau_label(row_taus(row, report_taus)), drop = FALSE]
    est <- if (discarded) matrix(NA_real_, n, ncol(truth)) else as_col(out$est)
    stopifnot(nrow(est) == n, discarded || all(is.finite(est)))
    stopifnot(ncol(est) == ncol(truth))
    colnames(est) <- colnames(truth)
    # Interval conventions as in Individual_Sampler_PMALA_Augmented.R:566-573:
    # mciw = mean(hi - lo), coverage = mean(truth >= lo & truth <= hi); NA when the method has no interval (ADMM).
    has_ci <- !is.null(out$lo) && !is.null(out$hi)
    lo <- hi <- NULL; coverage <- MCIW <- rep(NA_real_, ncol(est))
    if (has_ci) {
      lo <- as_col(out$lo); hi <- as_col(out$hi); colnames(lo) <- colnames(hi) <- colnames(truth)
      stopifnot(identical(dim(lo), dim(est)), identical(dim(hi), dim(est)), all(is.finite(lo)), all(is.finite(hi)), all(lo <= hi))
      coverage <- colMeans(truth >= lo & truth <= hi); MCIW <- colMeans(hi - lo)
    }
    result <- list(schema_version = 3L, method = method, task = row, config = cfg, discarded = discarded,
      y = dat$y, truth = truth, est = est, lo = lo, hi = hi, MSE = colMeans((est - truth)^2),
      MAD = colMeans(abs(est - truth)),                     # the paper's MAD (simulations.tex l.21); NA for a discarded replication
      data_freeze = fz$info,                                # mode, file (relative to the run folder) and sha256 of the frozen data
      coverage = coverage, MCIW = MCIW,
      diag = out$diag, seconds = seconds,
      source_sha256 = readLines(file.path(code_root, "SHA256SUMS")),
      started_utc = meta$started_utc, finished_utc = utc(), host = meta$host, slurm = meta$slurm,
      attempt = attempt)
    atomic_rds(result, file.path(attempt, "result.rds"))
    capture.output(sessionInfo(), file = file.path(attempt, "sessionInfo.txt"))
    writeLines(c("exit_status=0", paste0("finished_utc=", utc())), file.path(attempt, "exit_status.txt"))
    hash_files(list.files(attempt, full.names = TRUE), file.path(attempt, "OUTPUT_SHA256SUMS"))
    marker <- file.path(task_root, paste0("SUCCESS.tmp-", Sys.getpid()))
    writeLines(attempt, marker)
    stopifnot(file.rename(marker, file.path(task_root, "SUCCESS")))
    cat(sprintf("WORKER_SUCCESS%s %s n=%d %s | MSE %s | coverage %s | %.0fs\n", if (discarded) " (DISCARDED replication)" else "", method, n, basename(task_root),
                paste(sprintf("%.6f", result$MSE), collapse = "/"),
                paste(sprintf("%.3f", result$coverage), collapse = "/"), seconds))
    0L
  }, error = function(e) {
    writeLines(c("exit_status=1", paste0("finished_utc=", utc()), paste0("error=", conditionMessage(e))),
               file.path(attempt, "exit_status.txt"))
    stop(e)
  })
  invisible(status)
}

# Every task of this cycle fits one level (individual fits); row$tau is always present.
row_taus <- function(row, report_taus) if (!is.null(row$tau)) row$tau else report_taus

# Scalar diagnostics kept in the per-task table (method-specific; NA where not applicable).
task_diag_row <- function(x) {
  d <- x$diag; first <- function(v) if (is.null(v)) NA_real_ else as.numeric(v)[1]
  is_adm <- x$method == "admm"; is_onz <- x$method %in% c("onizuka_lap", "onizuka_hs")
  ess <- if (is_onz && !is.null(d$ess)) as.numeric(d$ess) else NA_real_
  sens <- if (is_adm && !is.null(d$df_tol_sensitivity)) as.numeric(d$df_tol_sensitivity) else rep(NA_real_, 3)
  data.frame(seconds = x$seconds, coverage = first(x$coverage), MCIW = first(x$MCIW),
    ess_min = suppressWarnings(min(ess)), ess_median = stats::median(ess),
    # horseshoe/Laplace local scales (w^2 in the paper's notation): share of retained sweeps' draws at the 1e-6 floor.
    # Available only from the banded sampler (the pinned sampler does not return w); NA otherwise.
    w2_floor_mean = if (is_onz) first(d$w_floor_mean) else NA_real_, w2_floor_max = if (is_onz) first(d$w_floor_max) else NA_real_,
    admm_lambda = if (is_adm) first(d$lambda) else NA_real_,
    admm_boundary = if (is_adm) isTRUE(d$boundary) else NA,
    admm_at_grid_top = if (is_adm) isTRUE(d$at_grid_top) else NA,
    admm_top_pick_df_pos = if (is_adm) isTRUE(d$at_grid_top_df_pos) else NA,     # pilot flag: selected lambda at the grid top with df > 0
    admm_df_selected = if (is_adm) first(d$df_selected) else NA_real_,
    admm_df_sens_agree = if (is_adm) (sens[1] == sens[2] && sens[2] == sens[3]) else NA,   # df at tol/4, tol, 4 tol agree
    admm_failed_candidates = if (is_adm) first(d$n_failed) else NA_real_)
}

# Shared processing: verifies every task, recomputes MSE and coverage from the saved estimate, interval and truth,
# checks that every method saw the identical response for each (baseline, noise, n, seed), computes crossings among
# the reported levels, and refuses to write any averages when a task is missing or invalid. Cells are
# (method, baseline, noise, n, tau).
process_campaign <- function(run_root, cfg, grid, task_root_of, report_taus) {
  code_root <- file.path(run_root, "code")
  manifest <- readLines(file.path(code_root, "SHA256SUMS"))
  out_dir <- file.path(run_root, "summary", paste0("attempt_", format(Sys.time(), "%Y%m%dT%H%M%S", tz = "UTC"), "_", Sys.getpid()))
  stopifnot(dir.create(out_dir, recursive = TRUE))
  problems <- character(nrow(grid)); per_task <- vector("list", nrow(grid))
  est <- list(); y_ref <- list(); truth_ref <- list(); fz_ref <- list()
  for (i in seq_len(nrow(grid))) {
    row <- grid[i, , drop = FALSE]
    per_task[[i]] <- tryCatch({
      x <- read_task_result(task_root_of(run_root, row))
      stopifnot(identical(x$config, cfg), identical(x$task, row), identical(x$source_sha256, manifest),
                length(x$y) == row$n, nrow(x$est) == row$n, isTRUE(x$discarded) || all(is.finite(x$est)),
                !isTRUE(x$discarded) || all(is.na(x$est)))
      taus <- row_taus(row, report_taus)
      stopifnot(identical(colnames(x$est), tau_label(taus)), identical(colnames(x$truth), tau_label(taus)))
      mse <- colMeans((x$est - x$truth)^2)
      stopifnot(isTRUE(all.equal(unname(mse), unname(x$MSE), tolerance = 1e-12)))
      mad <- colMeans(abs(x$est - x$truth)); stopifnot(isTRUE(all.equal(unname(mad), unname(x$MAD), tolerance = 1e-12)))
      stopifnot(identical(x$data_freeze$mode, cfg$data_freeze))
      if (identical(cfg$data_freeze, "required")) {
        fkey <- paste(row$baseline, row$noise, row$n, sep = "|")
        if (is.null(fz_ref[[fkey]])) fz_ref[[fkey]] <- x$data_freeze$sha256 else stopifnot(identical(fz_ref[[fkey]], x$data_freeze$sha256))
      }
      if (!is.null(x$lo)) {
        cov <- colMeans(x$truth >= x$lo & x$truth <= x$hi); ciw <- colMeans(x$hi - x$lo)
        stopifnot(isTRUE(all.equal(unname(cov), unname(x$coverage), tolerance = 1e-12)),
                  isTRUE(all.equal(unname(ciw), unname(x$MCIW), tolerance = 1e-12)))
      } else stopifnot(all(is.na(x$coverage)), all(is.na(x$MCIW)))
      if (isTRUE(x$discarded)) stopifnot(all(is.na(x$MSE)))
      dkey <- paste(row$baseline, row$noise, row$n, row$seed, sep = "|")
      if (is.null(y_ref[[dkey]])) y_ref[[dkey]] <- x$y else stopifnot(identical(y_ref[[dkey]], x$y))
      for (t in colnames(x$truth)) {
        tkey <- paste(row$baseline, row$noise, row$n, row$seed, t, sep = "|")
        if (is.null(truth_ref[[tkey]])) truth_ref[[tkey]] <- x$truth[, t] else stopifnot(identical(truth_ref[[tkey]], x$truth[, t]))
      }
      ekey <- paste(row$method, dkey, sep = "|")
      if (is.null(est[[ekey]])) est[[ekey]] <- matrix(NA_real_, row$n, length(report_taus), dimnames = list(NULL, tau_label(report_taus)))
      est[[ekey]][, colnames(x$est)] <- x$est
      data.frame(method = row$method, baseline = row$baseline, noise = row$noise, n = row$n, tau = taus,
                 seed = row$seed, discarded = isTRUE(x$discarded), MSE = unname(mse), MAD = unname(mad), task_diag_row(x), row.names = NULL)
    }, error = function(e) { problems[i] <<- conditionMessage(e); NULL })
    if (i %% 500L == 0L) cat("INSPECTED", i, "of", nrow(grid), utc(), "\n")
  }
  write.csv(cbind(grid, valid = problems == "", problem = problems), file.path(out_dir, "task_status.csv"), row.names = FALSE)
  if (any(nzchar(problems))) stop(sum(nzchar(problems)), " incomplete/invalid tasks; no averages written: ", out_dir)
  per_task <- do.call(rbind, per_task)
  cross <- do.call(rbind, lapply(names(est), function(k) {
    e <- est[[k]]
    if (!all(is.finite(e))) return(NULL)   # a discarded fit at any level: no crossing count for this dataset and method
    p <- strsplit(k, "|", fixed = TRUE)[[1]]
    data.frame(method = p[1], baseline = p[2], noise = p[3], n = as.integer(p[4]), seed = as.integer(p[5]),
               crossing_counts(e, report_taus)$per_level)
  }))
  se <- function(v) sd(v) / sqrt(length(v))
  cells <- unique(per_task[c("method", "baseline", "noise", "n", "tau")])
  summary <- do.call(rbind, lapply(seq_len(nrow(cells)), function(i) {
    c0 <- cells[i, , drop = FALSE]
    m <- merge(c0, per_task); cr <- merge(c0, cross)
    stopifnot(nrow(m) == length(cfg$seeds), identical(sort(m$seed), sort(cfg$seeds)))
    v <- m[!m$discarded, , drop = FALSE]                 # averages over valid replications only (the paper)
    stopifnot(nrow(cr) <= length(cfg$seeds))
    nan_if_empty <- function(f, x) if (length(x)) f(x) else NA_real_
    data.frame(c0, n_seeds = nrow(m), n_valid = nrow(v), n_discarded = nrow(m) - nrow(v),
               mean_MSE = nan_if_empty(mean, v$MSE), se_MSE = if (nrow(v) > 1L) se(v$MSE) else NA_real_,
               mean_MAD = nan_if_empty(mean, v$MAD), se_MAD = if (nrow(v) > 1L) se(v$MAD) else NA_real_,
               mean_coverage = nan_if_empty(mean, v$coverage), se_coverage = if (nrow(v) > 1L) se(v$coverage) else NA_real_,
               mean_MCIW = nan_if_empty(mean, v$MCIW),
               n_crossing_datasets = nrow(cr),
               mean_crossings_neighbor = nan_if_empty(mean, cr$crossings_neighbor),
               se_crossings_neighbor = if (nrow(cr) > 1L) se(cr$crossings_neighbor) else NA_real_,
               mean_crossings_all = nan_if_empty(mean, cr$crossings_all),
               se_crossings_all = if (nrow(cr) > 1L) se(cr$crossings_all) else NA_real_,
               mean_seconds = mean(m$seconds), max_seconds = max(m$seconds),
               min_ess_min = nan_if_empty(min, v$ess_min), median_ess_median = nan_if_empty(stats::median, v$ess_median),
               admm_boundary_share = nan_if_empty(mean, v$admm_boundary),
               admm_top_pick_df_pos_share = nan_if_empty(mean, v$admm_top_pick_df_pos),
               admm_df_sens_agree_share = nan_if_empty(mean, v$admm_df_sens_agree),
               mean_w2_floor = nan_if_empty(mean, v$w2_floor_mean), max_w2_floor = nan_if_empty(max, v$w2_floor_max),
               admm_failed_candidates_total = sum(m$admm_failed_candidates),
               row.names = NULL)
  }))
  write.csv(per_task, file.path(out_dir, "per_task_metrics.csv"), row.names = FALSE)
  write.csv(cross, file.path(out_dir, "per_seed_crossings.csv"), row.names = FALSE)
  write.csv(summary, file.path(out_dir, "summary.csv"), row.names = FALSE)
  atomic_rds(list(config = cfg, report_taus = report_taus, per_task = per_task, crossings = cross, summary = summary,
                  est = est, y = y_ref, truth = truth_ref, data_freeze_sha256 = fz_ref, source_sha256 = manifest, processed_utc = utc()),
             file.path(out_dir, "results.rds"))
  capture.output(sessionInfo(), file = file.path(out_dir, "sessionInfo.txt"))
  hash_files(list.files(out_dir, full.names = TRUE), file.path(out_dir, "OUTPUT_SHA256SUMS"))
  writeLines(utc(), file.path(out_dir, "SUCCESS"))
  print(summary[c("method", "baseline", "noise", "n", "tau", "n_valid", "mean_MSE", "mean_MAD", "mean_coverage", "mean_MCIW", "mean_crossings_neighbor", "mean_crossings_all")], row.names = FALSE)
  cat("PROCESS_SUCCESS", out_dir, utc(), "\n")
  invisible(out_dir)
}

# Verify one task's audited result.
read_task_result <- function(task_root) {
  marker <- file.path(task_root, "SUCCESS")
  if (!file.exists(marker)) stop("missing SUCCESS marker")
  attempt <- readLines(marker)
  stopifnot(length(attempt) == 1L, normalizePath(dirname(attempt), mustWork = TRUE) == normalizePath(task_root, mustWork = TRUE))
  check <- system2("sha256sum", c("--check", "--quiet", shQuote(file.path(attempt, "OUTPUT_SHA256SUMS"))),
                   stdout = TRUE, stderr = TRUE)
  if (!is.null(attr(check, "status"))) stop("output SHA256 verification failed: ", paste(check, collapse = "; "))
  readRDS(file.path(attempt, "result.rds"))
}
