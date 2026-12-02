# E-21 adviser "fable": per-call timing of the pieces (single core).  Usage: Rscript timing.R
# States: the final (theta, z, lambda, sigma) of saved fits, so the ADMM early exit sees a realistic problem.
source("/home/fb31/bqtf-wt-e21/engineering/E21_Hier_Lambda/advisers/fable/fable_lib.R")
fb_load_line(); fb_load()
Rcpp::sourceCpp(file.path(WT, "engineering/E21_Hier_Lambda/advisers/fable/prox_fable_qr.cpp"), env = globalenv(), cacheDir = file.path(tempdir(), "fable_cpp"))
dir <- file.path(WT, "engineering/E21_Hier_Lambda/advisers/fable/out"); cst <- ald_const(0.5)
tm <- function(expr, reps) { e <- substitute(expr); f <- parent.frame(); t0 <- proc.time()[["elapsed"]]; for (i in seq_len(reps)) eval(e, f); 1e3 * (proc.time()[["elapsed"]] - t0) / reps }
one <- function(tag, reps = 300L) {
  f <- file.path(dir, paste0(tag, ".rds")); if (!file.exists(f)) return(invisible())
  r <- readRDS(f); n <- r$n; th <- r$final$theta; z <- r$final$z; sg <- r$final$sigma; lam <- r$final$lambda; y <- r$y
  a <- 1 / (cst$t2 * sg * z); rr <- y - cst$psi * z; delta <- r$delta_final; gamma <- delta / 2
  mv <- function(fun, cc) { rho <- if (is.null(admm_rho)) 0.1 * (mean(a) + cc) / gamma else admm_rho
    fun(th, a, rr, lam, gamma, a, cc, 2L, rho, admm_iter, admm_tol, rnorm(n), delta) }
  c_cap <- min(kappa_metric * lam^2 / 2, 1e8); c_unc <- kappa_metric * lam^2 / 2; cc <- if (is.finite(r$cap)) c_cap else c_unc
  md <- fb_modes(n, 2L, 40L); Q <- md$U[, 1:3]
  t_b <- if (is.finite(r$cap)) tm(mv(pmala_move, cc), reps) else NA
  t_q <- tm(mv(pmala_move_qr, cc), reps)
  t_l <- tm(line_sweep_c(th, y, 0.5, sg, lam, 2L, md$U, md$W), reps)
  t_l3 <- tm(line_sweep_c(th, y, 0.5, sg, lam, 2L, md$U[, 1:3], md$W[, 1:3]), reps)
  t_n <- tm(null_gibbs_step_branch(th, a, rr, Q), reps)
  cat(sprintf("%-22s n %4d | lambda %.2e delta %.2e c %.2e | pmala_move branch %6.2f ms | square-root kernel %6.2f ms | line scan q = 40: %6.2f ms (%.3f ms per draw) | line scan, 3 null directions: %5.2f ms | Candidate 1: %5.3f ms | whole sweep in the fit: %.1f ms\n",
              tag, n, lam, delta, cc, t_b, t_q, t_l, t_l / 40, t_l3, t_n, 1e3 * r$seconds / r$sweeps))
}
set.seed(1)
for (tag in c("base_fixed", "base_hier", "st_uncap_hier", "st_uncap_line40_hier", "st_rec_fixed", "e10_base_c1", "st_e10_rec_c1")) one(tag)
