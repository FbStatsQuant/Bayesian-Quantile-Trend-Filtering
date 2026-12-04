# E31 selection reader (ED head), implementing SELECTION_SPEC v1.3 (section 6 frozen at 0e716ec; v1.3 amends only the s5 band-validation tolerance). Post-processing only; run on NOTS as a
# read job (never on the PC).
# Usage: Rscript --vanilla select_read.R STAGE OUT_DIR MANIFESTS PREFIX [dry]
#   STAGE  "gate": s6.1 / s6.7 item 1 completeness and convergence for EVERY (arm, design, seed), comparators included; writes the extension
#                  manifest (failing seeds of failing designs, 2x sweeps, task suffix _x2) and the P1 manifest (s4: units where G3's share
#                  of lambda draws below ell_n is > 0). Reads NO performance metric (MSE, coverage, MCIW are not computed in this stage).
#          "full": requires the gate resolved (no un-extended failing seed, every required P1 unit run); adds the metrics (s5), the pooled-
#                  band validation, the P1 rows, s6.2-6.7 and the top-up manifest (s6.5).
#   MANIFESTS  comma-separated manifest CSVs (every row of the run: sel_b*, sel_n4000, P1, _x2 and top-up manifests).
#   PREFIX     output prefix; writes PREFIX_<stage>_*.csv and PREFIX_<stage>_decision.txt.
#   dry        optional: dry-read mode (pipeline test on a mini run): the design-count and seed-count requirements are relaxed.
# Arms: on S the manifest prior G5 is arm "G" (the comparator, Gamma(1, 5e-4)) and prior G is arm "G3" (secondary, P1's base); on VS prior G
# is arm "G" (Gamma(1, 1e-3)). Candidates: P1-P6. A design is baseline | n | tau | noise; ranking designs have noise Normal, veto designs not.
options(warn = 1, stringsAsFactors = FALSE)
args <- commandArgs(TRUE); stopifnot(length(args) %in% 4:5)
stage <- args[1]; out <- args[2]; mans <- strsplit(args[3], ",", fixed = TRUE)[[1]]; pre <- paste0(args[4], "_", stage)
dry <- length(args) == 5L && identical(args[5], "dry"); stopifnot(stage %in% c("gate", "full"), requireNamespace("coda", quietly = TRUE))
NCH <- 4L; ESS_MIN <- 400; RH_OK <- 1.01; RH_MAX <- 1.05; CANDS <- paste0("P", 1:6)
LIM_MSE <- 1.10; LIM_W <- 1.25; LIM_COV <- 0.90; VALIDATION_SEED <- 101L; TOL_COV <- 0.005; TOL_W <- 0.01
man <- do.call(rbind, lapply(mans, read.csv)); stopifnot(!anyDuplicated(man$task))
man$x2 <- grepl("_x2$", man$task); man$base_task <- sub("_x2$", "", man$task)
man$arm <- with(man, ifelse(baseline == "S" & prior == "G5", "G", ifelse(baseline == "S" & prior == "G", "G3", prior)))
stopifnot(!any(man$baseline == "VS" & man$prior == "G5"))
man$design <- with(man, paste(baseline, n, tau, noise, sep = "|")); man$unit <- with(man, paste(arm, design, data_seed, sep = "#"))
tag_of <- function(nz) ifelse(nz == "Normal", "", paste0("_", nz))

# ---- per-unit loading and diagnostics -------------------------------------------------------------------------------------------------------
rhat <- function(chs) { chs <- Filter(function(x) length(x) > 3L, chs); if (length(chs) < 2L) return(NA_real_)
  hs <- unlist(lapply(chs, function(x) { h <- length(x) %/% 2L; list(x[seq_len(h)], x[h + seq_len(h)]) }), recursive = FALSE)
  m <- min(lengths(hs)); hs <- lapply(hs, `[`, seq_len(m)); W <- mean(vapply(hs, var, 0)); B <- m * var(vapply(hs, mean, 0))
  if (!is.finite(W) || W == 0) return(NA_real_); sqrt(((m - 1) / m * W + B / m) / W) }
ess1 <- function(x) if (length(x) > 3L && var(x) > 0) as.numeric(coda::effectiveSize(x)) else 0   # constant indicator: no information -> 0
nz0 <- function(v) { v[!is.finite(v)] <- 0; v }
load_unit <- function(u) {                                   # the 4 chains of a unit; the _x2 set replaces the base set when complete
  rows <- man[man$unit == u, ]; use <- rows[!rows$x2, ]; ext <- rows[rows$x2, ]
  if (nrow(ext) == NCH && all(file.exists(file.path(out, paste0(ext$task, ".rds"))))) use <- ext
  fs <- file.path(out, paste0(use$task, ".rds")); rr <- lapply(fs[file.exists(fs)], readRDS)
  list(rows = use, rr = rr, extended = all(use$x2) && nrow(use) > 0L, n_expected = nrow(use)) }
