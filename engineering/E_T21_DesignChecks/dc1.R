# E-T21-DC1 (Felipe via CD R02 / HQ, 2026-12-03): sanity display, NOT a proof. On the paper's VS and S baselines with Gaussian
# noise, tau = 0.5 (PROTOTYPE1_SPEC §3), checks
#   (1) V* = n^(r-1) ||D^(r) theta*||_1 bounded in n (r = k + 1; primary k = 2, side table k = 1, 3), cross-checked with paper tab:ass:tv;
#   (2) (T): the realised average check loss at the truth, Q*/n = (1/n) sum rho_tau(y_i - theta*_i) / sigma0, by n over M fresh noise draws.
# Run on NOTS as a 1-CPU Slurm job.  Usage: Rscript --vanilla dc1.R GEN_SOURCE OUT_DIR [M]
#   GEN_SOURCE = the October interior package's sampler source holding simulate_data (the paper's generator), read only.
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) >= 2L)
gen_src <- normalizePath(args[1], mustWork = TRUE); out <- args[2]; M <- if (length(args) >= 3L) as.integer(args[3]) else 1000L
dir.create(out, showWarnings = FALSE, recursive = TRUE)
defs <- parse(gen_src, keep.source = FALSE)
gen <- Filter(function(e) is.call(e) && identical(e[[1L]], quote(`<-`)) && identical(e[[2L]], quote(simulate_data)), as.list(defs))
stopifnot(length(gen) == 1L); genv <- new.env(parent = globalenv()); eval(gen[[1L]], genv); simulate_data <- genv$simulate_data
tau <- 0.5; rho <- function(u) u * (tau - (u < 0))
SIG0 <- 0.15             # primary fixed working scale (the E-21 fixed-sigma arms DET / V-a' used 0.15); T21's sigma0 is ONE fixed scalar
n_grid <- c(250L, 500L, 1000L, 2000L, 4000L, 8000L, 16000L)
n_grid_v <- c(n_grid, 64000L, 256000L)                  # V* is deterministic and cheap: extend the grid
sink(file.path(out, "dc1_tables.md"), split = TRUE)
cat(sprintf("E-T21-DC1 run: %s, host %s, M = %d\n\n", format(Sys.time(), "%Y-%m-%d %H:%M %Z"), Sys.info()[["nodename"]], M))

# ---- (1) V* -------------------------------------------------------------------------------------------------------------------
Vstar <- function(theta, k) { r <- k + 1L; n <- length(theta); n^(r - 1) * sum(abs(diff(theta, differences = r))) }
cat("## (1) V* = n^(r-1) ||D^(r) theta*||_1 (theta* = the true tau = 0.5 quantile curve from simulate_data; deterministic)\n\n")
cat("| n | VS, k=2 | S, k=2 | VS, k=1 | S, k=1 | VS, k=3 | S, k=3 |\n|---|---|---|---|---|---|---|\n")
V <- list()
for (n in n_grid_v) {
  tv <- sapply(c("VS", "S"), function(b) simulate_data(seed = 1L, n = n, tau = tau, baseline_id = b, noise_id = "Normal")$truth)
  row <- c(VS2 = Vstar(tv[, "VS"], 2L), S2 = Vstar(tv[, "S"], 2L), VS1 = Vstar(tv[, "VS"], 1L), S1 = Vstar(tv[, "S"], 1L),
           VS3 = Vstar(tv[, "VS"], 3L), S3 = Vstar(tv[, "S"], 3L))
  V[[as.character(n)]] <- row
  cat(sprintf("| %d | %.1f | %.2f | %.3f | %.3f | %.0f | %.1f |\n", n, row["VS2"], row["S2"], row["VS1"], row["S1"], row["VS3"], row["S3"]))
}
Vm <- do.call(rbind, V)
# limits: integral of |(f)^(r)(u)| du (Gaussian noise: q_tau = 0 at tau = 0.5, so theta* = baseline)
fVS <- function(u) 2 + sin(4 * u - 2) + 2 * exp(-30 * (4 * u - 2)^2); fS <- function(u) sin(2 * pi * u)
dnum <- function(f, r, u, h = 1e-3) { co <- choose(r, 0:r) * (-1)^(r - 0:r); sapply(u, function(x) sum(co * f(x + (0:r - r / 2) * h)) / h^r) }
uu <- seq(0.0005, 0.9995, length.out = 20000)
lim <- c(VS2 = mean(abs(dnum(fVS, 3, uu))), S2 = mean(abs(dnum(fS, 3, uu))), VS1 = mean(abs(dnum(fVS, 2, uu))), S1 = mean(abs(dnum(fS, 2, uu))),
         VS3 = mean(abs(dnum(fVS, 4, uu, 5e-3))), S3 = mean(abs(dnum(fS, 4, uu, 5e-3))))
