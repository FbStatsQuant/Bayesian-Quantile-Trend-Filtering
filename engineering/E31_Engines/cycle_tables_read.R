# Cycle table reader (E33/O17): MSE, MAD, MCIW and coverage tables in the paper's format, for every cycle method (Onizuka Laplace, Onizuka
# horseshoe, ADMM; ADMM has no intervals, so its MCIW and coverage print as --). Derived from cycle_onizuka_read.R. Reads task outputs only.
# NOT YET RUN. Usage (NOTS, from anywhere):
#   Rscript --vanilla cycle_tables_read.R OUTDIR RUN_ROOT [RUN_ROOT ...]
#   OUTDIR    = created
#   RUN_ROOT  = one or more run folders (each holds code/ and tasks/), e.g. the Onizuka run and the ADMM run. The config is the first root's
#               code/E31_Engines/config_cycle.R (export E31_CFG_OVERLAY if the runs used one); every task must have saved exactly this config.
#               Each task of task_grid(cfg) is taken from the first root that has its SUCCESS marker.
# Checks per task (else it counts as failed and goes to retry_indices.txt): output hashes (read_task_result), its own grid row, the config, n rows,
# a finite estimate unless the replication was discarded (ADMM, the paper's rule), MSE, coverage and MCIW equal to the saved ones, and the same y
# (every method, per baseline x noise x n x seed) and the same truth (per tau) as every other method on that replication.
# Metrics per fit (paper/sections/simulations.tex l.21): MSE = mean((est - Q_tau)^2), MAD = mean(|est - Q_tau|), MCIW = mean(hi - lo) of the
# pointwise 95% intervals, coverage = mean(lo <= Q_tau <= hi); each averaged over the VALID replications of a cell (discarded ones excluded).
# Outputs in OUTDIR:
#   per_task.csv.gz      one row per read task (status ok / discarded)
#   cell_summary.csv     method x baseline x noise x n x tau: tasks, valid, discarded, failed, mean and SE of MSE, MAD, MCIW, coverage, seconds
#   failures.csv, retry_indices.txt (missing or failed tasks; at most 500 per cycle_retry.slurm submission)
#   tables/<sig>_int_mse_n<N>.tex       layout of Table tab:vs_int_mse (noise blocks Beta, Mixed normal, Gaussian; 6 decimals)
#   tables/<sig>_int_mad_mciw_n<N>.tex  layout of Table tab:vs_int_mad_mciw (appendix_simulations.tex; MAD | MCIW; 4 decimals; -- for ADMM)
#   tables/<sig>_int_cov_n<N>.tex       coverage, in the MSE layout (the paper has no coverage table; 3 decimals; -- for ADMM)
#   tables_report.txt    counts, the tables' completeness and the Onizuka clamp shares
# Every table with Onizuka rows carries a footnote (HQ E33 rulings): the published clamps (w in [1e-6, 1e6]; HS tau^2 in [1e-5, 1e5]) and the shares
# of retained sweeps at the lower clamps in these fits (worker diag w_floor_mean and tau2_floor_share), by n for tau^2.
# Rows: Onizuka (Laplace), Onizuka (Horseshoe), ADMM, in the paper's order. The paper's Bayesian-PMALA row (between Horseshoe and ADMM) is not a
# cycle method and is not produced here. A table whose cells miss tasks carries "% INCOMPLETE" in its header and is flagged in the report.
# ADMM, two rules from the SAME fits (HQ O17/E34; the worker never discards at run time and records diag$paper_discard, n_failed_points, the
# bracket margin, margin_lt2/lt10 and at_grid_top_df_pos):
#   PRIMARY (i+B), the ADMM rows of the MSE, MAD/MCIW and coverage tables: eBIC over the converged grid points, every replication kept. Per cell,
#     cell_summary.csv reports the share of fits with >= 1 excluded lambda, the shares where an excluded lambda was within eBIC margin < 10 and
#     < 2 of the pick, and the share of picks at the top of the grid with df > 0. An ADMM footnote under each table states the rule and shares.
#   SECONDARY (i+D), tables/<sig>_int_admm_rules_n<N>.tex: the paper's rule as a sensitivity table, reader-side only: ADMM's mean MSE and MAD over
#     the fits with no failed grid point (paper_discard FALSE), the discard rate per cell, beside the primary values and shares.
options(warn = 1)
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) >= 2L)
outdir <- args[1]; roots <- normalizePath(args[-1], mustWork = TRUE)
dir.create(file.path(outdir, "tables"), showWarnings = FALSE, recursive = TRUE)
code_root <- file.path(roots[1], "code")
source(file.path(code_root, "E31_Engines", "config_cycle.R")); source(file.path(code_root, "E31_Engines", "common_cycle.R"))
# E32 / HQ ruling 12-07 (config enforcement): production tables refuse any overlay and require the sealed production config file.
if (nzchar(Sys.getenv("E31_CFG_OVERLAY"))) stop("refused: E31_CFG_OVERLAY is set; the reader uses the production config only (HQ 12-07)")
PRODUCTION_CONFIG_SHA256 <- "f6684a01e70e79f72cca49c8bbda77e5579c3e136d5636f09ace0c8c95c42bc9"   # config_cycle.R with the E42 ADMM fix (HQ 12-11); was d108d297... (pinned engine), both cycle runs restaged
cfg_file_sha <- unname(tools::sha256sum(file.path(code_root, "E31_Engines", "config_cycle.R")))
if (!identical(cfg_file_sha, PRODUCTION_CONFIG_SHA256)) stop(sprintf("refused: config_cycle.R sha256 %s is not the production config %s", cfg_file_sha, PRODUCTION_CONFIG_SHA256))
validate_config(cfg, production = TRUE)
cat(sprintf("production config verified (sha256 %s), no overlay
", substr(cfg_file_sha, 1, 16)))
grid <- task_grid(cfg)
labels_method <- c(onizuka_lap = "Onizuka (Laplace)", onizuka_hs = "Onizuka (Horseshoe)", admm = "ADMM")
labels_noise <- c(Beta = "Beta", Mixed = "Mixed normal", Normal = "Gaussian")          # paper's block order: Beta, Mixed normal, Gaussian
labels_signal <- c(VS = "the varying-smoothness (VS) signal", S = "the smooth (S) signal")
stopifnot(all(grid$method %in% names(labels_method)), all(grid$noise %in% names(labels_noise)), all(grid$baseline %in% names(labels_signal)))

fval <- function(v) if (is.null(v)) NA_real_ else as.numeric(v)[1]   # Onizuka clamp shares (worker diag; NA for ADMM)
y_ref <- list(); tr_ref <- list(); fz_ref <- list(); rows <- vector("list", nrow(grid)); fail <- character(nrow(grid))
for (i in seq_len(nrow(grid))) {
  row <- grid[i, , drop = FALSE]
  rows[i] <- list(tryCatch({   # rows[i] <- list(NULL) keeps the slot; rows[[i]] <- NULL would delete it
    tr <- vapply(roots, function(r) task_root_of(r, row), character(1))
    hit <- which(file.exists(file.path(tr, "SUCCESS")))
    if (!length(hit)) stop("missing SUCCESS marker in every run root")
    x <- read_task_result(tr[hit[1]])
    stopifnot(isTRUE(all.equal(x$task, row, check.attributes = FALSE)), identical(x$config, cfg), nrow(x$est) == row$n, length(x$truth) == row$n)
    disc <- isTRUE(x$discarded)
    dkey <- paste(row$baseline, row$noise, row$n, row$seed, sep = "|"); tkey <- paste(dkey, row$tau, sep = "|")
    if (is.null(y_ref[[dkey]])) y_ref[[dkey]] <- x$y else stopifnot("y differs from another method's on this replication" = identical(y_ref[[dkey]], x$y))
    if (is.null(tr_ref[[tkey]])) tr_ref[[tkey]] <- x$truth else stopifnot("truth differs from another method's" = identical(tr_ref[[tkey]], x$truth))
    stopifnot("task's data_freeze mode differs from the config" = identical(x$data_freeze$mode, cfg$data_freeze))   # HQ O17 (8a19a66)
    if (identical(cfg$data_freeze, "required")) { fkey <- paste(row$baseline, row$noise, row$n, sep = "|")   # one frozen file per cell, every method and run root
      if (is.null(fz_ref[[fkey]])) fz_ref[[fkey]] <- x$data_freeze$sha256 else stopifnot("frozen-data sha256 differs from another task's" = identical(fz_ref[[fkey]], x$data_freeze$sha256)) }
    adm <- row$method == "admm"
    if (adm && !disc) stopifnot("ADMM result lacks the O17/E34 fields (paper_discard, n_failed_points, margin)" =
      !is.null(x$diag$paper_discard) && !is.null(x$diag$n_failed_points) && !is.null(x$diag$margin_lt10) && !is.null(x$diag$at_grid_top_df_pos))
    mse <- mad <- ciw <- cov <- NA_real_
    if (!disc) {
      stopifnot(all(is.finite(x$est)))
      e <- x$est - x$truth; mse <- mean(e^2); mad <- mean(abs(e))
      stopifnot(isTRUE(all.equal(mse, unname(x$MSE[1]), tolerance = 1e-12)), isTRUE(all.equal(mad, unname(x$MAD[1]), tolerance = 1e-12)))
      if (!is.null(x$lo)) {
        cov <- mean(x$truth >= x$lo & x$truth <= x$hi); ciw <- mean(x$hi - x$lo)
        stopifnot(isTRUE(all.equal(cov, unname(x$coverage[1]), tolerance = 1e-12)), isTRUE(all.equal(ciw, unname(x$MCIW[1]), tolerance = 1e-12)))
      }
    }
    data.frame(index = row$index, method = row$method, baseline = row$baseline, noise = row$noise, n = row$n, tau = row$tau, seed = row$seed,
               root = hit[1], status = if (disc) "discarded" else "ok", MSE = mse, MAD = mad, MCIW = ciw, coverage = cov,
               has_ci = !is.null(x$lo), seconds = x$seconds, w2_floor = fval(x$diag$w_floor_mean), tau2_floor = fval(x$diag$tau2_floor_share),
               paper_discard = if (adm) disc || isTRUE(x$diag$paper_discard) else NA, admm_failed_points = if (adm) fval(x$diag$n_failed_points) else NA_real_,
               admm_margin = if (adm) fval(x$diag$margin) else NA_real_, admm_margin_lt2 = if (adm) isTRUE(x$diag$margin_lt2) else NA,
               admm_margin_lt10 = if (adm) isTRUE(x$diag$margin_lt10) else NA, admm_top_df_pos = if (adm) isTRUE(x$diag$at_grid_top_df_pos) else NA,
               # E42 fix fields (ADMM_FIX_RULE.md R1-R3, A2; HQ 12-11 footnote order): grid extension steps and stop reason, points rescued by
               # the cost-scaled attempt, residual failure next to the pick, pick still at the boundary after the fix. NA if the fit predates the fix.
               admm_ext_up = if (adm) fval(x$diag$grid_ext$steps_up) else NA_real_, admm_ext_down = if (adm) fval(x$diag$grid_ext$steps_down) else NA_real_,
               admm_ext_stop = if (adm && !is.null(x$diag$grid_ext$stop)) as.character(x$diag$grid_ext$stop) else NA_character_,
               admm_n_rescued = if (adm) fval(x$diag$n_rescued) else NA_real_,
               admm_failed_adjacent = if (adm && !is.null(x$diag$failed_adjacent_to_pick)) isTRUE(x$diag$failed_adjacent_to_pick) else NA,
               admm_boundary_fix = if (adm && !is.null(x$diag$boundary_fix)) isTRUE(x$diag$boundary_fix) else NA,
               stringsAsFactors = FALSE)
  }, error = function(e) { fail[i] <<- conditionMessage(e); NULL }))
  if (i %% 1000L == 0L) cat("READ", i, "of", nrow(grid), utc(), "\n")
}
ok <- !vapply(rows, is.null, logical(1)); per <- do.call(rbind, rows[ok])
failures <- data.frame(grid[!ok, c("index", "method", "baseline", "noise", "n", "tau", "seed")], problem = fail[!ok], stringsAsFactors = FALSE)
write.csv(failures, file.path(outdir, "failures.csv"), row.names = FALSE)
writeLines(as.character(failures$index), file.path(outdir, "retry_indices.txt"))
if (!is.null(per)) write.csv(per, gzfile(file.path(outdir, "per_task.csv.gz")), row.names = FALSE)

nz <- function(f, v) { v <- v[!is.na(v)]; if (length(v)) f(v) else NA_real_ }
se <- function(v) { v <- v[!is.na(v)]; if (length(v) > 1L) sd(v) / sqrt(length(v)) else NA_real_ }
keys <- unique(grid[c("method", "baseline", "noise", "n", "tau")])
cells <- do.call(rbind, lapply(seq_len(nrow(keys)), function(i) {
  k <- keys[i, , drop = FALSE]; tot <- nrow(merge(k, grid))
  m <- if (is.null(per)) per else merge(k, per); if (is.null(m)) m <- data.frame(status = character(0), MSE = numeric(0), MAD = numeric(0),
    MCIW = numeric(0), coverage = numeric(0), has_ci = logical(0), seconds = numeric(0), w2_floor = numeric(0), tau2_floor = numeric(0))
  v <- m[m$status == "ok", , drop = FALSE]
  is_adm <- k$method == "admm"; sh <- function(z) if (is_adm && length(z)) mean(z) else NA_real_
  pd <- v[v$paper_discard %in% FALSE, , drop = FALSE]                      # ADMM secondary rule (i+D): the fits the paper would keep
  data.frame(k, n_tasks = tot, n_valid = nrow(v), n_discarded = sum(m$status == "discarded"), n_failed = tot - nrow(m),
    has_ci = nrow(v) > 0L && all(v$has_ci),
    mean_MSE = nz(mean, v$MSE), se_MSE = se(v$MSE), mean_MAD = nz(mean, v$MAD), se_MAD = se(v$MAD),
    mean_MCIW = nz(mean, v$MCIW), se_MCIW = se(v$MCIW), mean_coverage = nz(mean, v$coverage), se_coverage = se(v$coverage),
    mean_seconds = nz(mean, m$seconds), max_seconds = nz(max, m$seconds), mean_w2_floor = nz(mean, v$w2_floor),
    mean_tau2_floor = nz(mean, v$tau2_floor), max_tau2_floor = nz(max, v$tau2_floor),
    admm_share_excluded = sh(v$admm_failed_points > 0), admm_share_margin_lt10 = sh(v$admm_margin_lt10), admm_share_margin_lt2 = sh(v$admm_margin_lt2),
    admm_share_top_df_pos = sh(v$admm_top_df_pos), admm_n_paper_discard = if (is_adm) sum(v$paper_discard %in% TRUE) else NA_integer_,
    admm_paper_discard_rate = sh(v$paper_discard %in% TRUE),
    admm_paper_mean_MSE = if (is_adm) nz(mean, pd$MSE) else NA_real_, admm_paper_se_MSE = if (is_adm) se(pd$MSE) else NA_real_,
    admm_paper_mean_MAD = if (is_adm) nz(mean, pd$MAD) else NA_real_, admm_paper_se_MAD = if (is_adm) se(pd$MAD) else NA_real_,
    row.names = NULL, stringsAsFactors = FALSE)
}))
# HQ 12-07: replication count per cell, printed (n_success / n_planned; failed fits are kept in the counts, flagged, never reseeded)
for (i in seq_len(nrow(cells))) cat(sprintf("cell %s %s %s n=%d tau=%.2f: n_success/n_planned = %d/%d (failed %d, discarded %d)
", cells$method[i],
  cells$baseline[i], cells$noise[i], as.integer(cells$n[i]), cells$tau[i], cells$n_valid[i], cells$n_tasks[i], cells$n_failed[i], cells$n_discarded[i]))
write.csv(cells, file.path(outdir, "cell_summary.csv"), row.names = FALSE)

# LaTeX tables in the paper's layout.
taus <- sort(unique(grid$tau)); noises <- intersect(names(labels_noise), unique(grid$noise)); methods <- intersect(names(labels_method), unique(grid$method))
taus_hdr <- paste(sprintf("$%.2f$", taus), collapse = " & ")
cellv <- function(sub, meth, nzz, col, digits) {
  r <- sub[sub$method == meth & sub$noise == nzz, , drop = FALSE]; r <- r[match(taus, r$tau), , drop = FALSE]
  if (col %in% c("mean_MCIW", "mean_coverage") && !any(r$has_ci, na.rm = TRUE) && all(r$n_valid > 0L)) return(rep("--", length(taus)))
  ifelse(is.na(r[[col]]), "NA", sprintf(paste0("%.", digits, "f"), r[[col]]))
}
header_lines <- function(sub, what) {
  inc <- sum(sub$n_failed)
  c(sprintf("%% %s generated by cycle_tables_read.R, %s; valid fits per cell %d to %d, discarded %d, missing or failed %d", what, utc(),
            min(sub$n_valid), max(sub$n_valid), sum(sub$n_discarded), inc), if (inc > 0L) "% INCOMPLETE: some cells miss tasks (failures.csv)")
}
msetab <- function(sub, sig, n, col, digits, cap, lab) {
  meths <- methods[vapply(methods, function(m) any(sub$method == m & sub$n_valid > 0L), logical(1))]
  body <- unlist(lapply(seq_along(noises), function(j) c(if (j > 1L) "\\midrule",
    sprintf("%s & %s \\\\", labels_noise[[noises[j]]], taus_hdr), "\\midrule",
    vapply(meths, function(m) sprintf("%s & %s \\\\", labels_method[[m]], paste(cellv(sub, m, noises[j], col, digits), collapse = " & ")), character(1)))))
  c(header_lines(sub, lab), "\\begin{table}[!htbp]", "\\centering", "\\small", sprintf("\\caption{%s}", cap), sprintf("\\label{%s}", lab),
    sprintf("\\begin{tabular}{l%s}", strrep("r", length(taus))), "\\toprule", body, "\\bottomrule", "\\end{tabular}", "\\end{table}")
}
madtab <- function(sub, sig, n, cap, lab) {
  meths <- methods[vapply(methods, function(m) any(sub$method == m & sub$n_valid > 0L), logical(1))]
  nc <- 1L + 2L * length(taus); a <- 2L; b <- 1L + length(taus)
  body <- unlist(lapply(seq_along(noises), function(j) c(if (j > 1L) "\\addlinespace[3pt]",
    sprintf("\\multicolumn{%d}{@{}l}{\\textit{%s}} \\\\", nc, labels_noise[[noises[j]]]),
    vapply(meths, function(m) sprintf("%s & %s & %s \\\\", labels_method[[m]], paste(cellv(sub, m, noises[j], "mean_MAD", 4), collapse = " & "),
                                      paste(cellv(sub, m, noises[j], "mean_MCIW", 4), collapse = " & ")), character(1)))))
  c(header_lines(sub, lab), "\\begin{table}[htbp]", "\\centering", "\\small", "\\setlength{\\tabcolsep}{3pt}", sprintf("\\caption{%s}", cap),
    sprintf("\\label{%s}", lab), sprintf("\\begin{tabular}{@{}l%s@{}}", strrep("r", 2L * length(taus))), "\\toprule",
    sprintf(" & \\multicolumn{%d}{c}{MAD} & \\multicolumn{%d}{c}{MCIW} \\\\", length(taus), length(taus)),
    sprintf("\\cmidrule(lr){%d-%d}\\cmidrule(l){%d-%d}", a, b, b + 1L, nc),
    sprintf("Method & %s & %s \\\\", taus_hdr, taus_hdr), "\\midrule", body, "\\bottomrule", "\\end{tabular}", "\\end{table}")
}
# Footnote under every table with Onizuka rows (HQ, E33 rulings): the published samplers' clamps, run as published, and the shares at which they
# bound in THESE fits (per-fit shares of retained sweeps from the worker's diag: w_floor_mean, tau2_floor_share), for this signal.
pct <- function(v) { v <- v[!is.na(v)]; if (length(v)) sprintf("%.0f\\%%", 100 * mean(v)) else NA_character_ }
footnote <- function(sig, n) {
  if (is.null(per)) return(character(0))
  p <- per[per$baseline == sig & per$status == "ok" & per$method %in% c("onizuka_lap", "onizuka_hs"), , drop = FALSE]
  if (!nrow(p)) return(character(0))
  hs <- p[p$method == "onizuka_hs", , drop = FALSE]; lp <- p[p$method == "onizuka_lap", , drop = FALSE]; ns <- sort(unique(p$n))
  t_here <- pct(hs$tau2_floor[hs$n == n]); t_max <- nz(max, hs$tau2_floor[hs$n == n])
  t_byn <- vapply(ns, function(m) pct(hs$tau2_floor[hs$n == m]), character(1))
  s1 <- if (!is.na(t_here)) sprintf(" In these fits the horseshoe $\\tau^2$ was at its lower clamp in %s of the retained sweeps on average (up to %.0f\\%% in one fit)%s.",
          t_here, 100 * t_max, if (length(ns) > 1L && !anyNA(t_byn)) sprintf("; over %s the average share was %s", paste(sprintf("$n=%d$", ns), collapse = ", "),
          paste(t_byn, collapse = ", ")) else "") else ""
  w_l <- pct(lp$w2_floor[lp$n == n]); w_h <- pct(hs$w2_floor[hs$n == n])
  s2 <- if (!is.na(w_l) || !is.na(w_h)) sprintf(" The local scales were at their lower clamp in %s of the retained draws.",
          paste(c(if (!is.na(w_l)) sprintf("%s (Laplace)", w_l), if (!is.na(w_h)) sprintf("%s (horseshoe)", w_h)), collapse = " and ")) else ""
  c("\\par\\smallskip", paste0("\\parbox{\\linewidth}{\\footnotesize The samplers of \\citet{onizuka2024fast} are run as published: they clamp the local ",
    "scales to $w\\in[10^{-6},10^{6}]$ and, for the horseshoe, the global scale to $\\tau^2\\in[10^{-5},10^{5}]$.", s1, s2, "}"))
}
with_foot <- function(x, ft) append(x, ft, after = length(x) - 1L)   # before \end{table}
# ADMM footnotes (HQ O17/E34): the rule of each table, with the shares in THESE fits (signal sig, size n).
grid_txt <- function(n) if (n == 500L) "$\\log\\lambda=0,0.5,\\dots,12$" else "$\\log\\lambda=1,1.5,\\dots,13$"
admm_fits <- function(sig, n) if (is.null(per)) per else per[per$method == "admm" & per$baseline == sig & per$n == n & per$status == "ok", , drop = FALSE]
admm_footnote <- function(sig, n, rules_lab) {
  a <- admm_fits(sig, n); if (is.null(a) || !nrow(a)) return(character(0))
  # HQ 12-11 (E39 handoff): the grid is no longer a fixed 25-point grid. The footnote states the E42 rule (ADMM_FIX_RULE.md: R1 cost-scaled
  # rescue, R2 upward extension, A2 stop after 2 failed extension points) and the counts in THESE fits. Production fits all carry the fields.
  stopifnot("ADMM fits lack the E42 fix fields (grid_ext, n_rescued, failed_adjacent_to_pick)" =
    !anyNA(a$admm_ext_up), !anyNA(a$admm_ext_down), !anyNA(a$admm_n_rescued), !anyNA(a$admm_failed_adjacent))
  N <- nrow(a); cnt <- function(z) sprintf("%d of %d", sum(z), N)
  pc <- function(z) { v <- 100 * mean(z); sprintf(if (v > 0 && v < 1) "%.1f\\%%" else "%.0f\\%%", v) }   # a nonzero share under 1% is not printed as 0%
  ext <- a$admm_ext_up > 0 | a$admm_ext_down > 0; fl <- a$admm_failed_points > 0
  c("\\par\\smallskip", paste0("\\parbox{\\linewidth}{\\footnotesize ADMM: $\\lambda$ is chosen by extended BIC over the solved points of a grid ",
    "that starts at the 25 points ", grid_txt(n), " and is extended upward in steps of 0.5 in $\\log\\lambda$ while the selected point is the highest ",
    "solved one and has nonzero degrees of freedom", if (any(a$admm_ext_down > 0)) " (downward, likewise, while it is the lowest)" else "",
    "; the extension stops after two consecutive extension points at which the solver failed. A grid point at which the linear-programming ",
    "solver does not converge is retried with cost-scaled preconditioning; points still unsolved are excluded from the selection, and every ",
    "replication is kept. ",
    sprintf("In these fits the grid was extended in %s ADMM fits; the cost-scaled retry rescued %d grid points; %s fits (%s) had at least one unsolved $\\lambda$, ",
            cnt(ext), as.integer(sum(a$admm_n_rescued)), cnt(fl), pc(fl)),
    sprintf("in %s an unsolved $\\lambda$ was next to the selected one, and in %s within 10 eBIC units of it (%s within 2); ",
            cnt(a$admm_failed_adjacent), pc(a$admm_margin_lt10), pc(a$admm_margin_lt2)),
    sprintf("%s of the selected $\\lambda$ were at the top of the grid with nonzero degrees of freedom. ", pc(a$admm_top_df_pos)),
    sprintf("Table~\\ref{%s} applies the paper's rule instead (a replication is discarded if the solver failed at any grid point).}", rules_lab)))
}
admmtab <- function(sub, n, cap, lab) {
  a <- sub[sub$method == "admm", , drop = FALSE]; if (!nrow(a) || all(a$n_valid == 0L)) return(NULL)
  rw <- function(nzz, col, digits, label) { r <- a[a$noise == nzz, , drop = FALSE]; r <- r[match(taus, r$tau), , drop = FALSE]
    sprintf("%s & %s \\\\", label, paste(ifelse(is.na(r[[col]]), "NA", sprintf(paste0("%.", digits, "f"), r[[col]])), collapse = " & ")) }
  body <- unlist(lapply(seq_along(noises), function(j) { z <- noises[j]; c(if (j > 1L) "\\addlinespace[3pt]",
    sprintf("\\multicolumn{%d}{@{}l}{\\textit{%s}} \\\\", 1L + length(taus), labels_noise[[z]]),
    rw(z, "mean_MSE", 6, "MSE, all replications (primary)"), rw(z, "admm_paper_mean_MSE", 6, "MSE, paper's discard rule"),
    rw(z, "mean_MAD", 4, "MAD, all replications (primary)"), rw(z, "admm_paper_mean_MAD", 4, "MAD, paper's discard rule"),
    rw(z, "admm_paper_discard_rate", 2, "Discarded by the paper's rule"), rw(z, "admm_share_excluded", 2, "$\\ge 1$ $\\lambda$ excluded"),
    rw(z, "admm_share_margin_lt10", 2, "Excluded $\\lambda$ within 10 eBIC"), rw(z, "admm_share_margin_lt2", 2, "Excluded $\\lambda$ within 2 eBIC"),
    rw(z, "admm_share_top_df_pos", 2, "Top-of-grid pick, df $>0$")) }))
  foot <- c("\\par\\smallskip", paste0("\\parbox{\\linewidth}{\\footnotesize Sensitivity of ADMM to the treatment of non-converged grid points, from the same fits. ",
    "Primary rule (main tables): extended BIC over the converged grid points, every replication kept. Paper's rule: a replication is discarded if the ",
    "solver failed at any point of its grid (the base grid ", grid_txt(n), " and any extension points), and the means are over the remaining replications. Shares are over all replications of the cell.}"))
  c(header_lines(sub, lab), "\\begin{table}[htbp]", "\\centering", "\\small", sprintf("\\caption{%s}", cap), sprintf("\\label{%s}", lab),
    sprintf("\\begin{tabular}{@{}l%s@{}}", strrep("r", length(taus))), "\\toprule", sprintf("ADMM & %s \\\\", taus_hdr), "\\midrule", body,
    "\\bottomrule", "\\end{tabular}", foot, "\\end{table}")
}
report <- c(sprintf("cycle tables, %s; run roots: %s", utc(), paste(roots, collapse = ", ")),
            sprintf("tasks in the grid %d, read %d (ok %d, discarded %d), missing or failed %d (retry_indices.txt)", nrow(grid), sum(ok),
                    if (is.null(per)) 0L else sum(per$status == "ok"), if (is.null(per)) 0L else sum(per$status == "discarded"), sum(!ok)), "")
for (sig in unique(grid$baseline)) for (n in sort(unique(grid$n))) {
  sub <- cells[cells$baseline == sig & cells$n == n, , drop = FALSE]; s <- tolower(sig)
  sfx <- if (n == 500L) "" else sprintf("_n%d", n); f <- function(kind) file.path(outdir, "tables", sprintf("%s_int_%s_n%04d.tex", s, kind, n))
  rules_lab <- sprintf("tab:%s_int_admm_rules%s", s, sfx)
  ft <- c(footnote(sig, n), admm_footnote(sig, n, rules_lab))                # Onizuka footnote unchanged, then the ADMM rule footnote
  writeLines(msetab(sub, sig, n, "mean_MSE", 6, sprintf("Mean squared error (MSE) for %s ($k=2$), $n=%d$, at interior quantile levels.",
             labels_signal[[sig]], n), sprintf("tab:%s_int_mse%s", s, sfx)) |> with_foot(ft), f("mse"))
  writeLines(madtab(sub, sig, n, sprintf("Interior-quantile MAD and MCIW for the %s signal, $n=%d$ (--: ADMM gives no intervals).", sig, n),
             sprintf("tab:%s_int_mad_mciw%s", s, sfx)) |> with_foot(ft), f("mad_mciw"))
  writeLines(msetab(sub, sig, n, "mean_coverage", 3, sprintf("Coverage of the pointwise $95\\%%$ intervals for %s ($k=2$), $n=%d$, at interior quantile levels (--: ADMM gives no intervals).",
             labels_signal[[sig]], n), sprintf("tab:%s_int_cov%s", s, sfx)) |> with_foot(ft), f("cov"))
  at <- admmtab(sub, n, sprintf("ADMM under the two rules for non-converged grid points, %s, $n=%d$.", labels_signal[[sig]], n), rules_lab)
  if (!is.null(at)) writeLines(at, f("admm_rules"))
  a <- admm_fits(sig, n)
  if (!is.null(a) && nrow(a)) report <- c(report, sprintf("%s n = %d ADMM: fits %d; >= 1 excluded lambda %.3f; margin < 10 %.3f, < 2 %.3f; top df > 0 %.3f; paper's rule discards %.3f",
    sig, n, nrow(a), mean(a$admm_failed_points > 0), mean(a$admm_margin_lt10), mean(a$admm_margin_lt2), mean(a$admm_top_df_pos), mean(a$paper_discard)))
  report <- c(report, sprintf("%s n = %d: cells %d, valid fits per cell %d to %d, discarded %d, missing or failed %d%s", sig, n, nrow(sub),
                              min(sub$n_valid), max(sub$n_valid), sum(sub$n_discarded), sum(sub$n_failed), if (sum(sub$n_failed)) "  INCOMPLETE" else ""),
              sprintf("  clamp shares (retained sweeps, mean over fits): HS tau^2 floor %.3f (max %.3f), w^2 floor Laplace %.3f, HS %.3f", nz(mean, sub$mean_tau2_floor[sub$method == "onizuka_hs"]),
                      nz(max, sub$max_tau2_floor), nz(mean, sub$mean_w2_floor[sub$method == "onizuka_lap"]), nz(mean, sub$mean_w2_floor[sub$method == "onizuka_hs"])))
}
writeLines(report, file.path(outdir, "tables_report.txt")); cat(report, sep = "\n")
if (sum(!ok)) { cat("FAILURES:", sum(!ok), "- first problems:\n"); print(head(failures[c("index", "problem")], 10), row.names = FALSE) }