diag_unit <- function(L) {                                   # gate quantities only: no MSE, coverage or MCIW here
  ok <- Filter(function(r) is.na(r$error) && !isTRUE(r$nonfinite), L$rr)
  d <- list(n_chains = length(ok), n_fail = length(L$rr) - length(ok), complete = length(ok) == NCH && L$n_expected == NCH,
            extended = L$extended, sigma_mode = if (length(ok)) ok[[1]]$sigma_mode else NA_character_)
  if (!length(ok)) return(c(d, list(rhat_max = NA, bulk_ess_min = 0, tail_ess_min = 0, share_below_ell = NA, share_below_1.5ell = NA,
                                    min_lambda_over_ell = NA, ess_ind_1.5ell = NA, ess_lambda = NA, runtime_s = NA, ess_per_s = NA)))
  g <- function(f) vapply(ok, function(r) as.numeric(r[[f]]), 0)
  rth <- vapply(seq_along(ok[[1]]$theta_idx), function(j) rhat(lapply(ok, function(r) r$theta_trace[, j])), 0)
  rh <- c(rhat(lapply(ok, `[[`, "U_post")), rhat(lapply(ok, `[[`, "loglik_post")), rhat(lapply(ok, function(r) log(r$lambda_post))),
          if (ok[[1]]$sigma_mode == "fixed") NA else rhat(lapply(ok, `[[`, "sigma_post")), rth)
  bulk <- min(sum(nz0(g("ess_U"))), sum(nz0(g("ess_lambda"))), sum(nz0(g("ess_loglik"))))
  tail <- min(vapply(seq_along(ok[[1]]$theta_idx), function(j) {      # pooled tail ESS (indicator of the pooled 2.5% / 97.5% tails), per coord
    q <- quantile(unlist(lapply(ok, function(r) r$theta_trace[, j])), c(.025, .975), names = FALSE)
    min(sum(vapply(ok, function(r) ess1(as.numeric(r$theta_trace[, j] <= q[1])), 0)),
        sum(vapply(ok, function(r) ess1(as.numeric(r$theta_trace[, j] >= q[2])), 0))) }, 0))
  # (theta_trace is thinned by 10, so this tail ESS is that of the thinned chain: conservative.)
  secs <- sum(g("seconds"))
  c(d, list(rhat_max = if (all(is.na(rh))) NA_real_ else max(rh, na.rm = TRUE), bulk_ess_min = bulk, tail_ess_min = tail,
    share_below_ell = max(g("share_below_ell")), share_below_1.5ell = mean(g("share_below_1.5ell")),
    min_lambda_over_ell = min(g("min_lambda_over_ell")), ess_ind_1.5ell = sum(nz0(g("ess_ind_1.5ell"))), ess_lambda = sum(nz0(g("ess_lambda"))),
    runtime_s = secs, ess_per_s = bulk / secs)) }
seed_ok <- function(D) with(D, complete & !is.na(rhat_max) & rhat_max <= RH_OK & bulk_ess_min >= ESS_MIN & tail_ess_min >= ESS_MIN)

# ---- gate (both stages) ------------------------------------------------------------------------------------------------------------------------
units <- unique(man$unit); cat(sprintf("select_read %s: %d manifest rows, %d units, %d designs%s\n", stage, nrow(man), length(units),
  length(unique(man$design)), if (dry) " [DRY-READ MODE]" else ""))
U <- list()
for (u in units) { L <- load_unit(u); D <- diag_unit(L); r1 <- L$rows[1, ]; rm(L)   # pass 1: gate quantities only (memory: one unit at a time)
  U[[u]] <- data.frame(unit = u, arm = r1$arm, prior = r1$prior, design = r1$design, baseline = r1$baseline, n = r1$n, tau = r1$tau,
    noise = r1$noise, seed = r1$data_seed, D, stringsAsFactors = FALSE) }
