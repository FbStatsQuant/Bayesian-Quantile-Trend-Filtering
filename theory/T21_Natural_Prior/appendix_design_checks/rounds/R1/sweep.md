# T21-APPX-1 R1: pre-council statement sweep (PLAN_FINAL D8)

**PRE-REVIEW.** This is a support check under OWNER_RULES P4. It compares statements and citations only. It proves nothing and recomputes nothing. A value is called "contradicted" below only where the merged document's own printed numbers disagree with one of its own summaries.

- **Read:** `merged.tex` (519 lines) and `unification.md` at fa50841.
- **Sources read against the citations:**
  - `paper/sections/{simulations, appendix_assumptions, theory, numerical, scalability, appendix_simulations, air_simulation}.tex`;
  - the generators (`method/individual/…:150–171`, `method/joint/…:156–181`, `engineering/E21_Hier_Lambda/sampler/…:161–181`, `common_extreme.R`);
  - `SF_SPEC.md`, `dc1.R`, `PROTOTYPE1_SPEC.md`, `PILOT_V2_SPEC.md`, `ALIGNMENT_REGISTER.md`;
  - T-11 `WRITEUP.tex` at cf5d81e (via `git show`);
  - `PHASE_A_FINAL.tex`;
  - `hq/OWNER_RULES.md`, `hq/T21_menu/FELIPE_IDEAS_2026-12-03.md`, `PAUSE_STATE_2026-12-03.md`, `ROUND_LOG.md`;
  - `TABLE7_MARGINS_FIX.md`, the CD request, `divergence_sol.md`, `MERGE_TASK.md`.
- **Method:** no interpreter was used, nothing was committed, and this is the only file written.

Line numbers `m:N` are `merged.tex`; `u:N` are `unification.md`.

---

## 1. Must-fix

| # | Where | Finding | Fix |
|---|---|---|---|
| M1 | m:103, m:436, m:511 (C15), m:509 (C13, "at $r=1$"); u:32, u:60 (C15) | **Scope rule 3a.** $k=0$ appears without the label "outside the theorems' scope (informational only)". The worst case is the design-specification table, m:103: "Kernel tests of the code: $k=0$ ($n=4$)…". u:32 has "outside the theorems' scope" but omits "(informational only)". The label is correct at m:75, m:446 and u:5, u:14. | Add the exact label at each occurrence, or once per table or list with an explicit pointer. |
| M2 | §8 summary paragraph, m:457 | **Scope rule 3e.** The paragraph says that "the moment condition of the learned-scale corollary holds" and gives no prior caveat. Nothing in it says that the paper's own configuration (learned $\sigma$, untruncated Gamma prior on $\lambda$) is covered by neither theorem. The body says this at m:432, and W8 (m:472) itself requires that "the paragraph must not suggest otherwise". In the paper's appendix the paragraph sits under "Verification for the simulation settings", so the omission reads as coverage. | Add one sentence: the checks verify data conditions only. The prior conditions are not verified, and the paper's fitted prior (untruncated Gamma, $\sigma$ learned) does not meet the support condition, so no conclusion follows for the paper's fits (T-11 O2, OPEN). |
| M3 | m:473 (W9); u:5; also m:86 | **Citation (check 2).** The paper-facing names are attributed to "OWNER_RULES T27". The T27 row (`hq/OWNER_RULES.md:119`) contains no naming rule: it covers B1/B2 priorities and the Phase A order. The naming decision is at `hq/T21_menu/FELIPE_IDEAS_2026-12-03.md:73–75` and is restated at `PAUSE_STATE_2026-12-03.md:14` and `ROUND_LOG.md:276`. m:86 also cites FELIPE_IDEAS, so its content is supported, but W9 and u:5 rely on T27 alone. | Cite `FELIPE_IDEAS_2026-12-03.md:73–75`, or "the T27 relay (ROUND_LOG.md:276)", in place of "OWNER_RULES T27". |
| M4 | m:191 (label of Lemma D3) | **Summary stronger than the body.** The label says that parts (c) and (d) "reproduce all 22 printed Beta entries to the printed precision". At $\tau=0.96$ the body gives $\bar f^*=1.1951$ (m:235), which is $1.20$ at the printed precision. The printed entry is $1.19$, and the document itself daggers it (m:228) and replaces it (W3, m:467). | Say "all 22 printed Beta entries except the daggered cells, which differ in the last digit", or "21 of 22". |
| M5 | §8 summary paragraph, m:457: "finite for mixed-normal noise, numerically at most $1.22$" | **Check 4 and strengthening.** $1.22$ is the paper's grid value (`appendix_assumptions.tex:79`), which the body labels a numerical estimate (m:63, m:297, C8 at m:504). "Numerically at most" turns a grid estimate into an apparent bound. The certified values are $1.52$ at the median and $1075$ over the levels (Lemma D9). | Say "finite for mixed-normal noise (a numerical estimate of the contribution is $0.17$ to $1.22$; the certified bound of Lemma D9 is cruder)", or give the certified bound. |

