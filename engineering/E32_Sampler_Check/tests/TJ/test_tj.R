# =============================================================================
# E32 T-J tests for the old joint sampler J (REVIEW_J.md section 5; ED order 12-07). Written by T1 (Opus 5.5).
# Usage:  Rscript --vanilla test_tj.R SNAP VARIANT ARM OUTDIR [ITER]
#   SNAP    = folder with head/method/{joint,individual} (J at HEAD) and pub/method/{joint,individual} (J-pub = git show 7beb5d2:...)
#   VARIANT = head (T-J1) | pub (T-J2)
#   ARM     = ref | adaptT | adaptF | wrongA | wrongB | wrongC | time | tj3
#   ITER    = gibbs_iter (chain arms; default 150000)
#
# ---- PRE-REGISTERED DESIGN AND GATES (written 12-07 before any T-J run; not changed after seeing sampler output) -------------------
# Data and target (E30 test b2's design, floor removed): set.seed(13); y = cumsum(rnorm(8, 0, .3)); n = 8, k = 0, J = 2,
#   tau = (0.3, 0.6); lambda_j ~ Gamma(a0 = 1, rate b = 160 * 8^-1 = 20) (E30's bT; NO floor), p(theta_j | lambda_j) propto
#   lambda_j^m exp(-lambda_j ||D theta_j||_1) (prior_scale "none", m = n - k - 1); sigma_j ~ IG(5, 2) learned, one per level;
#   ALD(0, sigma_j, tau_j) likelihood; theta_1 <= theta_2 coordinatewise.
# Reference: E30's own machinery (ref_level / ref_joint, evaluated from engineering/E30_Joint/tests/test_e30.R itself, not retyped)
#   with ell = 0 and sigma learned: ref_joint(c(0.3, 0.6), ell = 0, sig_fixed = NULL, Nkeep = 2e5, seed = 3001). E lambda_j by
#   Rao-Blackwell A / (b + S), A = a0 + m.
# J settings: J's own Settings (metric "curv", kappa 3, c_metric 1e4, admm_iter 150, gamma_warm 1e4, warm 200 sweeps, K 1,
#   delta_init 0.2, adapt target 0.5, gain 1, kappa 0.6, bounds [1e-8, 100], box_ctrl), asis TRUE; HEAD: asis_q "poly"
#   (J-pub's ASIS is the null-space form, i.e. the same subspace); lambda_init NULL (= m); a0 = 1, b0 = 20, a_sigma = 5, b_sigma = 2;
#   gibbs_iter ITER (150,000 unless the cost rule below cuts it), gibbs_burn 5,000, every sweep kept; chain seed 4101 (all arms).
#   Arms: adaptT = adapt TRUE, adapt_all TRUE (published); adaptF = adapt TRUE, adapt_all FALSE (delta frozen after burn-in).
# Cost rule (fixed now, depends on cost only): a 2,000-sweep timing run (ARM time) gives s/sweep; ITER = min(150000, the largest
#   multiple of 10,000 whose projected chain time is <= 12 min; PC budget: 1 process, stop 15:00). The same ITER is used for every arm of a variant.
# Statistics (39; as E30 b2's compare()): per level j, theta_i means (8) and squared deviations about the reference mean (8),
#   E S_j (S = ||D theta_j||_1), E lambda_j (RB reference), E sigma_j; and P(min_i(theta_2 - theta_1) < g0), g0 = reference median.
#   z = |chain - ref| / sqrt(se_chain^2 + var_ref / N_ref), se_chain = max(batch-means se (50 batches), sd / sqrt(ESS)), ESS by
#   coda's effectiveSize formula (AR spectral density at 0), as in test_e30.R.
# GATES
#   Correct arms (adaptT, adaptF), each variant: max |z| < 4.                                                PASS = max |z| < 4
#   WRONG controls (in-memory text copies of J; the file is not changed), run on the adaptT arm:
#     wrongA  the box omitted in the interweaving step (asis_box_step gets -Inf / Inf bounds)
#     wrongB  level 2's lower bound taken from the PREVIOUS sweep's level 1
#     wrongC  the coefficient of eta in asis_box_step's log density set to a0 + 1
#     DETECTED = max |z| > 8, or (wrongA only) the run is stopped by J's own ordering check (that stop is J's guard; reported as such).
#     PASS = detected. WRONG controls run on HEAD (T-J1); on J-pub (T-J2) only if time is left (the reference and statistics are shared).
#   Kernel loader (reviewer R4): load_box_cpp() must return "sourceCpp" (not the mingw fallback); asserted, else the run stops.
# T-J3 (ARM tj3; kernel identity, both variants' compiled kernels): 1,000 calls of pmala_box_move at n = 500, k = 2, VS Normal data
#   (simulate_data seed 1), sampler-like states: tau in {0.75, 0.95}, sigma 0.3, z ~ Exp(mean sigma) clipped [1e-8, 1e4],
#   a = 1/(t2 sigma z), lambda in {100, 500, 2000, 1e4}, metric curv kappa 3 (cap 1e8 as in J), delta in {0.02, 0.1, 0.5}, box +-Inf.
#   Gate (healthy states): |q_fwd / delta - xi'xi| <= 1e-6 xi'xi in every call.  WRONG: the norm recomputed by mnorm2 with c replaced
#   by 1.01 c must violate the same bound in every call. Reported, not gated: the same identity with sigma inflated 100x and 1e4x.
# =============================================================================
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) >= 4L)
snap <- normalizePath(args[1], mustWork = TRUE); variant <- args[2]; arm <- args[3]; out <- args[4]
ITER <- if (length(args) >= 5L) as.integer(args[5]) else 150000L
stopifnot(variant %in% c("head", "pub"), arm %in% c("ref", "adaptT", "adaptF", "wrongA", "wrongB", "wrongC", "time", "tj3"))
dir.create(out, showWarnings = FALSE, recursive = TRUE)
here <- dirname(normalizePath(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE))))
repo <- normalizePath(file.path(here, "..", "..", "..", ".."), mustWork = TRUE)
jdir <- file.path(snap, variant, "method", "joint"); jfile <- file.path(jdir, "Joint_Sampler_PMALA_Augmented.R")
cat(sprintf("[%s] host=%s T-J variant=%s arm=%s ITER=%d\n", format(Sys.time(), "%Y-%m-%dT%H:%M:%S%z"), Sys.info()[["nodename"]], variant, arm, ITER))
cat("sha256", system2("sha256sum", shQuote(c(jfile, file.path(jdir, "prox_box_metric.cpp"), file.path(snap, variant, "method", "individual", "prox_admm_metric.cpp"),
    file.path(repo, "engineering", "E30_Joint", "tests", "test_e30.R"))), stdout = TRUE), sep = "\n")
