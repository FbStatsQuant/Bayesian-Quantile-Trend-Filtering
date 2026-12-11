# E47 reader (compute node only). Three modes, run from the E47 run folder:
#   Rscript --vanilla e47_read.R part  CODE SUMDIR I     I = 1..12: joint, (kappa, design) = I; I = 13, 14: individual, kappa 1e-3 / 1e-4
#   Rscript --vanilla e47_read.R merge CODE SUMDIR REPO_TABLES   (REPO_TABLES = code/experiments/extreme_quantiles; published values)
# Joint: E30 joint_read.R's read_run() unchanged (evaluated up to its main block, as E41's e41_read.R), on a per-design sub-manifest; plus per
#   fit and level: lambda / ell_n, floor share (pooled share of retained lambda draws < 1.01 ell_n, from joint_run.R), min gaps and the crossing counts.
# Crossings (App. D.2): among the reported levels {.96,.97,.98,.99}; for tau_a < tau_b a crossing is an index with est_a > est_b; a level's
#   neighbouring count sums its crossings with the adjacent reported levels, its all-other count those with the other three. Per seed, then
#   averaged over seeds. Individual: the six separate fits' posterior means (one kappa, design, seed). Joint: the pooled posterior means.
# MC SE = sd over replications / sqrt(number of replications). Only evaluable fits enter (status counts are reported).
a <- commandArgs(trailingOnly = TRUE); mode <- a[1]; code <- a[2]; sdir <- a[3]; dir.create(sdir, showWarnings = FALSE, recursive = TRUE)
TAUS <- c(.90, .93, .96, .97, .98, .99); REP <- c(.96, .97, .98, .99); B <- c("VS", "S"); Z <- c("Normal", "Mixed", "Beta"); K <- c("1e3", "1e4")
cross_counts <- function(E) {           # E: n x 6 matrix of posterior means at TAUS; returns per reported level c(nb, all)
  r <- match(REP, TAUS); C <- matrix(0, 4, 4)
  for (p in 1:3) for (q in (p + 1):4) C[p, q] <- C[q, p] <- sum(E[, r[p]] > E[, r[q]])
  data.frame(tau = REP, cross_nb = vapply(1:4, function(l) sum(C[l, intersect(c(l - 1, l + 1), 1:4)]), 0), cross_all = rowSums(C)) }