U <- do.call(rbind, U); rownames(U) <- NULL; U$seed_ok <- seed_ok(U)
gk <- unique(U[, c("arm", "design")])
G <- do.call(rbind, lapply(seq_len(nrow(gk)), function(i) { x <- U[U$arm == gk$arm[i] & U$design == gk$design[i], ]
  S <- nrow(x); allowed <- S %/% 8L
  pass <- all(x$complete) && all(x$bulk_ess_min >= ESS_MIN) && all(x$tail_ess_min >= ESS_MIN) && all(!is.na(x$rhat_max)) &&
    all(x$rhat_max <= RH_MAX) && sum(x$rhat_max > RH_OK) <= allowed
  bad <- x$seed[!x$seed_ok]
  data.frame(arm = gk$arm[i], design = gk$design[i], ranking = grepl("\\|Normal$", gk$design[i]), n_seeds = S, gate_pass = pass,
    failing_seeds = paste(bad, collapse = " "), all_failing_extended = all(x$extended[!x$seed_ok]),
    gate_final = if (pass) "pass" else if (all(x$extended[!x$seed_ok])) "FAIL" else "extend", stringsAsFactors = FALSE) }))
write.csv(U, paste0(pre, "_units.csv"), row.names = FALSE); write.csv(G, paste0(pre, "_gate.csv"), row.names = FALSE)
ext <- G[G$gate_final == "extend", ]
X <- do.call(rbind, lapply(seq_len(nrow(ext)), function(i) { x <- U[U$arm == ext$arm[i] & U$design == ext$design[i] & !U$seed_ok & !U$extended, ]
  r <- man[man$unit %in% x$unit & !man$x2, ]; r$task <- paste0(r$task, "_x2"); r$iter <- 2L * r$iter; r$burn <- 2L * r$burn; r }))
xcols <- c("task", "prior", "baseline", "n", "tau", "noise", "data_seed", "chain", "sigma_mode", "rough", "iter", "burn")
if (!is.null(X) && nrow(X)) write.csv(X[, xcols], paste0(pre, "_extend_manifest.csv"), row.names = FALSE, quote = FALSE)
# P1 manifest (s4): units where G3 (prior G: arm G3 on S, arm G on VS) has any chain with a lambda draw below ell_n
g3 <- U[U$prior == "G" & U$complete, ]; act <- g3[!is.na(g3$share_below_ell) & g3$share_below_ell > 0, ]
p1need <- if (nrow(act)) do.call(rbind, lapply(seq_len(nrow(act)), function(i) { a <- act[i, ]
  r <- man[man$unit == a$unit & !man$x2, ]; r$prior <- "P1"
  r$task <- sprintf("sel_P1_%s%s_n%d_t%s_s%d_ch%d", r$baseline, tag_of(r$noise), r$n, as.character(r$tau), r$data_seed, r$chain)
  r$iter <- 30000L; r$burn <- 10000L; r })) else NULL
p1have <- unique(man$unit[man$prior == "P1"])
if (!is.null(p1need)) { p1new <- p1need[!(sub("^G3#|^G#", "P1#", p1need$unit) %in% p1have), ]
  if (nrow(p1new)) write.csv(p1new[, xcols], paste0(pre, "_p1_manifest.csv"), row.names = FALSE, quote = FALSE) } else p1new <- NULL
cat(sprintf("gate: %d arm x design cells: %d pass, %d need extension (%d tasks), %d FAIL after extension; P1 units needed %d, to run %d\n",
  nrow(G), sum(G$gate_final == "pass"), sum(G$gate_final == "extend"), if (is.null(X)) 0L else nrow(X), sum(G$gate_final == "FAIL"),
  if (is.null(p1need)) 0L else nrow(p1need) / NCH, if (is.null(p1new)) 0L else nrow(p1new) / NCH))
if (stage == "gate") quit(status = 0L)

# ---- full stage: only with the gate resolved (s6.7 item 1: every extension decided before any metric is read) ------------------------------
halt <- function(msg) if (dry) warning("[dry-read] ", msg, " (continuing for the pipeline test only)") else stop(msg)
if (nrow(ext)) halt(paste0("gate unresolved: ", nrow(ext), " arm x design cells still need their extension; run the extension manifest first"))
if (!is.null(p1new) && nrow(p1new)) halt("P1 units pending: run the P1 manifest first")
if (!dry) { nd <- unique(man$design); stopifnot(sum(grepl("\\|Normal$", nd)) == 14L, sum(!grepl("\\|Normal$", nd)) == 4L) }
pooled_band <- function(QL, probs) {                         # equal-weight mixture of the chains' piecewise-linear CDFs, inverted by bisection
  P <- length(probs); n <- ncol(QL[[1]]); idx <- seq_len(n)
  Fmix <- function(x) { s <- numeric(n); out_any <- logical(n)
    for (Q in QL) { k <- colSums(Q <= rep(x, each = P)); lo <- pmax(k, 1L); hi <- pmin(k + 1L, P)
      ql <- Q[cbind(lo, idx)]; qh <- Q[cbind(hi, idx)]; f <- probs[lo]
      mid <- k >= 1L & k < P & qh > ql; f[mid] <- probs[lo[mid]] + (probs[hi[mid]] - probs[lo[mid]]) * (x[mid] - ql[mid]) / (qh[mid] - ql[mid])
      b <- k == 0L; if (any(b)) f[b] <- pmax(0, probs[1] - (probs[2] - probs[1]) * (Q[1, b] - x[b]) / pmax(Q[2, b] - Q[1, b], 1e-300))
      a <- k == P;  if (any(a)) f[a] <- pmin(1, probs[P] + (probs[P] - probs[P - 1]) * (x[a] - Q[P, a]) / pmax(Q[P, a] - Q[P - 1, a], 1e-300))
      s <- s + f; out_any <- out_any | b | a }
    list(F = s / length(QL), out = out_any) }
  solve <- function(target) { lo <- do.call(pmin, lapply(QL, function(Q) Q[1, ])); hi <- do.call(pmax, lapply(QL, function(Q) Q[P, ]))
    for (it in 1:45) { mid <- (lo + hi) / 2; f <- Fmix(mid)$F; up <- f < target; lo[up] <- mid[up]; hi[!up] <- mid[!up] }
    x <- (lo + hi) / 2; list(x = x, out = Fmix(x)$out) }
  L <- solve(.025); H <- solve(.975); list(lo = L$x, hi = H$x, n_outside = sum(L$out | H$out)) }