RNGkind("Mersenne-Twister", "Inversion", "Rejection")
lQ <- function(s, x) pgamma(x, s, lower.tail = FALSE, log.p = TRUE)
effectiveSize <- function(v) { v <- as.numeric(v); if (var(v) == 0) return(0); a <- ar(v, aic = TRUE); length(v) * var(v) / (a$var.pred / (1 - sum(a$ar))^2) }
bm_se <- function(v, nb = 50) { b <- floor(length(v) / nb); sd(colMeans(matrix(v[1:(b * nb)], b, nb))) / sqrt(nb) }
ch_se <- function(v) { if (length(unique(v)) < 2L) return(0); max(bm_se(v), sd(v) / sqrt(max(1, as.numeric(effectiveSize(v))))) }

# ---- load J (definitions up to "# ---- Main"), with the WRONG text substitution if any ----------------------------------------------
txt <- paste(readLines(jfile), collapse = "\n"); main_at <- regexpr("\n# ---- Main", txt, fixed = TRUE); stopifnot(main_at > 0); txt <- substr(txt, 1L, main_at)
subst <- function(txt, old, new) { k <- gregexpr(old, txt, fixed = TRUE)[[1]]; stopifnot(sum(k > 0) == 1L)
  cat("  WRONG substitution:\n    -", gsub("\n", "\\n", old, fixed = TRUE), "\n    +", gsub("\n", "\\n", new, fixed = TRUE), "\n"); sub(old, new, txt, fixed = TRUE) }
if (arm == "wrongA") txt <- if (variant == "head")
  subst(txt, "else asis_box_step(th, lam, a_, r_, a0, b0, Pit, order, lower, upper)", "else asis_box_step(th, lam, a_, r_, a0, b0, Pit, order, rep(-Inf, n), rep(Inf, n))") else
  subst(txt, "else asis_box_step(th, lam, a_, r_, a0, b0, Q, lower, upper)", "else asis_box_step(th, lam, a_, r_, a0, b0, Q, rep(-Inf, n), rep(Inf, n))")
if (arm == "wrongB") txt <- subst(txt, "lower <- if (j > 1L) theta[, j - 1L] else rep(-Inf, n)",
  "if (j == 1L) theta_prev <- theta; lower <- if (j > 1L) theta_prev[, j - 1L] else rep(-Inf, n)")