---

## 2. Summary against statement (check 1)

| # | Where | Summary says | Statement or table says | Type | Severity |
|---|---|---|---|---|---|
| 1.1 | §8, m:457 | "When the working scale is fixed at $\sigma_0$ … the constants become $(L/\sigma_0,\sigma_0\underline f,\sigma_0\overline f)$." The truth sentence then gives $V^*$ bounds with no $\sigma_0$. | Lemma D8 (m:262) and Table 4 caption (m:300): "in the unit-scale coordinates the radius is divided by $\sigma_0$". The body stresses that $\bar V/\sigma_0$ enters the constants squared (m:314). | Drops $\sigma_0$ dependence | should-fix |
| 1.2 | §8, m:457 | "For every $n$, $V^*\le\int|f^{(k+1)}|+\int|q_\tau^{(k+1)}|$." The tail and moment formulas are given "with $r=k+1$" for general $k$. | Lemma D8 is for $n>r$ and $Q\in C^r$. Corollaries D11 and D12 (m:334, m:409) are for $k\ge1$. The paragraph never states $k\ge1$. | Drops $k$ scope and $n>r$ | should-fix |
| 1.3 | §8, m:457 | Lists the hypotheses that hold, and says nothing about the onset. | m:84 and T-11 `WRITEUP.tex:1140`: "That the hypotheses hold does not mean that the conclusion says anything at the plan's sample sizes." | Drops the onset caveat | should-fix (one clause; can go with the M2 sentence) |
| 1.4 | Table 3 caption, m:215 | "$^\dagger$ on the non-admissible side of the exact extremum; unmarked: numerical estimate, **not contradicted**." | By the body's own exact values (m:235), three unmarked printed cells are on the non-admissible side: Gaussian $\underline f=0.079$ at $\tau=0.98$ (exact $0.0789$), Gaussian $\bar f=0.890$ at $0.90$ ($0.8901$), Gaussian $\bar f=0.710$ at $0.93$ ($0.7101$). Remark D6 (m:240) defines the dagger differently ("differs … by more than the hand precision"). W3 calls these three "within the hand precision". Yet Beta $\underline f=0.396$ at $0.93$ (exact $0.3959$, also a gap of $0.0001$) is daggered. | Inconsistent label definition | should-fix: one criterion in caption and Remark, applied uniformly |
| 1.5 | Summary sheet m:66; Table 5 caption m:346; label of Corollary D12, m:411 | "for **any family** $H=(\bar m_\tau+\epsilon)/\sigma_0$, $t_n=(1-a_\tau)^2m_2/(\epsilon^2n)$" | Proposition D14 (m:386): $v\le(1-a_\tau)^2m_2$ for the two normal families only; for Beta $v\le\frac14\tau^2(1-\tau)^{2/11}$. Beta has no $m_2$ defined (Lemma D10 defines it in (b) and (c) only). | Drops the family-specific hypothesis | should-fix |
| 1.6 | m:86; m:399–400; u:25 | "Lower-tail condition **at a level $H$**" is used for $\Lambda3\mathrm S(H)$, the exponential form. | The naming decision (`FELIPE_IDEAS_2026-12-03.md:74`) defines the lower-tail condition as mass that "vanishes super-exponentially", which is $\Lambda3\mathrm S^\infty$. | Name stretched beyond its recorded definition | should-fix: the head confirms the mapping or rewords |
| 1.7 | §8, m:457; m:84; m:316 | "Theorem 2" is the T21 lower-tail theorem. | In the paper as it stands, Theorem 2 is `thm:joint` (several levels, `theory.tex:96`). The paragraph is written for the paper. m:454 says only "WD adapts the references", and W8 does not name the collision. | Label collision in paper-facing text | should-fix: add it to W8 |
| 1.8 | u:68, "Open after the merge" | Lists four OPEN items. | m:489 also lists "an explicit [mixed-normal addend] at $k=3$" (also Table 7, m:445). | Summary drops an item | should-fix |
| 1.9 | Optional sentence, m:457 | "no level below the average mean check loss, $\varphi(z_\tau)/(3\sigma_0)$" | Proposition D14: $h_\tau=\varphi(z_\tau)/3$ is the mean loss, and $h_\tau/\sigma_0$ is the level. The sentence names a quantity in original units and gives the level in unit scale. | Units conflated | nit |
| 1.10 | Summary sheet, m:61 | "$\underline f=1.356\,\varphi(z_\tau)\,g_-$", "$\sqrt2\,\varphi(z_\tau)\,g_+$" | Lemma D5(d): $g_\mp(m_\tau L)$. The sheet omits the argument. | Shorthand | nit |

