# Reader for the ADMM solver-variant test (admm_solver_test.slurm). Applies the pre-registered rule of ADMM_SOLVER_TEST_README.md mechanically.
# For a NOTS job (no R on the login node). NOT YET RUN. Usage:  Rscript --vanilla admm_solver_test_read.R RUN_DIR OUTDIR
# Outputs (OUTDIR): report.txt (also printed), points.csv (every re-solved point), top_check.csv (a), provisional_picks.csv (b).
options(warn = 1)
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 2L)
run_root <- normalizePath(args[1], mustWork = TRUE); outdir <- args[2]; dir.create(outdir, showWarnings = FALSE, recursive = TRUE)
files <- sort(list.files(file.path(run_root, "admm_solver_test"), pattern = "^r_[0-9]{3}\\.rds$", full.names = TRUE))
R <- lapply(files, readRDS); stopifnot(length(R) >= 1L)
n_man <- R[[1]]$n_manifest; got <- vapply(R, function(r) r$manifest_row$I, integer(1))
missing <- setdiff(seq_len(n_man), got)
L <- character(0); say <- function(...) L <<- c(L, sprintf(...))
say("ADMM solver-variant test: %d of %d task results present%s; piqp %s", length(R), n_man,
    if (length(missing)) paste0(" (MISSING: ", paste(head(missing, 20), collapse = " "), ")") else "", paste(unique(vapply(R, `[[`, "", "piqp_version")), collapse = "/"))
key <- function(r) paste(r$manifest_row$set, r$manifest_row$index, r$variant)
names(R) <- vapply(R, key, "")
pts <- do.call(rbind, lapply(R, function(r) {
  p <- r$path[r$path$resolved, ]; ff <- p$k %in% r$formerly_failed
  data.frame(set = r$manifest_row$set, index = r$manifest_row$index, variant = r$variant, n = r$n, tau = r$tau, k = p$k, log_lambda = log(p$lambda),
    formerly_failed = ff, pilot_solved = ifelse(p$k <= 25L, r$stored_path$status[pmin(p$k, 25L)] == "solved", NA),
    status = p$status, solved = p$status == "solved", iterations = p$iterations, seconds = p$seconds, df = p$df, row.names = NULL)
}))
write.csv(pts, file.path(outdir, "points.csv"), row.names = FALSE)
n_ff_total <- sum(vapply(R[grepl("^failed .* i_cap300k$", names(R))], function(r) length(r$formerly_failed), 1))
say("formerly failed points covered by (i): %d (expected 156)", n_ff_total)

# ---- ref reproduces the pilot (needed for (i) lines 3-5) ----
refs <- R[grepl(" ref$", names(R))]
ref_ok <- length(refs) == 30L && all(vapply(refs, function(r) {
  a <- r$path[1:25, ]; s <- r$stored_path
  identical(a$status, s$status) && isTRUE(all.equal(a$df, s$df)) && isTRUE(all.equal(a$ebic, s$ebic, tolerance = 1e-6))
}, logical(1)))
say("ref reproduces the pilot at every agree-set point (status, df, eBIC within 1e-6): %s", if (ref_ok) "YES" else "NO  -> REF NOT REPRODUCIBLE")