if (arm == "wrongC") txt <- if (variant == "head")
  subst(txt, "(a0 + q_jac - k - 1) * eta - b0 * lam - sum(abs(lam * Dp + lambda * Dv)) - sum(a * (th - r)^2) / 2\n", "(a0 + 1) * eta - b0 * lam - sum(abs(lam * Dp + lambda * Dv)) - sum(a * (th - r)^2) / 2\n") else
  subst(txt, "a0 * eta - b0 * lam - sum(a * (th - r)^2) / 2\n", "(a0 + 1) * eta - b0 * lam - sum(a * (th - r)^2) / 2\n")
t_all <- proc.time()[["elapsed"]]
old <- setwd(jdir); eval(parse(text = txt), envir = globalenv())
options(rcpp.cache.dir = tempdir()); ldr <- load_box_cpp(); setwd(old)
cat("kernel loader returned:", ldr, "\n"); stopifnot(identical(ldr, "sourceCpp"))              # reviewer R4: not the fallback build
cat(sprintf("load + compile %.1f s\n", proc.time()[["elapsed"]] - t_all))

# ---- T-J3 ---------------------------------------------------------------------------------------------------------------------------
# AMENDMENT 1 (12-07 12:45, after the first T-J3 runs crashed before any gate: the kernel stopped one call with "banded Cholesky (metric P):
#   matrix not positive definite", and the harness did not catch per-call errors). Harness fix only, no gate change: each call is wrapped in
#   tryCatch; an error is recorded with its state (err = 1, rel = NA). For the healthy states an error counts as a violation of the identity
#   (the conservative reading: the call did not return a valid q_fwd), so the gate cannot pass with errors. Errors are listed by state.
if (arm == "tj3") {
  dat <- simulate_data(1, 500L, c(0.75, 0.95), "VS", "Normal"); nn <- 500L; ord <- 2L; set.seed(3003)
  res <- data.frame()
  for (sinf in c(1, 100, 1e4)) for (rep_ in seq_len(1000L / 24L + 1L)) for (tau_ in c(0.75, 0.95)) for (lam_ in c(100, 500, 2000, 1e4)) for (delta_ in c(0.02, 0.1, 0.5)) {
    if (sinf == 1 && nrow(res[res$sinf == 1, , drop = FALSE]) >= 1000L) next
    if (sinf > 1 && rep_ > 1L) next                                                  # inflated states: 24 calls each (reported only)
    cst <- ald_const(tau_); sg <- 0.3 * sinf; zz <- pmin(pmax(rexp(nn, 1 / sg), 1e-8), 1e4); a_ <- 1 / (cst$t2 * sg * zz); r_ <- dat$y - cst$psi * zz
    gam_ <- delta_ / 2; M <- metric_dc("curv", a_, lam_, 0, 3); pen_ <- box_penalties(a_, M$d, M$c, gam_); xi <- rnorm(nn); th0 <- r_
    mv <- tryCatch(pmala_box_move(th0, a_, r_, lam_, gam_, M$d, M$c, ord, pen_$rho, pen_$zeta, 150L, 0, xi, delta_, rep(-Inf, nn), rep(Inf, nn), box_ctrl),
                   error = function(e) conditionMessage(e))
    xx <- sum(xi^2)
    if (is.character(mv)) { rel <- NA_real_; relw <- NA_real_; err <- 1L; msg <- mv } else {
      qw <- tryCatch(mnorm2(mv$prop - mv$p, M$d, 1.01 * M$c, ord), error = function(e) NA_real_)
      rel <- abs(mv$q_fwd / delta_ - xx) / xx; relw <- abs(qw / delta_ - xx) / xx; err <- 0L; msg <- "" }
    res <- rbind(res, data.frame(sinf = sinf, tau = tau_, lambda = lam_, delta = delta_, c = M$c, min_a = min(a_), max_z = max(zz),
      err = err, msg = msg, rel = rel, rel_wrong = relw))
  }
  h <- res[res$sinf == 1, ]; ok1 <- all(h$err == 0L) && all(h$rel <= 1e-6); ok2 <- all(h$err == 0L) && all(h$rel_wrong > 1e-6)
  cat(sprintf("T-J3 healthy: %d calls | errors %d | max rel |q_fwd/delta - xi'xi| / xi'xi = %.2e | gate <= 1e-6 in every call (errors count as violations): %s\n",
              nrow(h), sum(h$err), suppressWarnings(max(h$rel, na.rm = TRUE)), ok1))
  cat(sprintf("T-J3 WRONG (c -> 1.01 c): min rel = %.2e | violated in every call: %s\n", suppressWarnings(min(h$rel_wrong, na.rm = TRUE)), ok2))
  for (s in c(100, 1e4)) { r <- res[res$sinf == s, ]; cat(sprintf("T-J3 reported, sigma x %g: %d calls | errors %d | max rel %.2e | median rel %.2e | min a %.1e\n", s, nrow(r), sum(r$err),
    suppressWarnings(max(r$rel, na.rm = TRUE)), median(r$rel, na.rm = TRUE), min(r$min_a))) }
  if (any(res$err == 1L)) { cat("T-J3 calls that stopped with an error (by state):\n")
    print(aggregate(err ~ sinf + tau + lambda + delta, res[res$err == 1L, ], sum), row.names = FALSE); cat("  message:", unique(res$msg[res$err == 1L]), "\n")
    print(aggregate(cbind(min_a, max_z, c) ~ sinf + lambda, res[res$err == 1L, ], min), digits = 3, row.names = FALSE) }
  print(aggregate(rel ~ sinf + lambda, res[res$err == 0L, ], max), digits = 3)
  write.csv(res, file.path(out, sprintf("tj3_%s.csv", variant)), row.names = FALSE)
  cat(if (ok1 && ok2) "T-J3 GATE PASS\n" else "T-J3 GATE FAIL\n"); quit(status = if (ok1 && ok2) 0L else 1L)
}

