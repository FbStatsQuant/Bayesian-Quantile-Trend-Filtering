// E30 (12-06): box kernels of the floored joint sampler (engineering/E30_Joint/DESIGN_SPEC.md §3.1-3.2).
//
// This file #includes the joint box kernel method/joint/prox_box_metric.cpp, which #includes the H01 unbounded kernel
// prox_admm_metric.cpp (sha256 ce4cf22c...). Nothing in either file is changed; this file only adds:
//
// pmala_box_move_sqrt(): the P-MALA move of level j restricted to the box [lower, upper], with the UNCAPPED metric
//   P = diag(d) + c D'D in square-root form (band_sqrt_factor, as pmala_move_sqrt).
//   Map T_B(x): the unbounded ADMM on the square-root factored system (exactly pmala_move_sqrt's forward map); if its output lies in the
//   box it is the constrained minimiser (convexity) and is used as is; otherwise the interior-point solver of prox_box_metric.cpp
//   (box_ipm, warm-started from the unbounded output), clipped to the box. T_B is a deterministic function of (x, state); the clip acts
//   on the proposal MEAN only, never on the chain state (HQ R5, ED 12-06). The reverse map T_B(theta*) is computed by the SAME rule,
//   box, (a, r, d, c, gamma, rho) and factor; its only warm start is its own unbounded output (no forward solver state is reused).
//   Proposal theta* = T_B(theta) + sqrt(delta) L^{-T} xi with P = L L'. theta* outside the box: outside = TRUE, the reverse map is
//   skipped (the caller rejects). Both Hastings norms use the SAME factor L: q = ||L'v||^2 (Astra risk iv).
//   With lower = -Inf and upper = +Inf every operation is that of pmala_move_sqrt, so the output is bitwise the same.
//
// line_sweep_box_c(): the collapsed exact line draws (line_core, H01) restricted to the box. For each fixed direction u, in order, the
//   t-interval [lo, hi] = {t : lower <= theta + t u <= upper} is computed from the trend left by the PRECEDING direction (Astra item 2):
//   u_i > 0 bounds t by (lower_i - theta_i)/u_i below and (upper_i - theta_i)/u_i above, u_i < 0 the reverse, u_i = 0 not at all;
//   infinite bounds give one-sided or no constraints. A feasible trend gives lo <= 0 <= hi exactly (IEEE signs), so hi < lo is an
//   ERROR (stop; Astra condition 3); hi == lo (a singleton): t = 0, the exact draw from the point mass (counted).
//   Otherwise t ~ line_core(..., lo, hi). If theta + t u leaves the box by rounding, t = 0 for that direction (reject, never clip;
//   counted in n_round). With all bounds infinite the arithmetic is that of line_sweep_c, so the output is bitwise the same.
//   Test hooks (never in a run): wrong = 1 passes line_core's hook (prior slope drop lambda |w|); ignore_box = 1 draws on (-Inf, Inf).
//
// line_draw_box_c(): one boxed line draw (test wrapper for the 1-d quadrature checks).
//
// Compile with -I<folder of prox_box_metric.cpp> -I<folder of prox_admm_metric.cpp>.
#include "prox_box_metric.cpp"

