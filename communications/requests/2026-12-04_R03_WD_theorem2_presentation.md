# CD request R03: WD presentation update for Theorem II (soft floor / lower-tail condition)

- **From:** Felipe, in the CD discussion of 2026-12-04.
- **Route:** CD → HQ → WD (Felipe asked to send a memo to HQ so WD updates the writing of Theorem II). CD does not edit `paper/`, `writing/`, or `theory/`.
- **Status:** assigned to WD 2026-12-04 (HQ task **W12**; brief `writing/T21_Brief` v1.2 updating now; `paper/` version queued under T28).

## HQ routing notes (2026-12-04)

- Memo pushed by HQ (`2f044c9`).
- **T21 brief (`writing/T21_Brief`, v1.2):** updating now (same Fable CP writer, with WD's source check).
- **Paper version:** queued until paper write-up resumes (postponed a few days, T28).
- **Level/rate pairing correction:** WD will pair each rate with its level — the primary level $H = 1 + \sqrt{m_2}/\sigma_0$ gives $t_n = O(n^{-1/(2r)})$, while the $O(1/n)$ Chebyshev rate holds at the sharper level $H = (\bar m_\tau + \epsilon)/\sigma_0$ (APPX-1 `prop:sharp`).
- **Appendix link:** will point to TD's `APPX1_FINAL` (currently being finalised).

## Felipe's directive

Update the paper/brief presentation of **Theorem II (soft floor / lower-tail condition, fixed $\sigma_0$)** so that it reads directly as a self-contained posterior contraction theorem. This is a **presentation/writing restructuring only** — zero change to the proved mathematics, constants, or proofs in `theory/T21_Natural_Prior/PHASE_A_FINAL.tex`.

### Why
In `PHASE_A_FINAL.tex` (ll. 269–286) and `writing/T21_Brief/ASSUMPTIONS_AND_THEOREMS.tex` (ll. 204–221), the headline displays (a)–(b) carry an uncontrolled $+\mathbb{P}(Q_* > Hn)$ term under A/B alone, and only bring in `(T)(H,t)` afterward in clause (i). Felipe noted that without `(T)(H,t)` up front, the headline statement is only an upper bound and not a contraction theorem — because $\mathbb{P}(Q_* > Hn)$ decides whether contraction occurs at all.

### Requested presentation structure for WD

1. **Assumptions section:** Define $Q_* = \sigma_0^{-1}\sum_{i=1}^n \rho_\tau(y_i - \theta^*_i)$ and state **Assumption `(T)(H,t)`** explicitly: $\mathbb{P}(Q_* > Hn) \le t_n$ with $t_n \to 0$.
2. **Theorem II hypotheses:** Put **Assumption `(T)(H,t)`** up front in the theorem's hypotheses alongside A, B, $V^* \le \overline{V}$, and the prior conditions ($\Lambda 0$, $\Lambda 1$, $\Lambda 3\mathrm{S}(H)$, plus the default $\Lambda 3\mathrm{S}^\infty$ clause).
3. **Theorem II conclusions (both manifestly vanishing):**
   - **(a) Sub-floor penalties vanish:** $\mathbb{E}\,\Pi(\lambda < \ell_n \mid y) \le C_-\,n^{-1/(2r)} + t_n \to 0$;
   - **(b) Posterior contraction at the minimax rate:** $\mathbb{E}\,\Pi(\Delta_n^2(\theta - \theta^*) > M\,n^{-1+1/(2r)} \mid y) \le (C_I + C_-)\,n^{-1/(2r)} + t_n \to 0$ (and $\le (C_I + C_- + C_T)\,n^{-1/(2r)}$ whenever $t_n \le C_T\,n^{-1/(2r)}$).
   - Keep the raw A/B-only inequality with $+\mathbb{P}(Q_* > Hn)$ inside the proof (or a remark), not as the main theorem statement.
   - Keep the default $\Lambda 3\mathrm{S}^\infty$ form (holding for every $H \ge 0$ with $C_R = 1$, $n_0 = n_0(H)$, not uniform over $H$) right below (a)–(b).
4. **Verification remark (Theory section) + Appendix linkage:**
   - Directly below Theorem II in the Theory section, add a short remark stating that `(T)(H,t)` holds (by Lemma 4) for all three noise families in our simulations — **Beta** ($t_n = 0$), **Normal** ($t_n = O(n^{-1/(2r)})$, and $O(1/n)$ via Chebyshev), and **Mixture of Normals** ($t_n = O(n^{-1/(2r)})$, and $O(1/n)$ via Chebyshev) — yielding full $O(n^{-1/(2r)})$ contraction.
   - Point to the appendix for:
     - **Theorems/propositions proving all likelihood-related assumptions** (A, B, `(T)`, `(M)`) and analytic $V^*$ bounds for the three simulation families (R01 / TD task `T21-APPX-1`, once judge-signed-off);
     - **Empirical verification display** on the VS and S baselines (R02 / ED task `E-T21-DC1`, `engineering/E_T21_DesignChecks/RESULT.md` and `dc1_plots.pdf`).
5. **Scope accuracy (unchanged):** Keep the clear note (per `T21-APPX-1`) that verifying the data/noise assumptions does not imply coverage of the original paper's old fits (untruncated fixed Gamma prior + learned $\sigma$).