# ---- per-variant rule ----
verdict <- list(); cost <- c(); med2000 <- c()
for (V in c("i_cap300k", "ii_tol1e8", "iii_scalecost")) {
  fp <- pts[pts$set == "failed" & pts$variant == V & pts$formerly_failed, ]
  rescued <- sum(fp$solved); n_ff <- nrow(fp)
  newfail <- sum(pts$variant == V & pts$pilot_solved %in% TRUE & !pts$solved)
  it_prod <- if (V == "i_cap300k") sum(ifelse(fp$solved, 5000 + fp$iterations, 305000)) else sum(ifelse(fp$solved, fp$iterations, 55000))
  s2000 <- pts$seconds[pts$variant == V & pts$n == 2000L]
  l1 <- rescued >= 149L && n_ff == 156L; l2 <- newfail <= 7L
  if (V == "i_cap300k") {
    l3 <- l4 <- l5 <- ref_ok; agree_txt <- sprintf("lines 3-5 by construction: %s (ref reproduces the pilot)", if (ref_ok) "hold" else "NOT shown")
  } else {
    ag <- lapply(R[grepl(paste0("^agree .* ", V, "$"), names(R))], function(r) {
      rf <- R[[paste("agree", r$manifest_row$index, "ref")]]; if (is.null(rf)) return(NULL)
      both <- which(r$path$status[1:25] == "solved" & rf$path$status[1:25] == "solved")
      list(r = r, rf = rf, both = both)
    })
    ag <- Filter(Negate(is.null), ag)
    rows <- lapply(ag, function(z) {
      r <- z$r; rf <- z$rf; b <- z$both; ysd <- r$y_sd; stopifnot(is.finite(ysd), ysd > 0)
      dth <- vapply(b, function(k) max(abs(r$theta[, k] - rf$theta[, k])) / ysd, 1)
      dfe <- r$path$df[b] == rf$path$df[b]
      same_sel <- !is.na(r$selected) && !is.na(rf$selected) && r$selected == rf$selected
      list(df = data.frame(index = r$manifest_row$index, n = r$n, same_sel = same_sel,
        df_sel_eq = same_sel && r$path$df[r$selected] == rf$path$df[rf$selected],
        dth_sel = if (same_sel) max(abs(r$theta[, r$selected] - rf$theta[, rf$selected])) / ysd else Inf,
        n_both = length(b), n_df_eq = sum(dfe)), d = dth)
    })
    A <- do.call(rbind, lapply(rows, `[[`, "df")); alld <- unlist(lapply(rows, `[[`, "d"))
    l3 <- nrow(A) == 30L && all(A$same_sel); l4 <- l3 && all(A$df_sel_eq) && sum(A$n_df_eq) >= 0.99 * sum(A$n_both)
    l5 <- l3 && all(A$dth_sel <= 1e-6) && unname(stats::quantile(alld, 0.99)) <= 1e-5
    agree_txt <- sprintf("agree fits %d/30; same selected point %d; df equal at selected %d; df equal at %.2f%% of %d common points; theta diff/sd(y) at selected max %.2e; all points p99 %.2e max %.2e",
      nrow(A), sum(A$same_sel), sum(A$df_sel_eq), 100 * sum(A$n_df_eq) / sum(A$n_both), sum(A$n_both), max(A$dth_sel), stats::quantile(alld, 0.99), max(alld))
  }
  pass <- l1 && l2 && l3 && l4 && l5
  verdict[[V]] <- pass; cost[V] <- it_prod; med2000[V] <- stats::median(s2000)
  say("")
  say("[%s] %s", V, if (pass) "PASSES" else "FAILS")
  say("  1 rescue: %d of %d formerly failed points (need >= 149 of 156): %s", rescued, n_ff, if (l1) "ok" else "FAIL")
  for (nn in c(500L, 1000L, 2000L)) { q <- fp[fp$n == nn, ]
    say("      n=%d: rescued %d/%d; iterations of rescued median %.0f p90 %.0f max %.0f", nn, sum(q$solved), nrow(q),
        stats::median(q$iterations[q$solved]), stats::quantile(q$iterations[q$solved], 0.9, names = FALSE), suppressWarnings(max(q$iterations[q$solved]))) }
  say("  2 new failures at points solved in the pilot: %d (max 7): %s", newfail, if (l2) "ok" else "FAIL")
  say("  3-5 %s -> selected %s, df %s, theta %s", agree_txt, if (l3) "ok" else "FAIL", if (l4) "ok" else "FAIL", if (l5) "ok" else "FAIL")
  say("  cost: production-equivalent iterations on the formerly failed points %.0f; seconds per solve at n=2000: median %.2f p90 %.2f max %.2f",
      it_prod, stats::median(s2000), stats::quantile(s2000, 0.9, names = FALSE), max(s2000))
  dis <- R[grepl(paste0("^failed .* ", V, "$"), names(R))]
  say("  discarded pilot fits no longer discarded under %s: %d of %d (n=500 %d, 1000 %d, 2000 %d)", V, sum(!vapply(dis, `[[`, TRUE, "discarded")), length(dis),
      sum(!vapply(dis, `[[`, TRUE, "discarded") & vapply(dis, `[[`, 1, "n") == 500), sum(!vapply(dis, `[[`, TRUE, "discarded") & vapply(dis, `[[`, 1, "n") == 1000),
      sum(!vapply(dis, `[[`, TRUE, "discarded") & vapply(dis, `[[`, 1, "n") == 2000))
}
passing <- names(verdict)[unlist(verdict)]
win <- NA_character_
if (length(passing)) {
  cc <- cost[passing]; best <- passing[cc <= min(cc) * 1.05]
  win <- if (length(best) > 1L) best[which.min(med2000[best])] else best
}
say(""); say("%s", if (is.na(win)) "NO VARIANT PASSES" else sprintf("ADOPT %s (passing: %s)", win, paste(passing, collapse = ", ")))