**Matched: no finding.** Each item below was compared with its statement.

- **Summary sheet rows:**
  - A/B: the Gaussian formulas, with the $a\ge0.4$ / median split; Beta $\min\{1,10\tau\}$ and the $\tau\ge\frac34$ form; the elementary constants, $0.7072\ge0.5/\sqrt{0.5}$ rounded outward.
  - The unit-scale row.
  - $V$: $7302.2$, $16\pi^2$; mixed $1.52$ and $1075$, "crude", printed $0.17$–$1.22$ labelled an estimate; Beta $9.49$–$45.20$.
  - (T) and (M), the primary forms, against Corollaries D11 and D12.
- **Sol's four conflicts** (m:72–75) against §1.1, Remark D6, §5.1 and §7.
- **Table sums:**
  - Table 4: $7347.4$, $203.2$, $7303.8$, $8378$, $159.5$, $1233$.
  - Reading (m:314): $7318$ and $174$.
  - Table 6 against Table 5 ($H_0$ columns identical; Beta $H=c_\tau$).
  - Table 2 entries against Tables 3, 4 and 5 (unit margins, $\bar V/\sigma_0$, $H$, $2J$, $h_\tau/\sigma_0$ at the four $\sigma_0$).
- **Lemma labels:**
  - Lemma D1: "upper constants are those of the paper".
  - Lemma D2: "agree with all 22 printed Gaussian entries to the printed precision". This holds, with $0.1445\to0.145$ a tie.
  - Lemma D5: "within 7% before rounding". After rounding the ratios run from $0.935$ to $1.064$ (the $\tau=.99$ $\bar f$ ratio is $1.09$ after rounding, so "before rounding" is needed and present).