# ---- reference (E30's machinery, evaluated from test_e30.R) ----------------------------------------------------------------------------
ex <- parse(file.path(repo, "engineering", "E30_Joint", "tests", "test_e30.R"), keep.source = FALSE)
blk <- Filter(function(e) is.call(e) && identical(e[[1L]], quote(`if`)) && identical(deparse(e[[2L]]), 'sec %in% c("b2", "b3", "c", "c2")'), as.list(ex))
stopifnot(length(blk) == 1L); eval(blk[[1L]][[3L]], envir = globalenv())          # defines yT, nT, kT, mT, a0T, bT, AT, Sfun, ref_joint, rb_lambda ...
stopifnot(nT == 8L, kT == 0L, a0T == 1, bT == 20); taus <- c(0.3, 0.6)
ref_file <- file.path(out, "ref_tj.rds")
if (arm == "ref" || !file.exists(ref_file)) {
  t0 <- proc.time()[["elapsed"]]; ref <- ref_joint(taus, 0, NULL, 2e5, 3001)
  ref$theta <- lapply(ref$theta, function(M) M[1:2e5, , drop = FALSE]); ref$sigma <- lapply(ref$sigma, function(v) v[1:2e5])
  saveRDS(ref, ref_file); cat(sprintf("reference: P(ordered) %.4f | single-level acceptance %s | N 2e5 | %.0f s\n", ref$p_order, paste(sprintf("%.3f", ref$acc_rate), collapse = "/"), proc.time()[["elapsed"]] - t0))
  if (arm == "ref") quit(status = 0L)
}
ref <- readRDS(ref_file); cat("reference sha256:", system2("sha256sum", shQuote(ref_file), stdout = TRUE), "\n")

# ---- chain --------------------------------------------------------------------------------------------------------------------------
iter <- if (arm == "time") 2000L else ITER; burn <- if (arm == "time") 1000L else 5000L
adapt_all_arm <- arm != "adaptF"
set.seed(4101); t0 <- proc.time()[["elapsed"]]
extra <- if (variant == "head") list(asis_q = "poly") else list()
fit <- tryCatch(do.call(gibbs_joint_pmala, c(list(yT, taus, kT, a0 = 1, b0 = bT, a_sigma = 5, b_sigma = 2, gibbs_iter = iter, gibbs_burn = burn,
  delta_init = delta_init, lambda_init = NULL, adapt_target = adapt_target, adapt_gain = adapt_gain, adapt_kappa = adapt_kappa, delta_bounds = delta_bounds,
  metric = metric, c_fixed = c_metric, rho = admm_rho, iters = admm_iter, mh = TRUE, adapt = TRUE, warm = warm_sweeps, gamma_warm = gamma_warm,
  kappa = kappa_metric, adapt_all = adapt_all_arm, K = 1L, asis = TRUE, tol = admm_tol, zeta_scale = zeta_scale, ctrl = box_ctrl, verbose = FALSE), extra)),
  error = function(e) e)