cat(sprintf("| limit (integral of |f^(r)|, numerical) | %.1f | %.2f | %.3f | %.3f | %.0f | %.1f |\n\n", lim["VS2"], lim["S2"], lim["VS1"], lim["S1"], lim["VS3"], lim["S3"]))
cat(sprintf("Cross-check with paper tab:ass:tv (k = 2, Gaussian): VS 7275.6 (n=500), 7282.8 (n=16000); S 156.4, 157.9.\n"))
cat(sprintf("This run, k = 2:                                     VS %.1f (n=500), %.1f (n=16000); S %.1f, %.1f.\n\n",
            V[["500"]]["VS2"], V[["16000"]]["VS2"], V[["500"]]["S2"], V[["16000"]]["S2"]))

# ---- (2) (T): Q*/n ------------------------------------------------------------------------------------------------------------
cat("## (2) (T): realised average check loss at the truth, Q*/n = (1/n) sum rho_tau(y_i - theta*_i) / sigma0\n\n")
cat("Note: y - theta* = noise - q_tau(u) does not involve the baseline, so the VS and S rows coincide up to the noise draws.\n")
cat(sprintf("Gaussian noise sd s(u) = (1 + u^2)/4; E rho_0.5(eps) = 0.5 sqrt(2/pi) s(u). Primary scale sigma0 = %.2f; raw = sigma0 1.\n\n", SIG0))
lim_raw <- 0.5 * sqrt(2 / pi) * (1 + 1 / 3) / 4
cat(sprintf("Analytic limit E[Q*/n]: raw %.5f, at sigma0 = %.2f: %.4f\n\n", lim_raw, SIG0, lim_raw / SIG0))
Hs_raw <- c(0.135, 0.14, 0.15); Hs <- Hs_raw / SIG0
cat(sprintf("| baseline | n | exact E (raw) | mean (raw) | sd (raw) | q95 (raw) | q99 (raw) | max (raw) | mean (sigma0) | q99 (sigma0) | %s |\n",
            paste(sprintf("P(Q*/n > %.3f) [= %.3f raw]", Hs, Hs_raw), collapse = " | ")))
cat(paste0("|", paste(rep("---", 10 + length(Hs)), collapse = "|"), "|\n"))
QS <- list()
for (b in c("VS", "S")) for (n in n_grid) {
  q <- vapply(seq_len(M), function(s) { d <- simulate_data(seed = 100000L + s, n = n, tau = tau, baseline_id = b, noise_id = "Normal")
                                        mean(rho(d$y - d$truth)) }, 0)
  ex <- mean(0.5 * sqrt(2 / pi) * (1 + (seq_len(n) / n)^2) / 4)
  QS[[paste(b, n)]] <- q
  cat(sprintf("| %s | %d | %.5f | %.5f | %.5f | %.5f | %.5f | %.5f | %.4f | %.4f | %s |\n", b, n, ex, mean(q), sd(q),
              quantile(q, .95), quantile(q, .99), max(q), mean(q) / SIG0, quantile(q, .99) / SIG0,
              paste(sprintf("%.3f", vapply(Hs_raw, function(h) mean(q > h), 0)), collapse = " | ")))
}
cat("\nThe empirical exceedance probabilities t_n = P(Q*/n > H) fall to 0 as n grows, for every H above the limit (sanity display of (T)).\n")
sink()

# ---- plots (rendered here, on NOTS) ---------------------------------------------------------------------------------------------
pdf(file.path(out, "dc1_plots.pdf"), width = 10, height = 4.5)
op <- par(mfrow = c(1, 2), mar = c(4.2, 4.5, 2.5, 1))
nv <- as.numeric(rownames(Vm))
plot(nv, Vm[, "VS2"] / lim["VS2"], log = "x", type = "b", pch = 19, ylim = range(c(Vm[, c("VS2", "S2")] / lim[c("VS2", "S2")][col(Vm[, c("VS2", "S2")])], 0.98, 1.02)),
     xlab = "n", ylab = "V* / limit", main = "V* (k = 2) relative to its limit")
lines(nv, Vm[, "S2"] / lim["S2"], type = "b", pch = 17, col = 2); abline(h = 1, lty = 3)
legend("topright", c(sprintf("VS (limit %.0f)", lim["VS2"]), sprintf("S (limit %.1f)", lim["S2"])), pch = c(19, 17), col = 1:2, bty = "n")
qs <- t(sapply(n_grid, function(n) quantile(QS[[paste("VS", n)]], c(.01, .5, .95, .99, 1)) / SIG0))
matplot(n_grid, qs, log = "x", type = "b", pch = 1:5, lty = 1, col = 1:5, xlab = "n", ylab = expression(Q^"*" / n ~ "(units of " * sigma[0] * ")"),
        main = sprintf("(T): quantiles of Q*/n, VS, sigma0 = %.2f, M = %d", SIG0, M))
abline(h = lim_raw / SIG0, lty = 3); legend("topright", c("q01", "median", "q95", "q99", "max", "limit"), col = c(1:5, 1), lty = c(rep(1, 5), 3), pch = c(1:5, NA), bty = "n")
par(op); dev.off()
saveRDS(list(V = Vm, lim = lim, QS = QS, SIG0 = SIG0, M = M), file.path(out, "dc1_results.rds"))
cat("DC1 done\n")
