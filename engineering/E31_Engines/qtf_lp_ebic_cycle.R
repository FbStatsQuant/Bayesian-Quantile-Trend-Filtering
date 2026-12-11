# Quantile trend filtering of Brantley, Guinness and Chi (2020, AOAS), one quantile level:
#   minimise_theta  rho_tau(y - theta) + lambda ||D^(k+1) theta||_1                      (their eq. 1)
# with lambda chosen by their extended BIC (Sec. 3.2, p. 594):
#   eBIC = 2 rho_tau(y - theta_hat) / sigma + nu log n + 2 gamma log choose(P, nu),
#   sigma = (1 - |1 - 2 tau|) / 2, gamma = 1, P = n - k - 1, nu = #{nonzero entries of D theta_hat}.
# For n = 500 the problem is solved exactly, as their own simulation code does
# (detrendr::get_trend_BIC, called by detrendify/Code/Sim_detrendr.R): the windowed ADMM of their
# Algorithm 1 targets very long series, and Sec. 2.3.1 advises as few windows as the budget allows.
# LP in the detrendr::get_model form: x = (u+, u-, eta+, eta-) >= 0, D(u+ - u-) + (eta+ - eta-) = D y,
# cost tau 1'u+ + (1 - tau) 1'u- + lambda 1'(eta+ + eta-), theta = y - (u+ - u-).
# Solver: PIQP (interior point). detrendr's free LP backends were rejected after a local check:
# GLPK returned non-optimal status or slightly suboptimal points at large lambda, and lpSolve failed often.

# ---- E31 cycle additions (the rest of this file is the pinned qtf_lp_ebic.R, line for line, except the marked discard block) ----
# Effective eBIC settings for a task of size n (HQ final spec, P7b): cfg$admm with df_tol = df_tol_base (df_tol_n_ref / n)^2 when
# df_tol_scaled (a knot jump scales like n^-2), else df_tol_base. The lambda grid is the task's: cfg$admm$lambda_log_grid_by_n[[n]] (HQ O17/E34;
# n = 500 exp(0..12), n >= 1000 exp(1..13)), exponentiated here into p$lambda_grid; a config with the older single field lambda_log_grid still works.
# The earlier package behaviour (grid exp(-6..10) in 0.25 steps, df_tol 1e-6 at every n) is recoverable from the config fields.
admm_effective_params <- function(cfg, n) {
  p <- cfg$admm
  p$df_tol <- if (isTRUE(p$df_tol_scaled)) p$df_tol_base * (p$df_tol_n_ref / n)^2 else p$df_tol_base
  if (!is.null(p$lambda_log_grid_by_n)) {
    g <- p$lambda_log_grid_by_n[[as.character(n)]]
    if (is.null(g)) stop("no ADMM lambda grid for n = ", n, " in cfg$admm$lambda_log_grid_by_n")
    p$lambda_log_grid <- g
  }
  p$lambda_grid <- exp(p$lambda_log_grid)
  p
}
# ---- end of the E31 addition ----

qtf_D <- function(n, order) {
  d <- order + 1L; m <- n - d
  Matrix::sparseMatrix(i = rep(seq_len(m), d + 1L), j = unlist(lapply(0:d, function(j) seq_len(m) + j)),
                       x = rep((-1)^(d:0) * choose(d, 0:d), each = m), dims = c(m, n))
}

qtf_lp_solve <- function(y, tau, lambda, D, A, b, tol, max_iter, scale_cost = FALSE) {   # scale_cost: E42 rescue (default FALSE = pinned call)
  n <- length(y); m <- nrow(D); N <- 2L * n + 2L * m
  st <- list(verbose = FALSE, eps_abs = tol, eps_rel = tol,
             eps_duality_gap_abs = tol, eps_duality_gap_rel = tol, max_iter = max_iter)
  if (isTRUE(scale_cost)) st$preconditioner_scale_cost <- TRUE
  mdl <- piqp::piqp(P = Matrix::Diagonal(N, 0), c = c(rep(tau, n), rep(1 - tau, n), rep(lambda, 2L * m)),
                    A = A, b = b, x_l = rep(0, N),
                    settings = st,
                    backend = "sparse")
  f <- solve(mdl)
  x <- f$x
  list(status = f$info$status_desc, iterations = f$info$iter,
       theta = if (length(x) == N && all(is.finite(x))) y - (x[seq_len(n)] - x[n + seq_len(n)]) else NULL)
}