# Chain-stratified block bootstrap of the reference coverage (v1.3, Sol x3): blocks of consecutive thinned draws are resampled with replacement
# within each chain, the pooled N-draw reference band (type-7 quantiles) is rebuilt and its coverage recomputed at EVERY coordinate; BOOT_R
# replicates per block length, block lengths m/BOOT_FRAC (sensitivity); SE_ref = the LARGEST of the per-block-length SDs.
# Exact and fast by counting. Type-7: h = (N - 1) p + 1, j = floor(h), q = x(j) + (h - j)(x(j+1) - x(j)).
#   Lower, with c_le = #(x <= truth): c_le >= j+1 -> x(j+1) <= truth -> covered; c_le <= j-1 -> x(j) > truth -> not; c_le == j -> exact.
#   Upper, with c_lt = #(x < truth):  c_lt <= j-1 -> x(j) >= truth -> covered; c_lt >= j+1 -> x(j+1) < truth -> not; c_lt == j -> exact.
#   (Strict count for the upper endpoint, so ties of draws with the truth are handled exactly; Sol check 3.)
BOOT_R <- 200L; BOOT_FRAC <- c(40L, 20L, 10L)   # block lengths m/40, m/20, m/10 = 25, 50, 100 at the production m = 1,000 (spec s5)
cov_from_counts <- function(c_le, c_lt, X, truth, N) {       # X: the N x n resampled draws (only the boundary columns are touched)
  hl <- (N - 1) * .025 + 1; jl <- floor(hl); hu <- (N - 1) * .975 + 1; ju <- floor(hu)
  os <- function(v, j) { k <- c(j, min(j + 1, N)); sort(v, partial = k)[k] }
  lo_ok <- c_le >= jl + 1; up_ok <- c_lt <= ju - 1
  for (j in which(c_le == jl)) { s <- os(X[, j], jl); lo_ok[j] <- truth[j] >= s[1] + (hl - jl) * (s[2] - s[1]) }
  for (j in which(c_lt == ju)) { s <- os(X[, j], ju); up_ok[j] <- truth[j] <= s[1] + (hu - ju) * (s[2] - s[1]) }
  mean(lo_ok & up_ok) }
boot_cov_se <- function(dl, truth, cv_direct) {
  K <- length(dl); m <- nrow(dl[[1]]); all <- do.call(rbind, dl); N <- nrow(all); tt <- rep(truth, each = N)
  ile <- all <= tt; ilt <- all < tt; rm(tt)
  stopifnot(abs(cov_from_counts(colSums(ile), colSums(ilt), all, truth, N) - cv_direct) < 1e-12)   # counting identity = direct coverage
  jl <- floor((N - 1) * .025 + 1); ju <- floor((N - 1) * .975 + 1)
  BLS <- m %/% BOOT_FRAC; if (!dry) stopifnot(identical(BLS, c(25L, 50L, 100L)))
  sds <- vapply(BLS, function(bl) { nb <- m %/% bl; stopifnot(nb >= 5L, m %% bl == 0L)
    bsum <- function(ind) do.call(rbind, lapply(seq_len(K), function(k) t(vapply(seq_len(nb), function(b)
      colSums(ind[(k - 1L) * m + (b - 1L) * bl + seq_len(bl), , drop = FALSE]), numeric(ncol(all))))))
    Cle <- bsum(ile); Clt <- bsum(ilt)
    sd(vapply(seq_len(BOOT_R), function(r) {
      sel <- unlist(lapply(seq_len(K), function(k) (k - 1L) * nb + sample.int(nb, nb, replace = TRUE)))
      c_le <- colSums(Cle[sel, , drop = FALSE]); c_lt <- colSums(Clt[sel, , drop = FALSE]); need <- which(c_le == jl | c_lt == ju)
      X <- if (length(need)) { idx <- unlist(lapply(sel, function(s) { k <- (s - 1L) %/% nb; b <- (s - 1L) %% nb; k * m + b * bl + seq_len(bl) }))
        Z <- matrix(NA_real_, N, ncol(all)); Z[, need] <- all[idx, need, drop = FALSE]; Z } else NULL
      cov_from_counts(c_le, c_lt, X, truth, N) }, 0)) }, 0)
  c(se = max(sds), setNames(sds, c("sd_bl25", "sd_bl50", "sd_bl100"))) }   # named by the production block lengths