- **W3** cell list against the daggers and parentheses of Table 3. All 16 changed cells match.
- **unification.md:**
  - §1 conflict table;
  - the §2 change lists against the body (Table 4 there is Fable's proposal numbering, where it is (T): correct);
  - Lemma D10 = `lem:mom` and Remark D6 = `rem:round` under the shared counter;
  - the section and table numbers in the "Where" column;
  - C1–C19 against m:497–515 and against Sol's list (12 Fable rows, 1 additional Fable row, 5 Astra rows, plus the merge row).

---

## 3. Citations (check 2)

### 3a. Findings

| # | Citation in the document | What is at the cited place | Severity |
|---|---|---|---|
| 2.1 | m:473, u:5 (and m:86): names from "OWNER_RULES T27" | T27 (`OWNER_RULES.md:119`) has no naming rule. See M3. | must-fix (M3) |
| 2.2 | m:267: "The limit is in the paper (`theory.tex:21`)" | `theory.tex:21` says only that $V^*$ "remains bounded as $n$ grows". The limit $V^*\to\int|(f+q_\tau)'''|$ is at `appendix_assumptions.tex:59`. | should-fix |
| 2.3 | m:124, Table 2 last row: "Paper's fits and the learned-scale pilots: $\sigma\sim\mathrm{IG}(0.1,0.1)$; $\lambda\sim\mathrm{Gamma}(1,10^{-3})$ (VS), $\mathrm{Gamma}(1,5\times10^{-4})$ (S), not truncated below (`simulations.tex:19`; `PILOT_V2_SPEC.md:50–63`)" | `simulations.tex:19` matches for the paper. The pilots differ:<br>• the G arm is $\mathrm{Gamma}(1,10^{-3})$ on both signals (`PILOT_V2_SPEC.md:49`; `PROTOTYPE1_SPEC.md:22`);<br>• the P2 arm is floored, that is truncated (`PILOT_V2_SPEC.md:50`);<br>• P3 and P4 are other laws.<br>Only $\sigma\sim\mathrm{IG}(0.1,0.1)$ (`:54`) and "order 2" (`:57`) are at the cited lines. The row's conclusion ("no $\sigma_0$: only (M) applies") is unaffected; the prior description is the paper's only. | should-fix |
| 2.4 | m:103: "$k=0$ ($n=4$) … `ALIGNMENT_REGISTER.md:140–146`" | $k=0$ is at `:142`, and $k=1$, $n=7$ is at `:146`. "$n=4$" is not in 140–146. It is in `engineering/E_T21_Proto/P3/TEST14_RESULT.md:13` and `H01/RESULT.md:24–26`. | nit |
| 2.5 | m:108: E-21 generator "lines 160–181" | `simulate_data` runs from `:161` to `:181`; `:160` is a comment. | nit |
| 2.6 | m:108: `Joint_Sampler_PMALA_Augmented.R:156–177` | The function runs from `:156` to `:181`; the `truth` and return lines are at 179–180. | nit |
| 2.7 | m:103: `PROTOTYPE1_SPEC.md:25,34` for "$n=1000$ and $4000$" | $k=2$ and $\tau=0.5$ are at `:25`; VS/S and Gaussian at `:34`; $n$ at `:35`. | nit |
| 2.8 | m:102: `common_extreme.R:23–44` for the joint-study levels | Lines 23–44 are the generator `simulate_extreme`. The six levels are not there. "The response depends only on (seed, baseline, noise)" is at `:22`. Two copies exist (`Extreme_Individual/`, `Extreme_Joint_Sampler/`), and the path does not say which. | nit |

### 3b. Citations checked and found as cited

**Paper sections**

| Citation | What is there |
|---|---|
| `simulations.tex:7` | $u_i=i/n$, $n=500$ |
| `simulations.tex:9–12` | VS and S |
| `simulations.tex:14` | the three families, "the component variance as second argument", $Q_\tau=f+F_u^{-1}(\tau)$ |
| `simulations.tex:19` | the five levels, IG(0.1,0.1), the two Gamma rates, 100 replications |
| `simulations.tex:92` | the six joint levels, the same data |
| `scalability.tex:8` | $250$–$4000$, $k=2$ |
| `numerical.tex:2` | "In every example the order is $k=2$" |
| `appendix_simulations.tex:5` | $k=2$ |
| `appendix_simulations.tex:80–83` | four upper levels |
| `air_simulation.tex:7` | a different design |
| `appendix_assumptions.tex:30` | $1.596$, $11$, $0.5642$; "33 combinations" (W7) |
| `appendix_assumptions.tex:34` | the caption's four analytic suprema |
| `appendix_assumptions.tex:42–52` | all 66 printed margin entries match the parentheses of Table 3 |
| `appendix_assumptions.tex:57` | W1: last sentence "Assumption B would fail for a design that reaches $b<1$"; W4: $s(u)\in[0.25,0.5]$; W6: "distance at least $1-\tau$" |
| `appendix_assumptions.tex:61–77` | $n=16{,}000$; all 12 printed $V^*$ values match Table 4 |
| `appendix_assumptions.tex:79` | $0.17$–$1.22$; "$9.5$ and $45.1$" |
| `theory.tex:23` | "$\sigma=1$ … both theorems cover any fixed $\sigma$" |
| `theory.tex:56–66` | `thm:main`, "any fixed $\sigma=\sigma_0>0$" |

**Generator** (`method/individual/Individual_Sampler_PMALA_Augmented.R`)

| Line | What is there |
|---|---|
| `:153` | `xs <- x/n` |
| `:157–158` | the signals |
| `:160` | mixture, `rnorm(1, ∓.2, sqrt(.5))`, weight `xi` on the negative mean |
| `:164–165` | Beta |
| `:167` | $s$ |
| `:170` | `truth = baseline + q` |
| sampler `:83` | `order <- 2L` |

The joint and E-21 copies have the same laws; the claim "the generator is the same in every copy compared" holds as far as laws go.

**Engineering**

| Citation | What is there |
|---|---|
| `SF_SPEC.md:32`, `:40` | $k=2$ |
| `SF_SPEC.md:62–80` | $\sigma_{\rm or}(1000)=0.133030$ and $\sigma_{\rm or}(4000)=0.132993$ at `:68`; the quote "No claim is made about a single σ₀ sequence across n" at `:71`; the formula $\frac12\sqrt{2/\pi}\,n^{-1}\sum_i s_i$, which agrees with m:128 |
| `dc1.R:3` | $k=2$, side table $k=1,3$ |
| `dc1.R:14` | `SIG0 <- 0.15`, "E-21 fixed-sigma arms DET / V-a′" |
| `dc1.R:14–27` | the $V^*$ loop |
| `dc1.R:49` | the analytic limit $\frac12\sqrt{2/\pi}\cdot\frac13=h_{1/2}$ |
| `PILOT_V2_SPEC.md:57` | order 2 |

**T-11 at cf5d81e**

| Line | What is there |
|---|---|
| `:121` | the quote "the paper's simulation designs have all moments, so they satisfy (M)" (verbatim apart from `\textup`) |
| `:388` | V-a′ at $\sigma_0=0.15$ |
| `:446–452` | (M) as quoted at m:406 |
| `prop:moment`(a) (`:473–476`) | $H=2+H_0$, $C_H=2H_0$ |
| `:820` | "the designs … have all moments" |
| `:1096–1107` | the design table; "grid estimates" |
| `:1101` | the (M) row |
| `:1103` | "$0.133$ on average"; "$\sigma_0=0.15$ of V-a′ and of the deterministic control" |
| `:1136` | "$\approx7.3\times10^3$" |
| `:1140` | V-a′ at $0.15$; the onset sentence |
| O2 (`:121`, `:196`) | the paper's designs with $\sigma$ learned, no floor: OPEN |

**PHASE_A_FINAL** (lemma, proposition, corollary, definition and remark share one counter; the R2 items have their own)

| Citation | What is there |
|---|---|
| Definition 3 | `def:T`, as restated at m:318 |
| Lemma 4(a), (b), (c) | `lem:T`, as restated at m:318 and m:411 |
| Lemma 2(f) | `lem:forms`(f) |
| Proposition R2.2 | `prop:three`; $H<b(\kappa)$ holds, $H>b(\kappa)$ fails |
| "menu rows 5 to 7" | `:96` |
| "Phase A, Section 1" | unit-scale constants $(L/\sigma_0,\sigma_0\underline f,\sigma_0\overline f)$ and $\bar V/\sigma_0$ |
| Internal names | Theorems I and II, $\Lambda3\mathrm H$, $\Lambda3\mathrm S(H)$, $\Lambda3\mathrm S^\infty$ |

**Other sources**

| Citation | What is there |
|---|---|
| OWNER_RULES O16 (`:56`) | "default trend order is k = 2"; "T21 theorems need k ≥ 1" |
| `TABLE7_MARGINS_FIX.md` | four cells corrected (three Beta suprema, one mixed); "rounded to the nearest printed digit"; "A nearest-rounded f̲ can exceed the true infimum" |
| CD request `:24` | "$|y_i-\theta^*_i|\le1$" |
| `ROUND_LOG.md:271` | the blindness note |
| `divergence_sol.md` | COMPATIBLE, no incompatible verdict in any of the 66 cells, the list of 18 rows |
| Commits | `5a13ca0`, `112d111` and `f05f486` exist, with matching subjects |

---

## 4. Scope rules (check 3)

| Rule | Result |
|---|---|
| (a) $k=0$ labelled "outside the theorems' scope (informational only)" everywhere | **Fails at six places**: M1. |
| (b) $k=2$ attributed only to O16 and the design sources | **Passes.** $k=2$ is cited to O16 (m:75, m:86, m:103, m:255, m:473) and to the design sources (Table 1). There is no "Felipe confirmation" anywhere in `merged.tex` or `unification.md`, and u:5 says "not attributed to anyone else". The only "Felipe" string is the FELIPE_IDEAS path on the names (m:86). |
| (c) Paper-facing names; "hard floor" and "soft floor" appear at most in one parenthetical mapping | **Passes in `merged.tex`.** Neither string occurs, and the single mapping (m:86) uses the symbols $\Lambda3\mathrm H$ and $\Lambda3\mathrm S$. Nit: u:5 contains both strings, in the sentence asserting their absence. See also M3 (citation) and 1.6 (the name used for the exponential form). |
| (d) Nothing implies ALD-generated data | **Passes.** m:84: "the data are never assumed to follow the working likelihood … every probability … under the true law"; m:457: "a working model only". |
| (e) The summary paragraph does not suggest that the paper's configuration is covered | **Not affirmatively met**: M2. |

## 5. Labels (check 4)

| Rule | Result |
|---|---|
| No entry marked council-checked | **Passes.** m:52, m:495, u:3 say so explicitly. Nit: "is verified" (m:331), "confirmed" (W2, m:466) and "Confirmed by two independent arguments" (W7, m:471) describe proposer derivations. "Derived in both proposals (pre-review)" would avoid any reading as a check. |
| Grid values labelled "numerical estimate" | **Passes in the tables and body:** Table 3 caption, Table 4 column "num.", m:63, m:73, m:238, m:297, m:467. **Fails in the summary paragraph**: M5. Minor unlabelled mentions: "the printed $7282.8$" (m:269) and "the printed minimum $0.17$" (m:484). Labelling them would be tidy; not required. |

---

## 6. Counts

| Class | Count | Items |
|---|---|---|
| Must-fix | **5** | M1–M5 |
| Should-fix | **10** | 1.1–1.8, 2.2, 2.3 (1.3, the onset clause, can be fixed in the same sentence as M2) |
| Nit | **9** | 1.9, 1.10, 2.4–2.8, the "verified/confirmed" wording, the floor strings in u:5 |
| Citations checked and found as cited | ~60 file:line places | §3b |

**Must-fix list.**

1. **M1:** label $k=0$ "outside the theorems' scope (informational only)" at m:103, m:436, m:509, m:511, u:32, u:60.
2. **M2:** add to the §8 summary paragraph that prior conditions are not verified and that the paper's own configuration (learned $\sigma$, untruncated Gamma) is covered by neither theorem; add the onset clause too (1.3).
3. **M3:** cite the naming decision to `FELIPE_IDEAS_2026-12-03.md:73–75` (or ROUND_LOG:276), not "OWNER_RULES T27", in W9 (m:473) and u:5.
4. **M4:** label of Lemma D3 (m:191): "reproduce all 22 printed Beta entries" is contradicted by the document's own $1.1951$ against the printed $1.19$ at $\tau=0.96$.
5. **M5:** §8 summary paragraph, "numerically at most $1.22$": relabel it a numerical estimate, or give the certified bound.