if (mode == "part") {
  I <- as.integer(a[4])
  if (I <= 12L) {
    g <- expand.grid(z = Z, b = B, k = K, stringsAsFactors = FALSE)[I, ]; k <- g$k; b <- g$b; z <- g$z
    out <- sprintf("out_joint_k%s", k); man <- read.csv(sprintf("e47_joint_k%s.csv", k), stringsAsFactors = FALSE, colClasses = c(levels = "character"))
    sub <- man[man$baseline == b & man$noise == z, ]; stopifnot(nrow(sub) == 200L)
    smf <- file.path(sdir, sprintf("man_k%s_%s_%s.csv", k, b, z)); write.csv(sub, smf, row.names = FALSE)
    jr <- file.path(code, "engineering", "E30_Joint", "joint_read.R"); src <- readLines(jr); cut <- grep("^M <- read_run\\(", src); stopifnot(length(cut) == 1L)
    commandArgs <- function(trailingOnly = TRUE) c(out, smf, "e47")
    eval(parse(text = src[seq_len(cut - 1L)]), envir = globalenv())
    M <- read_run(out, smf)
    ex <- do.call(rbind, lapply(split(sub, sub$data_seed), function(mk) {
      rr <- lapply(file.path(out, paste0(mk$task, ".rds")), function(f) if (file.exists(f)) readRDS(f) else NULL)
      if (any(vapply(rr, function(r) is.null(r) || !is.na(r$error), TRUE))) return(NULL)
      ell <- rr[[1]]$ell; est <- Reduce(`+`, lapply(rr, `[[`, "est")) / length(rr); cc <- cross_counts(est)
      x <- do.call(rbind, lapply(seq_along(TAUS), function(j) { L <- unlist(lapply(rr, function(r) r$lambda_post[, j]))
        data.frame(data_seed = mk$data_seed[1], level = j, ell_n = ell, lambda_med_over_ell = median(L) / ell, floor_share = mean(L < 1.01 * ell),
                   min_gap_draws = min(vapply(rr, `[[`, 0, "min_gap_draws")), min_gap_sweeps = min(vapply(rr, `[[`, 0, "min_gap_sweeps")),
                   n_z_guard = sum(vapply(rr, function(r) sum(r$n_z_guard), 0)), n_sigma_guard = sum(vapply(rr, function(r) sum(r$n_sigma_guard), 0)),
                   cross_all6 = sum(vapply(seq_len(5), function(p) sum(vapply((p + 1):6, function(q) sum(est[, p] > est[, q]), 0)), 0))) }))
      x$cross_nb <- cc$cross_nb[match(TAUS[x$level], cc$tau)]; x$cross_all <- cc$cross_all[match(TAUS[x$level], cc$tau)]
      rm(rr); invisible(gc()); x }))
    F <- merge(M$fits, ex, by = c("data_seed", "level"), all.x = TRUE); F$kappa <- k
    M$chains$kappa <- k
    write.csv(F, file.path(sdir, sprintf("joint_fits_k%s_%s_%s.csv", k, b, z)), row.names = FALSE)
    write.csv(M$chains, file.path(sdir, sprintf("joint_chains_k%s_%s_%s.csv", k, b, z)), row.names = FALSE)
    cat(sprintf("joint k%s %s %s: %d fits evaluable of %d; chains ok %d of %d\n", k, b, z, sum(M$fits$evaluable[M$fits$level == 1]), 100, sum(M$chains$status == "ok"), nrow(M$chains)))
  } else {
    k <- K[I - 12L]; man <- read.csv("e47_ind.csv", stringsAsFactors = FALSE); man <- man[sprintf("%.0e", man$kappa) == sprintf("%.0e", as.numeric(paste0("1e-", substr(k, 3, 3)))), ]
    stopifnot(nrow(man) == 3600L)
    rows <- vector("list", nrow(man)); ests <- list()
    for (i in seq_len(nrow(man))) {
      f <- file.path("out_ind", paste0(man$task[i], ".rds")); r <- if (file.exists(f)) readRDS(f) else NULL
      st <- if (is.null(r)) "missing" else if (!is.na(r$error)) paste("error:", r$error) else if (!all(is.finite(c(r$est, r$lo, r$hi)))) "nonfinite" else "ok"
      ok <- st == "ok"; m <- if (ok) r$metrics else c(MSE = NA, MAD = NA, coverage = NA, MCIW = NA)
      g1 <- function(nm) if (!is.null(r) && !is.null(r[[nm]])) r[[nm]] else NA
      rows[[i]] <- data.frame(task = man$task[i], kappa = k, baseline = man$baseline[i], noise = man$noise[i], tau = man$tau[i], seed = man$seed[i], status = st,
        MSE = m[["MSE"]], MAD = m[["MAD"]], coverage = m[["coverage"]], MCIW = m[["MCIW"]], acc_post = g1("acc_post"), ess_theta_full_med = g1("ess_theta_full_med"),
        ess_log_lambda = g1("ess_log_lambda"), lambda_median_over_ell = g1("lambda_median_over_ell"), floor_share = g1("floor_share"),
        n_sigma_guard = g1("n_sigma_guard"), fit_seconds = g1("fit_seconds"), cpu_model = g1("cpu_model"), chain_seed = g1("chain_seed"), stringsAsFactors = FALSE)
      if (ok) ests[[paste(man$baseline[i], man$noise[i], man$seed[i], sprintf("%.2f", man$tau[i]))]] <- r$est
    }
    P <- do.call(rbind, rows); write.csv(P, file.path(sdir, sprintf("ind_tasks_k%s.csv", k)), row.names = FALSE)
    cr <- list()
    for (b in B) for (z in Z) for (s in 1:100) {
      E <- lapply(sprintf("%.2f", TAUS), function(t) ests[[paste(b, z, s, t)]])
      if (any(vapply(E, is.null, TRUE))) next
      E <- do.call(cbind, E); cc <- cross_counts(E)
      cr[[length(cr) + 1L]] <- data.frame(kappa = k, baseline = b, noise = z, seed = s, cc,
        cross_all6 = sum(vapply(1:5, function(p) sum(vapply((p + 1):6, function(q) sum(E[, p] > E[, q]), 0)), 0))) }
    write.csv(do.call(rbind, cr), file.path(sdir, sprintf("ind_cross_k%s.csv", k)), row.names = FALSE)
    cat(sprintf("individual k%s: %s\n", k, paste(names(table(P$status)), table(P$status), collapse = "; ")))
  }
} else if (mode == "merge") {
  et <- a[4]; se <- function(v) sd(v) / sqrt(length(v))
  rk <- function(f) read.csv(f, stringsAsFactors = FALSE, colClasses = c(kappa = "character"))   # "1e3"/"1e4" would otherwise parse as 1000/10000 (HQ 12-11)
  P <- do.call(rbind, lapply(K, function(k) rk(file.path(sdir, sprintf("ind_tasks_k%s.csv", k)))))
  CR <- do.call(rbind, lapply(K, function(k) rk(file.path(sdir, sprintf("ind_cross_k%s.csv", k)))))
  JF <- do.call(rbind, lapply(list.files(sdir, "^joint_fits_k", full.names = TRUE), rk))
  JC <- do.call(rbind, lapply(list.files(sdir, "^joint_chains_k", full.names = TRUE), rk))
  stopifnot(nrow(JF) == 2 * 6 * 100 * 6, nrow(JC) == 2400L, nrow(P) == 7200L)
  stopifnot("kappa labels" = setequal(unique(P$kappa), K), all(table(P$kappa)[K] == 3600L), setequal(unique(JF$kappa), K), all(table(JF$kappa)[K] == 3600L),
            setequal(unique(JC$kappa), K), all(table(JC$kappa)[K] == 1200L), all(unique(CR$kappa) %in% K))
  # ---- per (kappa, design, tau) summaries ----
  ind <- do.call(rbind, lapply(split(P, list(P$kappa, P$baseline, P$noise, P$tau), drop = TRUE), function(g) { o <- g[g$status == "ok", ]
    cr <- CR[CR$kappa == g$kappa[1] & CR$baseline == g$baseline[1] & CR$noise == g$noise[1] & abs(CR$tau - g$tau[1]) < 1e-9, ]
    data.frame(row = "Bayesian-PMALA", kappa = g$kappa[1], baseline = g$baseline[1], noise = g$noise[1], tau = g$tau[1], n_ok = nrow(o), n_total = nrow(g),
      status = paste(names(table(g$status)), table(g$status), sep = "=", collapse = ";"),
      mse = mean(o$MSE), mse_se = se(o$MSE), mad = mean(o$MAD), coverage = mean(o$coverage), coverage_se = se(o$coverage), mciw = mean(o$MCIW), mciw_se = se(o$MCIW),
      acc = mean(o$acc_post), acc_min = min(o$acc_post), acc_max = max(o$acc_post), lambda_over_ell_med = median(o$lambda_median_over_ell),
      floor_share = mean(o$floor_share), floor_share_max = max(o$floor_share), ess_loglam_med = median(o$ess_log_lambda), n_sigma_guard = sum(o$n_sigma_guard),
      cross_nb = if (nrow(cr)) mean(cr$cross_nb) else NA, cross_all = if (nrow(cr)) mean(cr$cross_all) else NA, n_cross_seeds = nrow(cr),
      fit_seconds_med = median(o$fit_seconds), stringsAsFactors = FALSE) }))
  jnt <- do.call(rbind, lapply(split(JF, list(JF$kappa, JF$baseline, JF$noise, JF$tau), drop = TRUE), function(g) { o <- g[g$evaluable %in% TRUE, ]
    ch <- JC[JC$kappa == g$kappa[1] & JC$baseline == g$baseline[1] & JC$noise == g$noise[1], ]
    data.frame(row = "Joint sampler (non-crossing)", kappa = g$kappa[1], baseline = g$baseline[1], noise = g$noise[1], tau = g$tau[1], n_ok = nrow(o), n_total = nrow(g),
      status = paste(names(table(ch$status)), table(ch$status), sep = "=", collapse = ";"),
      mse = mean(o$mse), mse_se = se(o$mse), mad = mean(o$mad), coverage = mean(o$coverage), coverage_se = se(o$coverage), mciw = mean(o$mciw), mciw_se = se(o$mciw),
      acc = mean(o$acc_post), acc_min = min(o$acc_post), acc_max = max(o$acc_post), lambda_over_ell_med = median(o$lambda_med_over_ell),
      floor_share = mean(o$floor_share), floor_share_max = max(o$floor_share), ess_loglam_med = median(o$essb_lambda), n_sigma_guard = sum(o$n_sigma_guard),
      cross_nb = if (g$tau[1] >= .955) mean(o$cross_nb) else NA, cross_all = if (g$tau[1] >= .955) mean(o$cross_all) else NA, n_cross_seeds = nrow(o),
      fit_seconds_med = median(o$seconds_total), rhat_max_med = median(o$rhat_max), n_z_guard = sum(o$n_z_guard), min_gap_draws = min(o$min_gap_draws),
      cross_all6_total = sum(o$cross_all6), stringsAsFactors = FALSE) }))
  S <- rbind(cbind(ind, rhat_max_med = NA, n_z_guard = NA, min_gap_draws = NA, cross_all6_total = NA), jnt)
  S <- S[order(S$kappa, match(S$baseline, B), match(S$noise, c("Beta", "Mixed", "Normal")), S$row, S$tau), ]
  write.csv(S, file.path(sdir, "e47_summary.csv"), row.names = FALSE)
  # ---- published rows (the paper's Tables 2/3 sources: mse_consolidated_oct7.csv, with SEs) ----
  pub <- read.csv(file.path(et, "tables_20261023", "mse_consolidated_oct7.csv"), stringsAsFactors = FALSE)
  pmap <- c("Onizuka Laplace" = "Onizuka (Laplace)", "Onizuka HS" = "Onizuka (Horseshoe)", "Indiv. PMALA" = "Bayesian-PMALA", "ADMM (eBIC)" = "ADMM", "Joint PMALA" = "Joint sampler (non-crossing)")
  pub$row <- pmap[pub$method]; stopifnot(!anyNA(pub$row), nrow(pub) == 180L)
  ROWS <- c("Onizuka (Laplace)", "Onizuka (Horseshoe)", "Bayesian-PMALA", "ADMM", "Joint sampler (non-crossing)"); NZ <- c(Beta = "Beta", Mixed = "Mixed normal", Normal = "Gaussian")
  lines_tab <- function(k, b, with_se = FALSE) {
    L <- c("\\toprule"); md <- character(0)
    for (z in names(NZ)) {
      hdr <- paste(NZ[[z]], paste(sprintf("$%.2f$", TAUS), collapse = " & "), sep = " & ")
      L <- c(L, if (z != "Beta") "\\midrule", paste0(hdr, " \\\\"), "\\midrule"); md <- c(md, sprintf("| **%s** | %s |", NZ[[z]], paste(sprintf("%.2f", TAUS), collapse = " | ")), "|---|---|---|---|---|---|---|")
      for (r in ROWS) {
        new <- r %in% c("Bayesian-PMALA", "Joint sampler (non-crossing)")
        v <- vapply(TAUS, function(t) { if (new) { x <- S[S$row == r & S$kappa == k & S$baseline == b & S$noise == z & abs(S$tau - t) < 1e-9, ]; c(x$mse, x$mse_se) } else {
          x <- pub[pub$row == r & pub$baseline == b & pub$noise == z & abs(pub$tau - t) < 1e-9, ]; c(x$mean_MSE, x$se_MSE) } }, numeric(2))
        cell <- if (with_se) sprintf("%.4f (%.4f)", v[1, ], v[2, ]) else sprintf("%.4f", v[1, ])
        L <- c(L, paste0(r, " & ", paste(cell, collapse = " & "), " \\\\")); md <- c(md, sprintf("| %s%s | %s |", r, if (new) " **(new)**" else "", paste(cell, collapse = " | ")))
      }
    }
    list(tex = c(L, "\\bottomrule"), md = md) }
  for (k in K) for (b in B) {
    x <- lines_tab(k, b); writeLines(x$tex, file.path(sdir, sprintf("table_%s_ext_upper_mse_k%s_body.tex", tolower(b), k)))
    writeLines(c(sprintf("### %s, kappa = %s (new: Bayesian-PMALA = H+P2, joint = E30 floored, 2 pooled chains; others as published). MSE (MC SE)", b, sub("1e", "1e-", k)), "", lines_tab(k, b, TRUE)$md, ""),
               file.path(sdir, sprintf("table_%s_ext_upper_mse_k%s.md", tolower(b), k)))
  }
  # ---- new vs old (published) for our two rows ----
  old <- pub[pub$row %in% c("Bayesian-PMALA", "Joint sampler (non-crossing)"), c("row", "baseline", "noise", "tau", "mean_MSE", "se_MSE")]
  cmp <- merge(S[, c("row", "kappa", "baseline", "noise", "tau", "mse", "mse_se", "coverage", "mciw", "floor_share", "lambda_over_ell_med", "acc", "cross_nb", "cross_all")], old, by = c("row", "baseline", "noise", "tau"))
  cmp$ratio_new_old <- cmp$mse / cmp$mean_MSE
  oth <- pub[!pub$row %in% c("Bayesian-PMALA", "Joint sampler (non-crossing)"), ]
  bo <- aggregate(mean_MSE ~ baseline + noise + tau, oth, min); names(bo)[4] <- "best_other_mse"
  cmp <- merge(cmp, bo, by = c("baseline", "noise", "tau")); cmp$beats_best_other <- cmp$mse < cmp$best_other_mse
  write.csv(cmp[order(cmp$kappa, cmp$row, cmp$baseline, cmp$noise, cmp$tau), ], file.path(sdir, "e47_new_vs_old.csv"), row.names = FALSE)
  gm <- aggregate(log(ratio_new_old) ~ row + kappa + baseline, cmp, mean); gm$geo_ratio <- exp(gm[[4]])
  wins <- aggregate(beats_best_other ~ row + kappa + baseline, cmp, sum)
  kk <- merge(S[S$kappa == "1e3", c("row", "baseline", "noise", "tau", "mse")], S[S$kappa == "1e4", c("row", "baseline", "noise", "tau", "mse")], by = c("row", "baseline", "noise", "tau"), suffixes = c("_k1e3", "_k1e4"))
  kk$ratio_k1e3_over_k1e4 <- kk$mse_k1e3 / kk$mse_k1e4; write.csv(kk, file.path(sdir, "e47_kappa_compare.csv"), row.names = FALSE)
  gk <- aggregate(log(ratio_k1e3_over_k1e4) ~ row + baseline + noise, kk, mean); gk$geo <- exp(gk[[4]])
  sink(file.path(sdir, "report.txt")); options(width = 220)
  cat("E47 report\n\nStatus (individual tasks):\n"); print(table(P$kappa, P$status)); cat("\nStatus (joint chains):\n"); print(table(JC$kappa, JC$status))
  cat("\nGeometric-mean MSE ratio new / published, by row x kappa x signal (36 cells -> 18 per signal):\n"); print(gm[, c("row", "kappa", "baseline", "geo_ratio")], row.names = FALSE, digits = 3)
  cat("\nCells (of 18 per signal) where the new row beats every published competitor row (Onizuka L/HS, ADMM):\n"); print(wins, row.names = FALSE)
  cat("\nkappa 1e-3 / 1e-4 MSE, geometric mean over the 6 levels:\n"); print(gk[, c("row", "baseline", "noise", "geo")], row.names = FALSE, digits = 3)
  cat("\nFull summary (per kappa, design, level):\n"); print(S[, c("row", "kappa", "baseline", "noise", "tau", "n_ok", "mse", "mse_se", "coverage", "mciw", "acc", "lambda_over_ell_med", "floor_share", "cross_nb", "cross_all", "ess_loglam_med", "n_sigma_guard", "rhat_max_med", "n_z_guard", "min_gap_draws")], row.names = FALSE, digits = 4)
  cat("\nJoint: total crossings of the pooled posterior means over all 6 levels (should be 0):", sum(JF$cross_all6, na.rm = TRUE), "\n")
  sink(); cat(readLines(file.path(sdir, "report.txt")), sep = "\n")
}