// ---- E32 kernel review R1 (12-07): the interior-point stage of T_B with its OWN Newton factorisation ----------------------------------
// box_ipm of prox_box_metric.cpp factorises every Newton system with band_chol_ridge, which ALWAYS adds a ridge 1e-12 max(diag) before the
// first attempt (prox_admm_metric.cpp:83-88). With the uncapped metric max(diag) ~ c/gamma, so the ridge swamps the curvature a + d/gamma in
// the null space of D and the Newton steps drift at lambda >~ 3e6 (the returned map is 2-8 data units off; the move is then rejected).
// band_chol_retry_e30 tries the PLAIN banded Cholesky first and adds the ridge (1e-12 max(diag), x100 up to six times) only if it fails:
// the retry the paper's safeguard (iii) describes. box_ipm_e30 is a verbatim copy of box_ipm with that one call changed. K and B are frozen.
// Still a deterministic function of its input, so the MH ratio stays exact; only the accuracy of the map (and so the acceptance) changes.
static void band_chol_retry_e30(Band& A, const char* what) {
  Band A0 = A;
  if (band_chol_try(A)) return;                                            // plain factorisation first
  double dmax = 0; for (int i = 0; i < A.n; ++i) dmax = std::max(dmax, A0.B[0][i]);
  double eps = 1e-12;
  for (int k = 0; k < 6; ++k) { A = A0; for (int i = 0; i < A.n; ++i) A.B[0][i] += eps * dmax; if (band_chol_try(A)) return; eps *= 100; }
  stop("banded Cholesky (%s): not positive definite even with ridge", what);
}
static void box_ipm_e30(const std::vector<double>& st, NumericVector a, NumericVector r, NumericVector d, double c, double gamma, double lambda,
                    NumericVector lower, NumericVector upper, const std::vector<double>& x, int max_iter, double tol,
                    std::vector<double>& theta, BoxDiag& dg, const std::vector<double>* x0 = nullptr, bool trace = false) {
  int n = (int)x.size(), p = (int)st.size() - 1, m = n - p;
  // Q = diag(qd) + (c/gamma) D'D,  q = -(a r + (d x + c D'D x)/gamma)
  std::vector<double> qd(n), qv(n), Dx(m), DtDx(n);
  for (int i = 0; i < n; ++i) qd[i] = a[i] + d[i] / gamma;
  apply_D(x, st, Dx); apply_Dt(Dx, st, DtDx);
  for (int i = 0; i < n; ++i) qv[i] = -(a[i] * r[i] + (d[i] * x[i] + c * DtDx[i]) / gamma);
  std::vector<int> fx(n, 0), hasU(n, 0), hasL(n, 0);
  for (int i = 0; i < n; ++i) {
    if (lower[i] == upper[i]) fx[i] = 1;
    else { if (R_finite(upper[i])) hasU[i] = 1; if (R_finite(lower[i])) hasL[i] = 1; }
  }
  // state: theta (n), t (m), slacks/duals s1,y1,s2,y2 (m), s3,y3 (U rows), s4,y4 (L rows); unused rows carry s = y = 0 and are skipped
  theta.resize(n);
  for (int i = 0; i < n; ++i) theta[i] = fx[i] ? lower[i] : clampd(x0 ? (*x0)[i] : x[i], lower[i], upper[i]);   // start: clipped unbounded solution if given
  double thscale = 1.0; for (int i = 0; i < n; ++i) thscale = std::max(thscale, std::fabs(theta[i]));
  double smin = 1e-2 * thscale;
  std::vector<double> t(m), Dth(m), s1(m), y1(m, 0.5 * lambda + 1e-8), s2(m), y2(m, 0.5 * lambda + 1e-8), s3(n, 0.0), y3(n, 0.0), s4(n, 0.0), y4(n, 0.0);   // y1 = y2 = lambda/2: the t-block starts dual feasible
  apply_D(theta, st, Dth);
  for (int j = 0; j < m; ++j) { t[j] = std::fabs(Dth[j]) + smin; s1[j] = t[j] - Dth[j]; s2[j] = t[j] + Dth[j]; }
  for (int i = 0; i < n; ++i) { if (hasU[i]) { s3[i] = std::max(upper[i] - theta[i], smin); y3[i] = 1.0; } if (hasL[i]) { s4[i] = std::max(theta[i] - lower[i], smin); y4[i] = 1.0; } }
  int N = 2 * m; for (int i = 0; i < n; ++i) N += hasU[i] + hasL[i];
  // work
  std::vector<double> Qth(n), rdth(n), rdt(m), r1(m), r2(m), r3(n, 0.0), r4(n, 0.0), tmp(m), tmpn(n), rho1(m), rho2(m), rho3(n), rho4(n),
                      W1(m), W2(m), W3(n), W4(n), Wt(m), ct(m), rhs(n), dth(n), dt(m), dy1(m), dy2(m), dy3(n), dy4(n), ds1(m), ds2(m), ds3(n), ds4(n),
                      dth_a(n), dt_a(m), dy1a(m), dy2a(m), dy3a(n), dy4a(n), ds1a(m), ds2a(m), ds3a(n), ds4a(n), Ddth(m), rc1(m), rc2(m), rc3(n), rc4(n);
  double qn = 1.0; for (int i = 0; i < n; ++i) qn = std::max(qn, std::fabs(qv[i]));
  auto residuals = [&](double& rp_inf, double& rd_inf, double& mu, double& pobj) {
    apply_D(theta, st, Dth); apply_Dt(Dth, st, tmpn);                     // tmpn = D'D theta
    for (int i = 0; i < n; ++i) Qth[i] = qd[i] * theta[i] + (c / gamma) * tmpn[i];
    for (int j = 0; j < m; ++j) tmp[j] = y1[j] - y2[j];
    apply_Dt(tmp, st, tmpn);
    rp_inf = 0; rd_inf = 0; double sy = 0; pobj = 0;
    for (int i = 0; i < n; ++i) {
      rdth[i] = fx[i] ? 0.0 : Qth[i] + qv[i] + tmpn[i] + y3[i] - y4[i];
      rd_inf = std::max(rd_inf, std::fabs(rdth[i]));
      r3[i] = hasU[i] ? theta[i] - upper[i] + s3[i] : 0.0; r4[i] = hasL[i] ? lower[i] - theta[i] + s4[i] : 0.0;
      rp_inf = std::max(rp_inf, std::max(std::fabs(r3[i]), std::fabs(r4[i])));
      sy += s3[i] * y3[i] + s4[i] * y4[i];
      pobj += 0.5 * Qth[i] * theta[i] + qv[i] * theta[i];
    }
    for (int j = 0; j < m; ++j) {
      rdt[j] = lambda - y1[j] - y2[j]; rd_inf = std::max(rd_inf, std::fabs(rdt[j]));
      r1[j] = Dth[j] - t[j] + s1[j]; r2[j] = -Dth[j] - t[j] + s2[j];
      rp_inf = std::max(rp_inf, std::max(std::fabs(r1[j]), std::fabs(r2[j])));
      sy += s1[j] * y1[j] + s2[j] * y2[j]; pobj += lambda * t[j];
    }
    mu = sy / N;
  };
  // Newton solve for given complementarity right-hand sides rc_k (S dy + Y ds = rc)
  auto newton = [&](const std::vector<double>& c1, const std::vector<double>& c2, const std::vector<double>& c3, const std::vector<double>& c4,
                    std::vector<double>& o_dth, std::vector<double>& o_dt, std::vector<double>& o_dy1, std::vector<double>& o_dy2,
                    std::vector<double>& o_dy3, std::vector<double>& o_dy4, std::vector<double>& o_ds1, std::vector<double>& o_ds2,
                    std::vector<double>& o_ds3, std::vector<double>& o_ds4) {
    for (int j = 0; j < m; ++j) {
      W1[j] = y1[j] / s1[j]; W2[j] = y2[j] / s2[j];
      rho1[j] = r1[j] + c1[j] / y1[j]; rho2[j] = r2[j] + c2[j] / y2[j];
      Wt[j] = 4.0 * W1[j] * W2[j] / (W1[j] + W2[j]);
      ct[j] = W1[j] * rho1[j] - W2[j] * rho2[j] - (W1[j] - W2[j]) * (W1[j] * rho1[j] + W2[j] * rho2[j] - rdt[j]) / (W1[j] + W2[j]);
    }
    apply_Dt(ct, st, tmpn);
    Band A(n, p);
    for (int q = 0; q <= p; ++q) std::fill(A.B[q].begin(), A.B[q].end(), 0.0);
    { Band DtD = DtD_band(n, st); for (int q = 0; q <= p; ++q) for (int i = 0; i < n; ++i) A.B[q][i] = (c / gamma) * DtD.B[q][i]; }
    add_DtWD(A, st, Wt);
    for (int i = 0; i < n; ++i) {
      W3[i] = hasU[i] ? y3[i] / s3[i] : 0.0; W4[i] = hasL[i] ? y4[i] / s4[i] : 0.0;
      rho3[i] = hasU[i] ? r3[i] + c3[i] / y3[i] : 0.0; rho4[i] = hasL[i] ? r4[i] + c4[i] / y4[i] : 0.0;
      A.B[0][i] += qd[i] + W3[i] + W4[i];
      rhs[i] = -rdth[i] - tmpn[i] - W3[i] * rho3[i] + W4[i] * rho4[i];
    }
    for (int i = 0; i < n; ++i) if (fx[i]) {                                  // eliminated coordinate: d theta_i = 0
      for (int q = 1; q <= p; ++q) { if (i + q < n) A.B[q][i] = 0.0; if (i - q >= 0) A.B[q][i - q] = 0.0; }
      A.B[0][i] = 1.0; rhs[i] = 0.0;
    }
    band_chol_retry_e30(A, "IPM Newton system (E30)");
    band_solve(A, rhs);
    for (int i = 0; i < n; ++i) o_dth[i] = fx[i] ? 0.0 : rhs[i];
    apply_D(o_dth, st, Ddth);
    for (int j = 0; j < m; ++j) {
      o_dt[j] = ((W1[j] - W2[j]) * Ddth[j] + W1[j] * rho1[j] + W2[j] * rho2[j] - rdt[j]) / (W1[j] + W2[j]);
      o_dy1[j] = W1[j] * (Ddth[j] - o_dt[j] + rho1[j]); o_dy2[j] = W2[j] * (-Ddth[j] - o_dt[j] + rho2[j]);
      o_ds1[j] = (c1[j] - s1[j] * o_dy1[j]) / y1[j]; o_ds2[j] = (c2[j] - s2[j] * o_dy2[j]) / y2[j];
    }
    for (int i = 0; i < n; ++i) {
      o_dy3[i] = hasU[i] ? W3[i] * (o_dth[i] + rho3[i]) : 0.0; o_dy4[i] = hasL[i] ? W4[i] * (-o_dth[i] + rho4[i]) : 0.0;
      o_ds3[i] = hasU[i] ? (c3[i] - s3[i] * o_dy3[i]) / y3[i] : 0.0; o_ds4[i] = hasL[i] ? (c4[i] - s4[i] * o_dy4[i]) / y4[i] : 0.0;
    }
  };
  auto maxstep = [&](const std::vector<double>& s, const std::vector<double>& ds, const std::vector<int>* mask) {
    double al = 1.0;
    for (size_t i = 0; i < s.size(); ++i) { if (mask && !(*mask)[i]) continue; if (ds[i] < 0) al = std::min(al, -s[i] / ds[i]); }
    return al; };
  auto step_p = [&](const std::vector<double>& a1, const std::vector<double>& a2, const std::vector<double>& a3, const std::vector<double>& a4) {
    return std::min(std::min(maxstep(s1, a1, nullptr), maxstep(s2, a2, nullptr)), std::min(maxstep(s3, a3, &hasU), maxstep(s4, a4, &hasL))); };
  auto step_d = [&](const std::vector<double>& a1, const std::vector<double>& a2, const std::vector<double>& a3, const std::vector<double>& a4) {
    return std::min(std::min(maxstep(y1, a1, nullptr), maxstep(y2, a2, nullptr)), std::min(maxstep(y3, a3, &hasU), maxstep(y4, a4, &hasL))); };
  // Stopping rule in THETA units.  tol is the wanted accuracy of theta: with lam_min(Q) >= qmin = min(a + d/gamma),
  //   ||theta - theta*|| <= ||r_dual|| / qmin  and  ||theta - theta*||^2 <= 2 gap / qmin,
  // so the thresholds are  rp <= tol (1 + thscale),  rd <= tol qmin,  gap = s'y <= tol^2 qmin / 2.  (A criterion relative to
  // ||q|| would be meaningless here: Q theta and q are ~1e9 and cancel.)  phi = the largest ratio to its threshold; the BEST
  // iterate is returned (an IPM pushed past its numerical floor can diverge) and the loop stops at phi <= 1, on stall (no 10%
  // improvement of phi for 10 iterations after the first 15), on non-finite values, or at max_iter.
  double qmin = R_PosInf; for (int i = 0; i < n; ++i) if (!fx[i]) qmin = std::min(qmin, qd[i]);
  if (!R_finite(qmin)) qmin = 1.0;
  // On stiff instances the dual threshold is below the rounding floor of the 1e9-scale gradient, so the loop usually ends on the
  // stall rule at its numerical floor (converged = 0 then); the returned best iterate is still accurate to ~1e-10 (tests P4/P6).
  const double tol_rp = tol * (1.0 + thscale), tol_rd = tol * qmin, tol_gap = 0.5 * tol * tol * qmin;
  double rp_inf = 0, rd_inf = 0, mu = 0, pobj = 0; int it = 0, since_best = 0;
  double phi_best = R_PosInf, rp_best = NA_REAL, rd_best = NA_REAL, gap_best = NA_REAL; std::vector<double> th_best(theta);
  for (it = 0; it < max_iter; ++it) {
    residuals(rp_inf, rd_inf, mu, pobj);
    double phi = std::max(std::max(rp_inf / tol_rp, rd_inf / tol_rd), mu * N / tol_gap);
    if (trace) Rprintf("  ipm %3d: rp %.2e rd %.2e gap %.2e pobj %.8g phi %.2e\n", it, rp_inf, rd_inf, mu * N, pobj, phi);
    if (!R_finite(phi)) break;
    // the starting point is excluded from best-tracking (its small primal residual is not a sign of optimality: the first
    // iterations trade it for the dual residual); it remains the fallback only if the first step is already non-finite
    if (it >= 1 && phi < phi_best) { if (phi < 0.9 * phi_best) since_best = 0; else ++since_best; phi_best = phi; th_best = theta; rp_best = rp_inf; rd_best = rd_inf; gap_best = mu * N; }
    else if (it >= 1) ++since_best;
    else { rp_best = rp_inf; rd_best = rd_inf; gap_best = mu * N; }
    if (phi_best <= 1.0 || (it >= 15 && since_best >= 10)) break;
    // predictor (affine scaling)
    for (int j = 0; j < m; ++j) { rc1[j] = -s1[j] * y1[j]; rc2[j] = -s2[j] * y2[j]; }
    for (int i = 0; i < n; ++i) { rc3[i] = -s3[i] * y3[i]; rc4[i] = -s4[i] * y4[i]; }
    newton(rc1, rc2, rc3, rc4, dth_a, dt_a, dy1a, dy2a, dy3a, dy4a, ds1a, ds2a, ds3a, ds4a);
    double ap = step_p(ds1a, ds2a, ds3a, ds4a), ad = step_d(dy1a, dy2a, dy3a, dy4a);
    double mu_aff = 0;
    for (int j = 0; j < m; ++j) mu_aff += (s1[j] + ap * ds1a[j]) * (y1[j] + ad * dy1a[j]) + (s2[j] + ap * ds2a[j]) * (y2[j] + ad * dy2a[j]);
    for (int i = 0; i < n; ++i) { if (hasU[i]) mu_aff += (s3[i] + ap * ds3a[i]) * (y3[i] + ad * dy3a[i]); if (hasL[i]) mu_aff += (s4[i] + ap * ds4a[i]) * (y4[i] + ad * dy4a[i]); }
    mu_aff /= N;
    double sig = std::pow(std::max(mu_aff, 0.0) / mu, 3.0); if (sig > 1.0) sig = 1.0;
    // corrector
    for (int j = 0; j < m; ++j) { rc1[j] = -s1[j] * y1[j] - ds1a[j] * dy1a[j] + sig * mu; rc2[j] = -s2[j] * y2[j] - ds2a[j] * dy2a[j] + sig * mu; }
    for (int i = 0; i < n; ++i) { rc3[i] = hasU[i] ? -s3[i] * y3[i] - ds3a[i] * dy3a[i] + sig * mu : 0.0; rc4[i] = hasL[i] ? -s4[i] * y4[i] - ds4a[i] * dy4a[i] + sig * mu : 0.0; }
    newton(rc1, rc2, rc3, rc4, dth, dt, dy1, dy2, dy3, dy4, ds1, ds2, ds3, ds4);
    ap = std::min(1.0, 0.99 * step_p(ds1, ds2, ds3, ds4)); ad = std::min(1.0, 0.99 * step_d(dy1, dy2, dy3, dy4));
    for (int i = 0; i < n; ++i) { theta[i] += ap * dth[i]; if (hasU[i]) { s3[i] += ap * ds3[i]; y3[i] += ad * dy3[i]; } if (hasL[i]) { s4[i] += ap * ds4[i]; y4[i] += ad * dy4[i]; } }
    for (int j = 0; j < m; ++j) { t[j] += ap * dt[j]; s1[j] += ap * ds1[j]; s2[j] += ap * ds2[j]; y1[j] += ad * dy1[j]; y2[j] += ad * dy2[j]; }
  }
  theta = th_best;
  dg.iters = it; dg.rp_D = rp_best; dg.rd = rd_best; dg.gap = gap_best; dg.conv = (phi_best <= 1.0) ? 1 : 0;
  double mv = 0; for (int i = 0; i < n; ++i) mv = std::max(mv, std::max(lower[i] - theta[i], theta[i] - upper[i]));
  dg.rp_B = std::max(0.0, mv);
}

