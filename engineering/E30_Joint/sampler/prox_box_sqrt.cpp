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
  box_ipm(st, a, r, d, c, gamma, lambda, lower, upper, x, K.ipm_max_iter, K.ipm_tol, th, dg, start, K.trace);
  dg.outer = 1; b.resize(n);
  for (int i = 0; i < n; ++i) b[i] = clampd(th[i], lower[i], upper[i]);   // the map's output (proposal mean), not the state
  dg.n_active = count_active(b, lower, upper); dg.max_viol = 0; dg.obj = box_objective_core(b, st, a, r, d, c, gamma, lambda, x);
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