# ---- (i) vs (ii)/(iii) on points both rescued (information) ----
for (V in c("ii_tol1e8", "iii_scalecost")) {
  d <- unlist(lapply(R[grepl("^failed .* i_cap300k$", names(R))], function(ri) {
    rv <- R[[paste("failed", ri$manifest_row$index, V)]]; if (is.null(rv)) return(NULL)
    k <- ri$formerly_failed[ri$path$status[ri$formerly_failed] == "solved" & rv$path$status[ri$formerly_failed] == "solved"]
    vapply(k, function(kk) max(abs(ri$theta[, kk] - rv$theta[, kk])) / ri$y_sd, 1)
  }))
  if (length(d)) say("info: (i) vs %s on %d points both rescued: theta diff/sd(y) median %.2e max %.2e", V, length(d), stats::median(d), max(d))
}

# ---- (a) top-of-grid check ----
tc <- do.call(rbind, lapply(R[vapply(R, function(r) isTRUE(r$top_ext), logical(1))], function(r) data.frame(index = r$manifest_row$index, n = r$n, tau = r$tau,
  variant = r$variant, pilot_pick_log_lambda = log(r$stored_path$lambda[r$stored_selected]), hq_grid_pick_log_lambda = r$log_lambda_hq_pick,
  inside = r$hq_pick_inside, df_at_pick = if (is.na(r$selected_hq_grid)) NA else r$path$df[r$selected_hq_grid],
  status_12.5 = r$path$status[26], status_13 = r$path$status[27])))
write.csv(tc, file.path(outdir, "top_check.csv"), row.names = FALSE)
say(""); say("(a) top-of-grid check, %d flagged fits at n >= 1000, pick on HQ's grid log lambda 1..13:", length(unique(tc$index)))
for (V in unique(tc$variant)) { q <- tc[tc$variant == V, ]
  say("  %s: inside (below e^13) %d of %d; at e^13 %d; not computable (a point failed) %d", V, sum(q$inside %in% TRUE), nrow(q), sum(q$inside %in% FALSE), sum(is.na(q$inside))) }
L <- c(L, capture.output(print(tc[tc$variant == "ref", c("index", "n", "tau", "pilot_pick_log_lambda", "hq_grid_pick_log_lambda", "inside", "df_at_pick")], row.names = FALSE)))

# ---- (b) provisional picks of the discarded fits ----
pp <- unique(do.call(rbind, lapply(R[grepl("^failed .* i_cap300k$", names(R))], function(r)
  data.frame(index = r$manifest_row$index, n = r$n, tau = r$tau, provisional_log_lambda = r$provisional_log_lambda))))
write.csv(pp, file.path(outdir, "provisional_picks.csv"), row.names = FALSE)
low <- sum(pp$n >= 1000L & pp$provisional_log_lambda <= 0.5 + 1e-9)
say(""); say("(b) provisional picks of the %d discarded fits (eBIC argmin over the pilot's solved points): picks at log lambda 0 or 0.5 at n >= 1000: %d", nrow(pp), low)
for (nn in c(500L, 1000L, 2000L)) { q <- pp$provisional_log_lambda[pp$n == nn]
  if (length(q)) say("  n=%d: %d fits, lowest pick log lambda %.1f, median %.1f, at the top (12) %d", nn, length(q), min(q), stats::median(q), sum(q >= 12 - 1e-9)) }
writeLines(L, file.path(outdir, "report.txt")); cat(L, sep = "\n")
cat("ADMM_SOLVER_TEST_READ_DONE", outdir, "\n")