// T_B with the square-root factored ADMM system Asq (built once per move, shared by the forward and reverse maps)
static void tb_sqrt(const Band& Asq, int n, const std::vector<double>& st, NumericVector a, NumericVector r, NumericVector d, double c,
                    double gamma, double lambda, double rho, const BoxCtrl& K, NumericVector lower, NumericVector upper,
                    const std::vector<double>& x, int max_iter, double tol, std::vector<double>& b, BoxDiag& dg) {
  int m = n - ((int)st.size() - 1);
  dg = empty_diag();
  std::vector<double> bu; const std::vector<double>* start = nullptr;
  if (K.try_unbounded) {
    std::vector<double> Dx(m), bvec(n); bu.resize(n); start = &bu;
    build_rhs(n, st, a, r, d, c, gamma, x, Dx, bvec);                      // as pmala_move_sqrt
    int its = admm_core(Asq, st, bvec, x, Dx, lambda, rho, max_iter, tol, bu);
    bool feas = true;
    for (int i = 0; i < n; ++i) if (bu[i] < lower[i] || bu[i] > upper[i]) { feas = false; break; }
    if (feas) {
      b = bu; dg.iters = its; dg.outer = 0; dg.conv = 1; dg.rp_D = 0; dg.rp_B = 0;
      dg.n_active = count_active(b, lower, upper); dg.max_viol = 0; dg.obj = NA_REAL;
      return;
    }
  }
  std::vector<double> th;
  box_ipm_e30(st, a, r, d, c, gamma, lambda, lower, upper, x, K.ipm_max_iter, K.ipm_tol, th, dg, start, K.trace);   // E32 R1: own factorisation
  dg.outer = 1; b.resize(n);
  for (int i = 0; i < n; ++i) b[i] = clampd(th[i], lower[i], upper[i]);   // the map's output (proposal mean), not the state
  dg.obj = box_objective_core(b, st, a, r, d, c, gamma, lambda, x);
  if (start != nullptr) {                                                   // E32 review 2 R1: never return a point worse than the start:
    std::vector<double> bc(n); for (int i = 0; i < n; ++i) bc[i] = clampd(bu[i], lower[i], upper[i]);   // clip(T(x)) of the unbounded map
    double oc = box_objective_core(bc, st, a, r, d, c, gamma, lambda, x);
    if (!(dg.obj <= oc)) { b = bc; dg.obj = oc; dg.outer = 2; }             // deterministic rule, same forward and reverse; outer 2 = fallback
  }
  dg.n_active = count_active(b, lower, upper); dg.max_viol = 0;
}

