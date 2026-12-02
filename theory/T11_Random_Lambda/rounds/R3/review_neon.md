# T-11 · Round R3 · Independent Review (Neon)

**Document reviewed:** `theory/T11_Random_Lambda/rounds/R3/base/WRITEUP_52474ba.tex` (frozen copy).  
**Scope:** Priority 1 (all new/changed material since R2: `lem:grow`(c) and its proof, Fix 1 onset statements and arithmetic, Fix 3 VS Sobolev radius $B_S(\mathrm{VS})$, Fix 4 `cor:A2P4` coordinate conversion, Fix 5 `cor:A2` row (b) cutoff, Fix 7 `(M)` wording and example, Fix 8 one-sided calibration wording, Fix 9 unfloored candidates at fixed scale, Fix 11 saturation and the polynomial-truth remark `par:poly`, and the rewritten benchmark table `tab:pairing` with quoted pilot statuses), Priority 2 (verification of R2 Fixes 1–11 plus Ne3, H2, H3), Priority 3 (changed text in core results), and Priority 4 (framing honesty). No R or Python was run; all checks and arithmetic were done by hand.

---

## Numbered Claims

**No claims.** Zero substantiated defects were found in scope.

---

## Verification Summary (By Priority)

- **New `lem:grow`(c) and its proof (§5.1, lines 966–1012):** Verified line by line. Part (a) supplies L2 on the working-order row with fixed $(c_-,c_+,B)=(c/2,2c,1)$, so `lem:evid` gives $\mathrm{Den}\ge e^{-C_Ed}$ off probability $C/d$ with $C_E$ free of $c_0$ and $\theta^*$ (uniformly over $V^*\le\bar V$). Exact specification gives $\mathbb E R_y=1$ and Tonelli turns $\mathbb E\,\mathrm{Num}$ into $\int G(d\lambda)\nu_\lambda(\mathcal B_0)$. Splitting at $2\rho_n$, part (b) controls $\lambda>2\rho_n$ via $a_n\psi(2)\ge(C_E+3)d$ (using $a_n/d\to\infty$), and `lem:contrast` with $U=2ch^r$ controls $\lambda\le 2\rho_n$ (since $h=o(n)$ makes $(r+1)l\le n/2$ and $\gamma_0h\ge 1$ for large $n$), giving $O(n^{-1/(2r)})$ at every truth with $V^*\le\bar V$, polynomials included. The re-lettering of old parts (c),(d) to (d),(e) is consistent across every reference in the document, and the Chebyshev check $G([h^r,2h^r])\ge 1-9/a_n$ at $c=3/2$ is exact.
- **Onset statements and hand arithmetic (Fix 1; `par:onset` §5.5 lines 1140–1179, Summary lines 89, 136, `prop:P12` line 363, `(D2)` line 431, §3.8 line 744, `tab:pairing` lines 1199–1201):** Independently re-derived all thresholds at $r=3$: `lem:den` ($n\ge 4/(\sigma_0\kappa)\approx 2.7\times 10^5$ and $n\ge 8^{7/4}C_{sb}^{5/4}(\sigma_0\kappa)^{-7/4}\approx 1.05\times 10^{10}C_{sb}^{5/4}$, plus the floor-order refinements and $C_{sb}$ ranking), `lem:local`(a) ($n^{13/14}/(\log n)^2\ge 16.9/(\sigma_0\kappa)$ across all five rows of the second table, including V-a$'$ $\approx 2.5\times 10^9$, V-b $c=1$ $\approx 2.4\times 10^4$, and the oracle-constant row $\approx 2\times 10^9$ / $2\times 10^7$), `cor:A1L` ($\approx 10^{16}$), and the squared-radius check ($M\gtrsim 7\times 10^4$, radius $\gtrsim 2\times 10^6 n^{-5/6}$, below $1$ at $n\gtrsim 3\times 10^7$). All figures check out, and the distinction between proof onset $n_0(\kappa)$ and window onset is kept sharp.
- **VS Sobolev radius $B_S(\mathrm{VS})\approx 1.95\times 10^4$ (Fix 3; §5.5 lines 1104, 1130–1134, `tab:pairing` lines 1204, 1206):** Re-derived $\phi'''(x)=-(2a)^{3/2}(t^3-3t)e^{-t^2/2}$, the vanishing cross term, $\int\phi'''(x)^2dx=\frac{15}{8}\sqrt\pi(60)^{5/2}\approx 9.27\times 10^4$, $\|f'''\|_2^2\approx 3.80\times 10^8$, $B_S\approx 1.95\times 10^4$, the $\|f'''\|_1\approx 7.3\times 10^3$ sanity check, and $(2\kappa)^{14}B_S^{12}\approx 0.5$ at $\kappa=10^{-4}$ vs $\approx 5\times 10^{27}$ at $\kappa=10^{-2}$. All exact.
- **R2 Fixes 4, 5, 6, 7, 8, 9, 11, Ne3, H2, H3:**
  - Fix 4 (`cor:A2P4` lines 175, 706, 744, 1407, 1812): single unit-scale convention throughout the statement and proof, with the exact raw-rate conversion $b_{\rm raw}\ge 2\sigma_0^{-1/r}b_*(k,\sigma_0\underline f_{\rm raw})$ and $1\le\sigma_0^{1/r}b_{\rm raw}\le\log n$ stated once at the end.
  - Fix 5 (`cor:A2` label, line 384): row (b) sufficiency/necessity cutoffs $(4A)^{-r}/\kappa$ and $\{4A(1+C_{bv})\}^{-r}/\kappa$ are exact; row (c) exact.
  - Fix 6 (§3.10 line 834): stale "headline is P4" sentence removed and replaced cleanly.
  - Fix 7 (lines 100, 469, 521, 917, 1417): `(M)` wording restricted to the floor-order tail; the $d=n^{1/(2r+1)}$ outlier example at line 917 checks out completely.
  - Fix 8 (all 11 sites): calibration stated uniformly as a one-sided lower threshold ($\sigma_0$ above $\approx 0.32$ Gaussian, $\approx 0.46$ mixed-normal at the median); no residual interval wording remains.
  - Fix 9 (§5.4 lines 1072–1078, `tab:g1` lines 1028, 1031): four-case split for unfloored candidates is accurate, including the `prop:em`(d) threshold $\sigma_0>0.313$ for Gaussian noise at the median.
  - Fix 11 (lines 126, 615, 806, 1446, 1467, 1492): saturation claims removed; the polynomial-truth remark `par:poly` (line 615) was checked against `lem:trans`, `lem:evid`, and Steps 1–7 of `thm:V1` at $h=n^p$ ($\frac12\le p<1$) and by tail-event inclusion for $0<p<\frac12$, and holds as described.
  - Ne3 (`lem:num` line 2404), H2 (`tab:check1` row 5 line 885), and H3 (final kernel-suite sign-offs, lines 98, 424, 1056, 1199–1200, 1226, 2900): all cleanly resolved.
- **Framing honesty (§1 Summary, §1 Claim Table, §5 `sec:g1g2`, §5.6 `sec:pairing`, §9.3 `sec:stored`):** `tab:pairing` is properly framed as an asymptotic benchmark table; no finite-$n$ prediction is drawn from any asymptotic bound (`prop:fg`, `prop:cap`, `cor:A1`, `cor:A2L`); every slope verdict is `pending`; all quoted pilot and $\lambda$-against-$n$ numbers are explicitly attributed to the plan's log and marked directional; no Padilla Lemmas 19 or 24 are used anywhere.

---

## Verdict

Round R3 is clean: zero fatal, zero major, and zero minor claims were found in scope.  
The new proof of `lem:grow`(c), all R2 Fixes 1–11 (including the Fix 1 onset arithmetic, the Fix 3 $B_S(\mathrm{VS})$ computation, the Fix 4 coordinate convention, and the Fix 7 example), and the advisory/head fixes Ne3, H2, and H3 are mathematically sound and consistently implemented across the document.  
Framing in the Summary, Claim Table, §5 (`sec:g1g2`), and §5.6 (`sec:pairing`) is honest, with every slope verdict pending, every empirical figure quoted and marked directional, and no finite-$n$ predictions drawn from asymptotic bounds.
