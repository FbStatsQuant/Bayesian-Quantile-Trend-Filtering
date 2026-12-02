// E-21 adviser "fable": collapsed exact line draw (C++ version of line_draw / line_sweep in fable_lib.R; same algorithm).
//   log f(t) = -(1/sigma) sum_i rho_tau(e_i - t u_i) - lambda sum_j |d_j + t w_j|,   t in [lo, hi]
// is concave and piecewise linear: breakpoints e_i/u_i (slope drop |u_i|/sigma) and -d_j/w_j (drop 2 lambda |w_j|).  The density is
// piecewise exponential; the segment is chosen by inversion on the closed-form segment masses, the point by inversion inside it.
// Two uniforms per draw (R's RNG).  Cost: one sort of at most n + m breakpoints.
#include <Rcpp.h>
#include <vector>
#include <cmath>
#include <algorithm>
using namespace Rcpp;

static double line_core(const double* e, const double* u, int n, const double* d, const double* w, int m,
                        double tau, double sigma, double lambda, double lo, double hi, int wrong) {
  std::vector<std::pair<double, double>> bp; bp.reserve(n + m);
  double pf = wrong == 1 ? 1.0 : 2.0, S0 = 0;
  for (int i = 0; i < n; ++i) if (u[i] != 0.0) { double au = std::fabs(u[i]);
    bp.emplace_back(e[i] / u[i], au / sigma); S0 += (u[i] > 0 ? tau : 1 - tau) * au / sigma; }
  for (int j = 0; j < m; ++j) if (w[j] != 0.0) { double aw = std::fabs(w[j]);
    bp.emplace_back(-d[j] / w[j], pf * lambda * aw); S0 += (pf / 2) * lambda * aw; }
  std::sort(bp.begin(), bp.end());
  size_t i0 = 0; double sL = S0;
  while (i0 < bp.size() && bp[i0].first <= lo) { sL -= bp[i0].second; ++i0; }
  size_t i1 = i0; while (i1 < bp.size() && bp[i1].first < hi) ++i1;
  int nb = (int)(i1 - i0), K = nb + 1;                       // K intervals cut by the kept breakpoints
  bool flo = R_finite(lo), fhi = R_finite(hi);
  if (nb == 0 && !flo && !fhi) stop("line_draw: improper line conditional (u = 0 and D u = 0?)");
  std::vector<double> x0(K), x1(K), sl(K), f0(K), lm(K);
  double s = sL, f = 0, mx = R_NegInf;
  for (int i = 0; i < K; ++i) {
    x0[i] = i == 0 ? lo : bp[i0 + i - 1].first; x1[i] = i == K - 1 ? hi : bp[i0 + i].first; sl[i] = s; f0[i] = f;
    bool b0 = i > 0 || flo, b1 = i < K - 1 || fhi;
    if (b0 && b1) { double dx = x1[i] - x0[i], sd = s * dx;
      lm[i] = std::fabs(sd) < 1e-12 ? f + std::log(dx) : f + std::max(sd, 0.0) + std::log(-std::expm1(-std::fabs(sd))) - std::log(std::fabs(s));
      f += sd;
    } else {
      if ((!b0 && s <= 0) || (b0 && !b1 && s >= 0)) stop("line_draw: non-integrable tail");
      lm[i] = f - std::log(std::fabs(s));
    }
    if (lm[i] > mx) mx = lm[i];
    if (i < K - 1) s -= bp[i0 + i].second;
  }
  double tot = 0; for (int i = 0; i < K; ++i) { lm[i] = std::exp(lm[i] - mx); tot += lm[i]; }
  double U1 = unif_rand() * tot, acc = 0; int sel = K - 1;
  for (int i = 0; i < K; ++i) { acc += lm[i]; if (U1 < acc) { sel = i; break; } }
  while (sel > 0 && lm[sel] == 0.0) --sel;                   // guard: never return a zero-mass interval
  double U2 = unif_rand(); s = sl[sel];
  bool b0 = sel > 0 || flo, b1 = sel < K - 1 || fhi;
  if (b0 && b1) { double dx = x1[sel] - x0[sel], sd = s * dx;
    if (std::fabs(sd) < 1e-12) return x0[sel] + U2 * dx;
    if (s > 0) return x1[sel] + std::log1p(U2 * std::expm1(-sd)) / s;
    return x0[sel] - std::log1p(U2 * std::expm1(sd)) / (-s);
  }
  if (!b0) return x1[sel] + std::log(U2) / s;
  return x0[sel] + std::log(U2) / s;
}

// [[Rcpp::export]]
double line_draw_c(NumericVector e, NumericVector u, NumericVector d, NumericVector w, double tau, double sigma, double lambda,
                   double lo = R_NegInf, double hi = R_PosInf, int wrong = 0) {
  return line_core(e.begin(), u.begin(), e.size(), d.begin(), w.begin(), d.size(), tau, sigma, lambda, lo, hi, wrong);
}
// One systematic scan over the columns of U (W = D U, exact zeros for null-space columns).  Returns the new theta.
// [[Rcpp::export]]
NumericVector line_sweep_c(NumericVector theta, NumericVector y, double tau, double sigma, double lambda, int order, NumericMatrix U, NumericMatrix W) {
  int n = theta.size(), p = order + 1, m = n - p, q = U.ncol();
  std::vector<double> st(1, 1.0);
  for (int k = 0; k < p; ++k) { std::vector<double> t(st.size() + 1, 0.0); for (size_t i = 0; i < st.size(); ++i) { t[i] -= st[i]; t[i + 1] += st[i]; } st = t; }
  NumericVector th = clone(theta); std::vector<double> e(n), d(m);
  for (int i = 0; i < n; ++i) e[i] = y[i] - th[i];
  for (int j = 0; j < m; ++j) { double s = 0; for (int l = 0; l <= p; ++l) s += st[l] * th[j + l]; d[j] = s; }
  for (int k = 0; k < q; ++k) {
    const double* u = &U(0, k); const double* w = &W(0, k);
    double t = line_core(e.data(), u, n, d.data(), w, m, tau, sigma, lambda, R_NegInf, R_PosInf, 0);
    for (int i = 0; i < n; ++i) { th[i] += t * u[i]; e[i] -= t * u[i]; }
    for (int j = 0; j < m; ++j) d[j] += t * w[j];
  }
  return th;
}