static void check_sqrt_inputs(int n, int p, NumericVector a, NumericVector r, NumericVector d, double c, double gamma, double lambda,
                              double rho, NumericVector lower, NumericVector upper) {
  if (n - p < 1) stop("box sqrt: n too small for the difference order");
  if (a.size() != n || r.size() != n || d.size() != n || lower.size() != n || upper.size() != n)
    stop("box sqrt: a, r, d, lower, upper must all have length n");
  if (!R_finite(lambda) || lambda < 0 || !R_finite(gamma) || gamma <= 0 || !R_finite(c) || c < 0 || !R_finite(rho) || rho <= 0)
    stop("box sqrt: need finite lambda >= 0, gamma > 0, c >= 0, rho > 0");
  for (int i = 0; i < n; ++i) {
    if (!R_finite(a[i]) || a[i] < 0 || !R_finite(r[i]) || !R_finite(d[i]) || d[i] <= 0) stop("box sqrt: need finite a >= 0, r, d > 0");
    if (ISNAN(lower[i]) || ISNAN(upper[i]) || lower[i] > upper[i] || lower[i] == R_PosInf || upper[i] == R_NegInf)
      stop("box sqrt: need lower <= upper with lower < +Inf and upper > -Inf");
  }
}

// [[Rcpp::export]]
List pmala_box_move_sqrt(NumericVector theta, NumericVector a, NumericVector r, double lambda, double gamma,
                         NumericVector d, double c, int k, double rho, int max_iter, double tol,
                         NumericVector xi, double delta, NumericVector lower, NumericVector upper, NumericVector ctrl) {
  int n = theta.size(), p = k + 1;
  check_sqrt_inputs(n, p, a, r, d, c, gamma, lambda, rho, lower, upper);
  BoxCtrl K = read_ctrl(ctrl);
  if (K.method != 1) stop("box sqrt: ctrl[1] (method) must be 1");
  if (max_iter < 1 || xi.size() != n || !R_finite(delta) || delta <= 0) stop("box sqrt: bad max_iter, xi or delta");
  for (int i = 0; i < n; ++i) if (!R_finite(theta[i])) stop("box sqrt: theta must be finite");
  std::vector<double> st = diff_stencil(p);
  Band A(n, p); build_system(n, p, st, a, d, c, gamma, rho, A, true);     // square-root factor of the ADMM system (as pmala_move_sqrt)
  std::vector<double> th(theta.begin(), theta.end()), pf, pr, prop(n);
  BoxDiag dgf, dgr = empty_diag();
  tb_sqrt(A, n, st, a, r, d, c, gamma, lambda, rho, K, lower, upper, th, max_iter, tol, pf, dgf);          // T_B(theta)
  std::vector<double> dv(d.begin(), d.end());
  Band Mc = band_sqrt_factor(n, p, dv, c, st);                             // P = L L', uncapped, no ridge
  std::vector<double> z(xi.begin(), xi.end());
  band_solve_Lt(Mc, z);                                                    // z = L^{-T} xi ~ N(0, P^{-1})
  double sq = std::sqrt(delta);
  bool outside = false;
  for (int i = 0; i < n; ++i) { prop[i] = pf[i] + sq * z[i]; if (prop[i] < lower[i] || prop[i] > upper[i]) outside = true; }
  auto pnorm2 = [&](const std::vector<double>& v) {                        // ||L' v||^2 with the factor that made the noise
    double s = 0;
    for (int i = 0; i < n; ++i) { double t = 0;
      for (int q = 0; q <= p && i + q < n; ++q) t += Mc.B[q][i] * v[i + q];
      s += t * t; }
    return s; };
  std::vector<double> v1(n);
  for (int i = 0; i < n; ++i) v1[i] = prop[i] - pf[i];
  double q_fwd = pnorm2(v1), q_rev = NA_REAL;
  NumericVector pstar(n, NA_REAL);
  if (!outside) {
    tb_sqrt(A, n, st, a, r, d, c, gamma, lambda, rho, K, lower, upper, prop, max_iter, tol, pr, dgr);    // T_B(theta*)
    std::vector<double> v2(n);
    for (int i = 0; i < n; ++i) v2[i] = th[i] - pr[i];
    q_rev = pnorm2(v2);
    pstar = NumericVector(pr.begin(), pr.end());
  }
  return List::create(_["prop"] = NumericVector(prop.begin(), prop.end()), _["p"] = NumericVector(pf.begin(), pf.end()),
                      _["pstar"] = pstar, _["q_fwd"] = q_fwd, _["q_rev"] = q_rev, _["outside"] = outside,
                      _["diag_fwd"] = diag_list(dgf), _["diag_rev"] = diag_list(dgr));
}