secs <- proc.time()[["elapsed"]] - t0
if (inherits(fit, "error")) {
  msg <- conditionMessage(fit); cat("CHAIN STOPPED:", msg, sprintf("(%.0f s)\n", secs))
  det <- arm == "wrongA" && grepl("ordering violated", msg, fixed = TRUE)
  cat(sprintf("T-J %s %s: %s\n", variant, arm, if (det) "WRONG DETECTED by J's ordering stop -> PASS" else "ERROR (no gate result)"))
  quit(status = if (det) 0L else 2L)
}
cat(sprintf("chain: %d sweeps in %.0f s (%.4f s/sweep) | acc_post %s | outside_post %s | delta_final %s | asis moved %s\n", iter, secs, secs / iter,
  paste(sprintf("%.3f", fit$acc_post), collapse = "/"), paste(sprintf("%.3f", fit$outside_post), collapse = "/"),
  paste(sprintf("%.3g", fit$delta_final), collapse = "/"), paste(sprintf("%.3f", fit$asis_moved_post), collapse = "/")))
if (arm == "time") {
  ps <- secs / iter; it_ok <- min(150000L, 10000L * floor(12 * 60 / ps / 10000))
  cat(sprintf("TIMING: %.5f s/sweep -> ITER by the cost rule = %d (projected %.1f min)\n", ps, it_ok, it_ok * ps / 60)); quit(status = 0L)
}
post <- (burn + 1L):iter; zs <- c()
# Reported, NOT gated (HQ addendum 12-07, reviewer R2): do sigma spikes occur in this toy setting? sigma_j quantiles and max / median;
# lambda_j range and the metric's c = kappa lambda^2 / 2 (kappa 3) relative to the typical a scale 1/(t2 sigma E z) = 1/(t2 sigma^2).
for (j in 1:2) { sj <- fit$sigma[post, j]; lj <- fit$lambda[post, j]; cs_ <- ald_const(taus[j])
  cat(sprintf("sigma spikes? L%d sigma q(.5/.99/.999/max) %.3f/%.3f/%.3f/%.3f | max/median %.1f | lambda max %.3g | max c = 1.5 lambda^2 = %.3g vs min over sweeps of 1/(t2 sigma^2) = %.3g\n",
    j, median(sj), quantile(sj, .99), quantile(sj, .999), max(sj), max(sj) / median(sj), max(lj), 1.5 * max(lj)^2, min(1 / (cs_$t2 * sj^2)))) }
add <- function(nm, chain_v, r) zs[nm] <<- abs(mean(chain_v) - mean(r)) / sqrt(ch_se(chain_v)^2 + var(r) / length(r))
for (j in 1:2) {
  TH <- fit$theta[, , j]; RT <- ref$theta[[j]]; Sr <- Sfun(RT); Sc <- Sfun(TH)
  for (i in seq_len(nT)) { add(sprintf("L%d mean th%d", j, i), TH[, i], RT[, i]); cm <- mean(RT[, i]); add(sprintf("L%d sq th%d", j, i), (TH[, i] - cm)^2, (RT[, i] - cm)^2) }
  add(sprintf("L%d S", j), Sc, Sr); add(sprintf("L%d lambda", j), fit$lambda[post, j], AT / (bT + Sr)); add(sprintf("L%d sigma", j), fit$sigma[post, j], ref$sigma[[j]])
}
rg <- apply(ref$theta[[2]] - ref$theta[[1]], 1, min); g0 <- median(rg); gc <- apply(fit$theta[, , 2] - fit$theta[, , 1], 1, min)
add("P(gap12 < g0)", as.numeric(gc < g0), as.numeric(rg < g0))
cat(sprintf("chain P(min gap < 0) = %.5f (reference 0 by construction)\n", mean(gc < 0)))
top <- sort(zs, decreasing = TRUE)[1:6]; cat("largest |z|:", paste(sprintf("%s %.2f", names(top), top), collapse = " | "), "\n")
wrong <- grepl("^wrong", arm); mz <- max(zs); pass <- if (wrong) mz > 8 else mz < 4
write.csv(data.frame(stat = names(zs), z = as.numeric(zs)), file.path(out, sprintf("z_%s_%s.csv", variant, arm)), row.names = FALSE)
cat(sprintf("T-J %s %s: max |z| = %.2f over %d statistics | gate %s | %s\n", variant, arm, mz, length(zs), if (wrong) "> 8 (WRONG detected)" else "< 4", if (pass) "PASS" else "FAIL"))
quit(status = if (pass) 0L else 1L)