seed_of <- function(s) { v <- utf8ToInt(s); as.integer(sum(as.numeric(v) * (seq_along(v) * 7919 + 104729)) %% 2147483646) + 1L }   # stable keyed seed
M <- list(); VAL <- list()
# pass 2 (gate resolved): the metrics, one unit at a time
VAL_EXPECTED <- unique(man$unit[man$data_seed == VALIDATION_SEED])   # every validation-seed unit must yield a validation row (Sol check 3)
for (u in units) { L <- load_unit(u); ok <- Filter(function(r) is.na(r$error) && !isTRUE(r$nonfinite), L$rr); if (length(ok) != NCH) next
  truth <- ok[[1]]$truth; est <- Reduce(`+`, lapply(ok, `[[`, "est")) / NCH
  pb <- pooled_band(lapply(ok, `[[`, "qgrid"), ok[[1]]$qgrid_probs)
  M[[u]] <- data.frame(unit = u, mse = mean((est - truth)^2), coverage = mean(truth >= pb$lo & truth <= pb$hi), mciw = mean(pb$hi - pb$lo),
    band_outside_grid = pb$n_outside, coverage_chainavg = mean(vapply(ok, `[[`, 0, "coverage")), width_chainavg = mean(vapply(ok, `[[`, 0, "band_width")))
  if (as.integer(ok[[1]]$task$data_seed) == VALIDATION_SEED && all(vapply(ok, function(r) !is.null(r$draws_val), NA))) {
    th <- do.call(rbind, lapply(ok, `[[`, "draws_val")); bv <- apply(th, 2L, quantile, probs = c(.025, .975), names = FALSE, type = 7L)
    cv <- mean(truth >= bv[1, ] & truth <= bv[2, ]); wv <- mean(bv[2, ] - bv[1, ])
    # v1.3 tolerance (HQ 12-04; Sol): max(TOL_COV, 3 SE_ref), SE_ref = SD of the reference coverage under a chain-stratified block bootstrap
    set.seed(seed_of(u))
    bs <- boot_cov_se(lapply(ok, `[[`, "draws_val"), truth, cv); se_ref <- bs[["se"]]; tol_cov <- max(TOL_COV, 3 * se_ref)
    # thinning stability (NOT mixing bias: same chains, same duration; mixing is the s6.1 gate's job): the 4,000-draw reference against the
    # 16,000-draw one (thinned by 5), required on every validation cell with n <= LONG_REF_MAX_N
    need_long <- ok[[1]]$task$n <= 500L; cl <- NA_real_
    if (all(vapply(ok, function(r) !is.null(r$draws_val_long), NA))) {
      tl <- do.call(rbind, lapply(ok, `[[`, "draws_val_long")); bl <- apply(tl, 2L, quantile, probs = c(.025, .975), names = FALSE, type = 7L)
      cl <- mean(truth >= bl[1, ] & truth <= bl[2, ]); rm(tl) }
    VAL[[u]] <- data.frame(unit = u, coverage_grid = M[[u]]$coverage, coverage_draws = cv, se_ref = se_ref, sd_bl25 = bs[["sd_bl25"]],
      sd_bl50 = bs[["sd_bl50"]], sd_bl100 = bs[["sd_bl100"]], tol_cov = tol_cov, mciw_grid = M[[u]]$mciw, mciw_draws = wv,
      pass = abs(M[[u]]$coverage - cv) <= tol_cov && abs(M[[u]]$mciw - wv) / wv <= TOL_W,
      long_required = need_long, coverage_long = cl,
      thinning_ok = if (need_long) is.finite(cl) && abs(cv - cl) <= tol_cov else TRUE) } }