// t-interval of theta + t u inside [lower, upper]
static void line_interval(const double* th, const double* u, const double* lower, const double* upper, int n, double& lo, double& hi) {
  lo = R_NegInf; hi = R_PosInf;
  for (int i = 0; i < n; ++i) {
    if (u[i] > 0) { double l = (lower[i] - th[i]) / u[i], h = (upper[i] - th[i]) / u[i]; if (l > lo) lo = l; if (h < hi) hi = h; }
    else if (u[i] < 0) { double l = (upper[i] - th[i]) / u[i], h = (lower[i] - th[i]) / u[i]; if (l > lo) lo = l; if (h < hi) hi = h; }
  }
}

// [[Rcpp::export]]
List line_sweep_box_c(NumericVector theta, NumericVector y, double tau, double sigma, double lambda, int order,
                      NumericMatrix U, NumericMatrix W, NumericVector lower, NumericVector upper, int wrong = 0, int ignore_box = 0) {
  int n = theta.size(), p = order + 1, m = n - p, q = U.ncol();
  if (y.size() != n || lower.size() != n || upper.size() != n || U.nrow() != n || W.nrow() != m || W.ncol() != q)
    stop("line_sweep_box_c: dimension mismatch");
  std::vector<double> st(1, 1.0);                                          // the stencil exactly as line_sweep_c builds it
  for (int k = 0; k < p; ++k) { std::vector<double> t(st.size() + 1, 0.0); for (size_t i = 0; i < st.size(); ++i) { t[i] -= st[i]; t[i + 1] += st[i]; } st = t; }
  NumericVector th = clone(theta); std::vector<double> e(n), d(m);
  for (int i = 0; i < n; ++i) e[i] = y[i] - th[i];
  for (int j = 0; j < m; ++j) { double s = 0; for (int l = 0; l <= p; ++l) s += st[l] * th[j + l]; d[j] = s; }
  int n_single = 0, n_round = 0;
  std::vector<double> nv(n);
  for (int k = 0; k < q; ++k) {
    const double* u = &U(0, k); const double* w = &W(0, k);
    double lo = R_NegInf, hi = R_PosInf;
    if (!ignore_box) line_interval(th.begin(), u, lower.begin(), upper.begin(), n, lo, hi);
    if (hi < lo) stop("line_sweep_box_c: empty t-interval at direction %d (lo %g > hi %g): the trend is outside its box", k + 1, lo, hi);
    if (!ignore_box && (lo > 0 || hi < 0)) stop("line_sweep_box_c: t-interval [%g, %g] at direction %d excludes 0: the trend is outside its box", lo, hi, k + 1);   // E32 F2
    if (lo == hi) { ++n_single; continue; }                                // singleton: t = 0, the exact draw from the point mass
    double t = line_core(e.data(), u, n, d.data(), w, m, tau, sigma, lambda, lo, hi, wrong);
    bool ok = true;
    for (int i = 0; i < n; ++i) { nv[i] = th[i] + t * u[i]; if (!ignore_box && (nv[i] < lower[i] || nv[i] > upper[i])) ok = false; }
    if (!ok) { ++n_round; continue; }                                      // rounding past a bound: reject (t = 0), never clip
    for (int i = 0; i < n; ++i) { th[i] = nv[i]; e[i] -= t * u[i]; }
    for (int j = 0; j < m; ++j) d[j] += t * w[j];
  }
  return List::create(_["theta"] = th, _["n_single"] = n_single, _["n_round"] = n_round);
}

// [[Rcpp::export]]
double line_draw_box_c(NumericVector theta, NumericVector y, NumericVector u, double tau, double sigma, double lambda, int order,
                       NumericVector lower, NumericVector upper, int wrong = 0) {
  int n = theta.size(), p = order + 1, m = n - p;
  std::vector<double> st = diff_stencil(p), th(theta.begin(), theta.end()), uu(u.begin(), u.end()), e(n), d(m), w(m);
  for (int i = 0; i < n; ++i) e[i] = y[i] - th[i];
  apply_D(th, st, d); apply_D(uu, st, w);
  double lo, hi; line_interval(th.data(), uu.data(), lower.begin(), upper.begin(), n, lo, hi);
  if (hi < lo) stop("line_draw_box_c: empty t-interval (the trend is outside its box)");
  if (lo > 0 || hi < 0) stop("line_draw_box_c: t-interval excludes 0 (the trend is outside its box)");   // E32 F2
  if (lo == hi) return 0.0;
  return line_core(e.data(), uu.data(), n, d.data(), w.data(), m, tau, sigma, lambda, lo, hi, wrong);
}