qtf_ebic_path <- function(y, tau, order, p) {
  n <- length(y); D <- qtf_D(n, order); m <- nrow(D)
  A <- cbind(D, -D, Matrix::Diagonal(m), -Matrix::Diagonal(m)); b <- as.numeric(D %*% y)
  sig <- (1 - abs(1 - 2 * tau)) / 2
  # E42 (engineering/E42_n4000_confirm/ADMM_FIX_RULE.md): two switches, both absent/FALSE in the pinned config = the pinned behaviour:
  #   p$rescue_scale_cost  R1: a point failing both production attempts gets a third, PIQP preconditioner_scale_cost = TRUE (E33 variant iii);
  #   p$grid_extend        R2: while the eBIC pick is the highest solved point with df > 0, add log lambda + 0.5 (cap grid_extend_max_log;
  #                        A2: stop after A2_MAX_FAILED_EXT = 2 consecutive failed extension points, stop = "ext_failed");
  #                        while it is the lowest solved point, add log lambda - 0.5 (cap grid_extend_min_log).
  rescue <- isTRUE(p$rescue_scale_cost)
  solve_point <- function(lam) {
    s <- qtf_lp_solve(y, tau, lam, D, A, b, p$piqp_tol, p$piqp_max_iter); retried <- FALSE; it_total <- s$iterations
    if (s$status != "solved" || is.null(s$theta)) {
      s <- qtf_lp_solve(y, tau, lam, D, A, b, p$piqp_tol, p$piqp_retry_max_iter); retried <- TRUE; it_total <- it_total + s$iterations
    }
    rescued <- FALSE
    if (rescue && (s$status != "solved" || is.null(s$theta))) {
      s <- qtf_lp_solve(y, tau, lam, D, A, b, p$piqp_tol, p$piqp_rescue_max_iter, scale_cost = TRUE); rescued <- TRUE
      it_total <- it_total + s$iterations
    }
    ok <- s$status == "solved" && !is.null(s$theta)
    if (!ok) { row <- data.frame(lambda = lam, status = s$status, retried = retried, iterations = s$iterations, iterations_total = it_total,
                                 check_loss = NA_real_, objective = NA_real_, df = NA_integer_, ebic = NA_real_)
               if (rescue) row$rescued <- rescued
               return(list(row = row, theta = NULL)) }
    r <- y - s$theta; loss <- sum(r * (tau - (r < 0))); dth <- as.numeric(D %*% s$theta)
    df <- sum(abs(dth) > p$df_tol)
    row <- data.frame(lambda = lam, status = s$status, retried = retried, iterations = s$iterations, iterations_total = it_total,
                      check_loss = loss, objective = loss + lam * sum(abs(dth)), df = df,
                      ebic = 2 * loss / sig + log(n) * df + 2 * p$ebic_gamma * lchoose(m, df))
    if (rescue) row$rescued <- rescued
    list(row = row, theta = s$theta)
  }
  sp <- lapply(p$lambda_grid, solve_point)
  grid_ext <- NULL
  if (isTRUE(p$grid_extend)) {
    up <- 0L; dn <- 0L; why <- "interior"; step <- 0.5
    A2_MAX_FAILED_EXT <- 2L   # Amendment A2 (ADMM_FIX_RULE.md, HQ 12-11): stop after this many consecutive failed extension points
    streak <- 0L
    repeat {
      if (up + dn > 0L) streak <- if (sp[[length(sp)]]$row$status == "solved") 0L else streak + 1L
      if (streak >= A2_MAX_FAILED_EXT) { why <- "ext_failed"; break }
      pt <- do.call(rbind, lapply(sp, `[[`, "row")); sv <- which(pt$status == "solved")
      if (!length(sv)) { why <- "none_solved"; break }
      k <- sv[which.min(pt$ebic[sv])]; lam_sv <- pt$lambda[sv]
      if (pt$lambda[k] == max(lam_sv)) {
        if (pt$df[k] == 0L) { why <- "df0"; break }
        nl <- log(max(pt$lambda)) + step
        if (nl > p$grid_extend_max_log + 1e-9) { why <- "cap_top"; break }
        sp[[length(sp) + 1L]] <- solve_point(exp(nl)); up <- up + 1L; next
      }
      if (pt$lambda[k] == min(lam_sv)) {
        nl <- log(min(pt$lambda)) - step
        if (nl < p$grid_extend_min_log - 1e-9) { why <- "cap_bottom"; break }
        sp[[length(sp) + 1L]] <- solve_point(exp(nl)); dn <- dn + 1L; next
      }
      break
    }
    grid_ext <- list(steps_up = up, steps_down = dn, stop = why)
  }
  ord <- order(vapply(sp, function(z) z$row$lambda, 0))                       # pinned grid is increasing: identity unless extended downward
  fits <- lapply(sp[ord], `[[`, "theta")
  path <- do.call(rbind, lapply(sp[ord], `[[`, "row"))
  solved <- which(path$status == "solved")
  # ---- E31 discard block (HQ 12-04 (c), the paper: "a replication is discarded when any candidate on the grid fails to converge").
  # Off (p$discard_on_failure not TRUE): the pinned behaviour below, unchanged. On: a failed grid point after the retry discards the fit.
  if (isTRUE(p$discard_on_failure) && any(path$status != "solved"))
    return(list(discarded = TRUE, path = path, n_failed = sum(path$status != "solved"), n_retried = sum(path$retried),
                piqp_version = as.character(utils::packageVersion("piqp"))))
  # ---- end of the discard block ----
  if (!length(solved)) stop("PIQP failed at every lambda")
  sel <- solved[which.min(path$ebic[solved])]
  # E31 additions (pilot checks, HQ P7b / adviser memo): df of the selected fit, whether the pick is at the top of the grid with
  # df > 0 (then HQ may shift the grid to its fallback), and df at tol/4, tol, 4 tol for the selected lambda (the three should agree).
  dth_sel <- abs(as.numeric(D %*% fits[[sel]]))
  # HQ O17/E34 (no run-time discard): margin = the E33-diagnosis bracket margin. For each failed grid point, take the nearest converged point
  # on each side; margin = min over failed points of min(their eBIC) - eBIC of the pick (0 if a failed point is next to the pick; Inf if a
  # failed point has no converged neighbour on either side; NA if no point failed). paper_discard = any point failed (the paper's rule).
  failed <- which(path$status != "solved")
  margin <- if (!length(failed)) NA_real_ else min(vapply(failed, function(k) {
    lo <- solved[solved < k]; hi <- solved[solved > k]
    min(c(if (length(lo)) path$ebic[max(lo)], if (length(hi)) path$ebic[min(hi)], Inf))
  }, numeric(1))) - path$ebic[sel]
  e42 <- if (rescue || !is.null(grid_ext)) list(                               # E42 fields, only when a switch is on (R3 of ADMM_FIX_RULE.md)
    n_rescued = if (rescue) sum(path$rescued & path$status == "solved") else NA_integer_, grid_ext = grid_ext,
    boundary_fix = (sel == max(solved) && path$df[sel] > 0) || sel == min(solved),
    failed_adjacent_to_pick = any(abs(failed - sel) == 1L)) else NULL                     # HQ 12-11: residual failure next to the pick
  c(list(est = fits[[sel]], n_failed_points = length(failed), paper_discard = length(failed) > 0L,
       margin = margin, margin_lt2 = isTRUE(margin < 2), margin_lt10 = isTRUE(margin < 10),
       pick_converged = list(k = sel, lambda = path$lambda[sel], log_lambda = log(path$lambda[sel]), df = path$df[sel], ebic = path$ebic[sel]), path = path, selected = sel, lambda = path$lambda[sel],
       boundary = sel %in% c(1L, nrow(path)), n_failed = sum(path$status != "solved"),
       n_retried = sum(path$retried), piqp_version = as.character(utils::packageVersion("piqp")),
       df_selected = path$df[sel], at_grid_top = sel == nrow(path), at_grid_top_df_pos = sel == nrow(path) && path$df[sel] > 0,
       df_tol_sensitivity = c(quarter = sum(dth_sel > p$df_tol / 4), tol = sum(dth_sel > p$df_tol), four = sum(dth_sel > 4 * p$df_tol))), e42)
}