M <- do.call(rbind, M); U <- merge(U, M, by = "unit", all.x = TRUE)
VAL <- if (length(VAL)) do.call(rbind, VAL) else data.frame(unit = character(), pass = logical()); write.csv(VAL, paste0(pre, "_validation.csv"), row.names = FALSE)
val_missing <- setdiff(VAL_EXPECTED, VAL$unit)                     # incomplete chains or absent draws_val: the validation is not done
if (length(val_missing)) cat(sprintf("validation: %d expected cell(s) without a validation row: %s\n", length(val_missing), paste(head(val_missing, 10), collapse = ", ")))
val_ok <- nrow(VAL) > 0L && !length(val_missing) && all(VAL$pass) && all(VAL$thinning_ok)
# P1 rows (s4): P1 units that were not run are filled from G3 (same design and seed) and labelled "G3 proxy; no observed activity"
P1 <- list(); U$p1_proxy <- FALSE
for (k in unique(U$design[U$prior == "G"])) for (s in unique(U$seed[U$design == k & U$prior == "G"])) {
  g3u <- U[U$prior == "G" & U$design == k & U$seed == s, ]; if (nrow(g3u) != 1L) next
  p1u <- U[U$arm == "P1" & U$design == k & U$seed == s, ]
  bound <- if (is.finite(g3u$ess_ind_1.5ell) && g3u$ess_ind_1.5ell > 0) 3 / g3u$ess_ind_1.5ell else 3 / g3u$ess_lambda
  row <- data.frame(design = k, seed = s, p1_status = if (nrow(p1u)) "run" else "G3 proxy; no observed activity",
    g3_share_below_ell = g3u$share_below_ell, g3_share_below_1.5ell = g3u$share_below_1.5ell,
    g3_min_lambda_over_ell = g3u$min_lambda_over_ell, excluded_mass_ub95 = bound, cond_check_max_abs_z = NA_real_)
  if (nrow(p1u)) {                                            # cheap check: P1's posterior mean vs G3's draws conditioned on lambda >= ell_n
    Lg <- load_unit(g3u$unit); Lp <- load_unit(p1u$unit)
    cm <- t(vapply(Lg$rr, function(r) { keep <- r$lambda_post[seq.int(1L, length(r$lambda_post), by = 10L)] >= r$ell
      keep <- keep[seq_len(nrow(r$theta_trace))]; if (sum(keep) < 2L) rep(NA_real_, ncol(r$theta_trace)) else colMeans(r$theta_trace[keep, , drop = FALSE]) }, numeric(41)))
    pm <- t(vapply(Lp$rr, function(r) r$est[r$theta_idx], numeric(41)))
    z <- (colMeans(pm) - colMeans(cm, na.rm = TRUE)) / sqrt(apply(pm, 2, var) / nrow(pm) + apply(cm, 2, var, na.rm = TRUE) / colSums(!is.na(cm)))
    row$cond_check_max_abs_z <- max(abs(z), na.rm = TRUE) }
  else { pu <- g3u; pu$arm <- "P1"; pu$prior <- "P1"; pu$unit <- sub("^(G3|G)#", "P1#", pu$unit); pu$p1_proxy <- TRUE; U <- rbind(U, pu) }
  P1[[paste(k, s)]] <- row }
P1 <- if (length(P1)) do.call(rbind, P1) else NULL; if (!is.null(P1)) write.csv(P1, paste0(pre, "_p1.csv"), row.names = FALSE)
# proxy P1 units inherit G3's gate status: add their gate rows
for (k in unique(U$design[U$arm == "P1"])) if (!any(G$arm == "P1" & G$design == k)) {
  g3g <- G[G$design == k & G$arm == (if (startsWith(k, "S|")) "G3" else "G"), ]; if (nrow(g3g)) { g3g$arm <- "P1"; G <- rbind(G, g3g) } }
write.csv(U, paste0(pre, "_units.csv"), row.names = FALSE)

# ---- per arm x design: paired comparisons with G (s5, s6.2) ------------------------------------------------------------------------------------
tci <- function(v) { v <- v[is.finite(v)]; m <- mean(v); if (length(v) < 2L) return(c(m, NA, NA)); h <- qt(.975, length(v) - 1L) * sd(v) / sqrt(length(v)); c(m, m - h, m + h) }
gpass <- function(a, k) { x <- G$gate_pass[G$arm == a & G$design == k]; length(x) == 1L && x }
designs <- unique(U$design); arms <- setdiff(unique(U$arm), character())
DA <- do.call(rbind, lapply(designs, function(k) do.call(rbind, lapply(intersect(arms, unique(U$arm[U$design == k])), function(a) {
  x <- U[U$arm == a & U$design == k, ]; g <- U[U$arm == "G" & U$design == k, ]; m <- merge(x, g, by = "seed", suffixes = c("", ".G"))
  lm <- tci(log(m$mse / m$mse.G)); lw <- tci(log(m$mciw / m$mciw.G)); cc <- tci(x$coverage)
  data.frame(arm = a, design = k, ranking = grepl("\\|Normal$", k), n_seeds = nrow(x), gate_pass = gpass(a, k), G_gate_pass = gpass("G", k),
    p1_proxy_seeds = sum(x$p1_proxy), mse_ratio_gm = exp(lm[1]), mse_ratio_lo = exp(lm[2]), mse_ratio_hi = exp(lm[3]),
    mciw_ratio_gm = exp(lw[1]), mciw_ratio_lo = exp(lw[2]), mciw_ratio_hi = exp(lw[3]), coverage = cc[1], coverage_lo = cc[2], coverage_hi = cc[3],
    coverage_chainavg = mean(x$coverage_chainavg), band_outside_grid = sum(x$band_outside_grid), mse = mean(x$mse), mciw = mean(x$mciw),
    rhat_max = max(x$rhat_max), bulk_ess_min = min(x$bulk_ess_min), tail_ess_min = min(x$tail_ess_min), ess_per_s = mean(x$ess_per_s),
    runtime_s_per_chain = sum(x$runtime_s) / (NCH * nrow(x)), lambda_share_below_ell = mean(x$share_below_ell), sigma_mode = x$sigma_mode[1],
    improves_on_G = exp(lm[3]) < 1,
    harm_ok = is.finite(exp(lm[3])) && exp(lm[3]) <= LIM_MSE && exp(lw[1]) <= LIM_W && cc[1] >= LIM_COV, stringsAsFactors = FALSE) }))))
write.csv(DA, paste0(pre, "_designs.csv"), row.names = FALSE)

# ---- s6.2-6.7 ---------------------------------------------------------------------------------------------------------------------------------
log_lines <- character(); say <- function(...) { s <- sprintf(...); log_lines <<- c(log_lines, s); cat(s, "\n") }
rk <- DA[DA$ranking, ]; vt <- DA[!DA$ranking, ]; rdes <- unique(rk$design); vdes <- unique(vt$design)
G_bad_rank <- rdes[!vapply(rdes, function(k) gpass("G", k), NA)]; G_bad_veto <- vdes[!vapply(vdes, function(k) gpass("G", k), NA)]
cand <- intersect(CANDS, unique(rk$arm))
A <- do.call(rbind, lapply(cand, function(a) { x <- rk[rk$arm == a, ]
  data.frame(arm = a, n_designs = nrow(x), gate_all = nrow(x) == length(rdes) && all(x$gate_pass), harm_all = nrow(x) == length(rdes) && all(x$harm_ok),
    tri_mse = exp(mean(log(x$mse_ratio_gm))), tri_mciw = exp(mean(log(x$mciw_ratio_gm))), tri_shortfall = max(pmax(0, .95 - x$coverage)),
    designs_improving_on_G = sum(x$improves_on_G), ess_per_s_gm = exp(mean(log(x$ess_per_s))), fallback_sigma_fixed = any(x$sigma_mode == "fixed"),
    stringsAsFactors = FALSE) }))
A$admissible <- A$gate_all & A$harm_all
dominated <- function(i, S) any(vapply(S, function(j) j != i && A$tri_mse[j] <= A$tri_mse[i] && A$tri_mciw[j] <= A$tri_mciw[i] &&
  A$tri_shortfall[j] <= A$tri_shortfall[i] && (A$tri_mse[j] < A$tri_mse[i] || A$tri_mciw[j] < A$tri_mciw[i] || A$tri_shortfall[j] < A$tri_shortfall[i]), NA))
adm <- which(A$admissible); A$front <- FALSE; A$front[adm[!vapply(adm, dominated, NA, S = adm)]] <- TRUE
recommend <- function(S) {                                   # s6.4 on the arm set S (indices into A); returns an index or NA
  if (!length(S)) return(NA_integer_); o <- S[order(A$tri_mse[S], -A$ess_per_s_gm[S], A$arm[S])]; as <- o[1]
  q <- S[A$tri_mse[S] <= 1.05 * A$tri_mse[as] & A$tri_mciw[S] <= 0.90 * A$tri_mciw[as]]
  if (length(q)) q[order(A$tri_mciw[q], -A$ess_per_s_gm[q], A$arm[q])][1] else as }
# veto (s6.7 items 3, 7)
A$veto <- NA_character_
for (i in which(A$front)) { a <- A$arm[i]
  if (A$fallback_sigma_fixed[i]) { A$veto[i] <- "veto not evaluable (fixed-sigma fallback), pending HQ ruling"; next }
  x <- vt[vt$arm == a, ]; why <- character()
  for (k in vdes) { y <- x[x$design == k, ]
    if (!nrow(y)) why <- c(why, paste(k, "missing")) else if (!y$gate_pass) why <- c(why, paste(k, "gate")) else if (!y$harm_ok)
      why <- c(why, sprintf("%s harm (MSE hi %.3f, MCIW %.3f, cov %.3f)", k, y$mse_ratio_hi, y$mciw_ratio_gm, y$coverage)) }
  A$veto[i] <- if (length(why)) paste("VETOED:", paste(why, collapse = "; ")) else "pass" }
Fv <- which(A$front & A$veto %in% "pass")
say("SELECTION_SPEC v1.3 decision (%s)%s", format(Sys.time(), "%Y-%m-%d %H:%M"), if (dry) " [DRY-READ: not a selection result]" else "")
say("ranking designs %d, veto designs %d; comparator G gate failures: ranking %s; veto %s", length(rdes), length(vdes),
  if (length(G_bad_rank)) paste(G_bad_rank, collapse = ", ") else "none", if (length(G_bad_veto)) paste(G_bad_veto, collapse = ", ") else "none")
say("band validation (seed %d): %d cells, %s", VALIDATION_SEED, nrow(VAL), if (val_ok) "all within tolerance" else "FAILED or absent: coverage from thinned draws on the validation seed only; selection waits for HQ")
for (i in seq_len(nrow(A))) say("  %-3s admissible %-5s front %-5s triple (MSE %.3f, MCIW %.3f, shortfall %.3f) designs improving on G %d/%d ESS/s %.3g veto: %s",
  A$arm[i], A$admissible[i], A$front[i], A$tri_mse[i], A$tri_mciw[i], A$tri_shortfall[i], A$designs_improving_on_G[i], A$n_designs[i], A$ess_per_s_gm[i],
  if (is.na(A$veto[i])) "-" else A$veto[i])
rG <- recommend(which(A$front)); rF <- recommend(Fv)
say("Gaussian-only recommendation (s6.4 on F): %s", if (is.na(rG)) "none" else A$arm[rG])
outcome <- if (length(G_bad_rank)) "BLOCKED: G unevaluable in a ranking design; HQ rules" else if (!val_ok) "WAITS FOR HQ: band validation" else
  if (!any(A$admissible)) "no acceptable winner (no admissible arm)" else if (length(G_bad_veto)) "no full-scope recommendation: G unevaluable in a veto design" else
  if (is.na(rF)) "no acceptable winner on the full scope (F_v empty)" else paste("RECOMMENDED:", A$arm[rF])
say("OUTCOME: %s", outcome)
# finalists and top-up (s6.5), within F_v
if (!is.na(rF)) { R <- A$arm[rF]; others <- setdiff(Fv, rF); others <- others[order(A$tri_mse[others])]; fin <- R; topd <- character()
  for (i in others) { if (length(fin) >= 3L) break; a <- A$arm[i]; cover1 <- character()
    for (k in rdes) { x <- U[U$arm == a & U$design == k, ]; y <- U[U$arm == R & U$design == k, ]; m <- merge(x, y, by = "seed", suffixes = c("", ".R"))
      ci <- tci(log(m$mse / m$mse.R)); if (is.finite(ci[2]) && ci[2] <= 0 && ci[3] >= 0) cover1 <- c(cover1, k) }
    if (length(cover1) >= 4L) { fin <- c(fin, a); topd <- union(topd, cover1) } }
  say("finalists: %s; top-up designs: %s", paste(fin, collapse = ", "), if (length(topd)) paste(topd, collapse = ", ") else "none")
  if (length(fin) > 1L && length(topd)) {
    tu <- man[!man$x2 & man$design %in% topd & man$data_seed == min(man$data_seed) & (man$arm %in% c(setdiff(fin, "P1"), "G") |
      (("P1" %in% fin) & man$arm == "G3")), ]
    tu <- do.call(rbind, lapply(109:116, function(s) { r <- tu; r$data_seed <- s; r$task <- sub("_s[0-9]+_ch", sprintf("_s%d_ch", s), r$task); r }))
    write.csv(tu[, xcols], paste0(pre, "_topup_manifest.csv"), row.names = FALSE, quote = FALSE)
    say("top-up manifest: %d tasks (seeds 109-116; P1 rows come from the next gate stage)", nrow(tu)) } }
write.csv(A, paste0(pre, "_arms.csv"), row.names = FALSE); writeLines(log_lines, paste0(pre, "_decision.txt"))
