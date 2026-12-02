# T-11 round R4 · Reviewer 1 (Fable)

Reviewed: `rounds/R4/base/WRITEUP_3a720ee.tex` (frozen copy). Line numbers refer to that file.
Read first: `R4_TASK.md`, `REVIEWER_BRIEF.md`, `rounds/R3/rulings.md`, my own R3 review. Under `rounds/` I opened nothing else.
No interpreter was run (no R, no Python). All numbers are hand arithmetic.
No proof uses a lemma of Madrid Padilla and Chatterjee (2022).

**Result in one paragraph.** I found no mathematical error, no dishonest label and no overclaiming frame. All three R3 fixes resolve their points, and the four advisory corrections are applied correctly. I file 1 claim, minor: one sentence of the DET-oracle item (line 1219) keeps a figure that the plan's log has withdrawn and that the same item now contradicts. It is a quoted, directional, empirical item, and nothing depends on it. It is of the same kind as R3 F3 and A7, which the judge ruled nitpicks; I report it because the line is in this round's first scope item and the sentence is false as it stands.

**How I found the changed text.** A line-number-only `git diff --no-index` of the R3 base against the R4 base, as the task allows: 14 hunks (lines 61–62, 64, 126, 136, 1148, 1155, 1201–1203, 1219, 1236, 1394, 1467, 1494, 2933, and the new Appendix F, 2993–3020). I read every changed line, with a word-level diff of those lines only.

---

## Part 1. The lines changed since R3

| Change (lines) | What I checked | Result |
|---|---|---|
| "Exactly" (1394, 1494) | Both now say "with no extra factor", as an upper bound. No other "exactly" refers to a rate of `thm:V1` (searched). | OK |
| Polynomial-truth sentence (126, 1467) | Scoped to the beta-prime prior; called a pointer, not written out, without a label; the remark (615) is unchanged. The added sentence on Gg is true: Gg has L1, and L2 on the working-order rows (`lem:grow`(a)); a polynomial truth lies on those rows; `lem:grow`(c) gives it no rate faster than n^{−1+1/(2r)}. | OK (see note 1) |
| `lem:grow`(c) scope sentence (1236) | "Lemma grow(c) itself does not apply under A and B: its proof uses the exact specification." It no longer denies that a lower bound exists. No other sentence denies it (searched "no lower bound", "there is no"). | OK |
| Onset paragraph and table (1148, 1155) | The second `lem:den` entry is printed as a crossover, with "n =" and "n ≈". The omitted term at the crossover is 8C_sb/(σ₀κ·n) = 8^{−3/4}·C_sb^{−1/4}·(σ₀κ)^{3/4} = 0.210 × 2.41·10⁻⁴ = 5.1·10⁻⁵·C_sb^{−1/4}. The refined first threshold is "about 10⁴ (at κ′ = κ)"; I get 9.7·10³. The comparisons: 2.5·10⁹/1.05·10¹⁰ = 0.24; 250^{1/1.1} = 151. The `cor:A1L` entry (10¹⁶) is in the comparison; it exceeds the crossover unless C_sb^{5/4} ≥ about 10⁶, so "also depends on C_sb" is right. "Which step binds is not determined by this table" is right, because the localization entry is a lower bound. The conclusion (the onset is far above the grid) stands. | OK |
| DET-oracle wording (1201, 1219) | "In three of the four comparisons, and somewhat higher on VS at n = 250": 0.0161 against 0.0137 to 0.0141; the other three oracle means are inside their ranges. "About 11 to 150 times" is the log's corrected figure (`ENG_THEORY_PLAN.md`, line 441); 0.153/0.0137 to 0.0141 gives 11 on VS at n = 250. | Row 3 of the table: OK. Line 1219: **one stale sentence remains (claim 1).** |
| Separability parentheticals (136, 1202, 1203) | "(the plan's judgment; no calculation here)" in the three places. | OK |
| Title, Status, Appendix F (61–64, 2933, 2993–3020) | The record matches the changes, with one omission (claim 1, second part). | OK otherwise |

## Part 2. The R3 fixes

| Fix | Resolved? |
|---|---|
| 1 (F1: finish R2 Fix 11) | Yes |
| 2 (F2: scope of the polynomial-truth sentence) | Yes |
| 3 (A1: do not deny a lower bound for Gg under A and B) | Yes |

Advisory corrections F3, A5, A6 and A7 are applied as the ruling describes.

## Part 3. The whole document

Over R1 to R3 I checked line by line: `thm:A`, `cor:A1`, `prop:P12`, `cor:A2`, `cor:A2P4`, `rem:relaxed`, `rem:kappaV`, `cor:A1L`, `thm:AL`, `cor:A2L`, `prop:moment`, `thm:V1`, `prop:B`, `prop:B1`, `prop:sharp`, `prop:C`, `prop:D`, `prop:L2nn`, `prop:fg`, `prop:tlg`, `lem:grow`, and their lemmas. None of that text changed in this pass.

In this round I read, line by line, the proofs I had not checked before. "OK" means I re-derived the displayed statement.

| Item (lines) | What I checked | Result |
|---|---|---|
| `thm:V2p` (1964–1974) | E Num by Tonelli and (em); the flat integral through H(‖c − c̄(u)‖₂); M = 2(C_E + 1)/γ. | OK |
| `prop:em`(a)–(d) (1976–1996) | (a) m(z) ≥ κ₀H(z) on both ranges; Hoeffding for ∣z∣ ≤ T with ωz² ≤ 4κ₀H(z); the tail case through ℓ(z) ≥ a∣z∣ − ∣Z∣; necessity from the two half-lines. (b) The Hölder convexity of α ↦ log I_α; the Hellinger bound; the bound (∣z∣ + 1/c_a)e^{−c_a∣z∣}. (d) The two-sided expansion and the limit; the conversion σ₀m(z)/z². | OK |
| Two counterexamples (1998–2006) | (1) Density 4 on [−0.1, 0.1]; E e^{−ℓ(10)} ≥ 0.1e⁵; the Laplace variant, 0.1e^{0.4z}. (2) Ratio in (c, 2c]; m(t) = c·d_j·t − c·d_j²/3; m(t) − (2c/3)t² = (c/3)(d_j − t)(2t − d_j); m ≥ 0.16t² on [0, 4u]; γ = 0.035. | OK |
| `prop:minimax` (2302–2317) | Class membership; ‖ψ_j‖² between c₁a² and 1; KL ≤ ½; the bit test with H(a + b) ≤ 4{H(a) + H(b)}; P(N_w ≥ J/8) ≥ ⅛. | OK |
| `prop:knot` (2319–2343) | ⟨g, θ*⟩ ≥ √n/(4^s·s!); the bound on ∣⟨g, θ − θ*⟩∣ on the ball; the Laplace m.g.f. with both branches of t; V* ≥ 1 at s = r by telescoping. | OK |
| `prop:cap`, `prop:bv`, `prop:q1` (2347–2353) | Stochastic order and the Chernoff bound; the stencil counts. | OK |
| `prop:gibbs` (2355–2365) | 𝖺 = [2τ(1−τ)σ]⁻¹ and the inverse-Gaussian mean [τ(1−τ)∣e_i∣]⁻¹; the IG shape a_σ + 3n/2; the density of λ under P4 and its ASIS term; the Jacobian in the ancillary coordinates. | OK |
| `prop:scaleid` (2637–2643) | The four values of s₀f₀: τ(1−τ), 1/(2π), ⅛, 1/32 + T/16. | OK |
| `prop:centre` (2647–2655) | Measurability; r̂_y > 0 by absolute continuity; the two balls intersect; the constant 4(a + 1). | OK |
| `prop:map` (2657–2675) | (b) The coordinate swap and t_n; the separation fact ⟨g, f⟩ = l·r!·(l/n)^r; the IG-scale comparison n^{−r−2} against n^{2−r}. (c) I_m(0) = ∞ iff m ≥ α. (d) I_m(t)/I_m(0) and U(θ̂) ≤ (J_n + log 2)/Λ_n. | OK |
| `prop:station` (2677–2685) | The concave majorisation, both scale treatments; the example with q > p. | OK |

Not re-derived in any round: the constants of (F3), (F4), (F6) quoted from the paper's appendix; the Lean files; the mixed-normal and Beta columns of Table `tab:l4b`.

**Labels, framing, the questions.** Every label is as in the R3 base, where I found them honest. No finite-n prediction is drawn from an asymptotic bound. Every slope status is pending. "Oracle-free" is not used as a description of a result. "Partly true" is correctly argued for Meng's three questions, and the answer to Q2 no longer asserts saturation or exactness.

---

## Part 4. Claims

### Claim 1. The DET-oracle item keeps a figure that the log has withdrawn and that the item itself contradicts

- **Location.** Section `sec:pairing`, paragraph "What has run", item "The DET-oracle arm", first sub-item (line 1219), last sentence: "The rule at c = 1 is 30 to 130 times worse." Second part: the Status paragraph (line 64) and Appendix F (lines 3007 and 3015).
- **Claim.** The sub-item is headed "Quoted from the log". Its first sentence now gives the ratio of the c = 1 rule to the learned arms as "about 11 to 150 times". Its last sentence still gives "30 to 130 times". The two cannot both be right, and the second is the one the log withdrew.
- **Evidence.**
  - The plan's log, `ENG_THEORY_PLAN.md`, line 441: "DET at c = 1 is about 11–150× worse (corrected ~23:50Z; earlier '30–130×' omitted VS n = 250, where it is 11×)."
  - The figures printed in the text: the c = 1 loss on VS is about 0.15 (line 1216; the log has 0.153 at n = 250), against 0.0137 to 0.0141 for the learned arms and 0.0161 for the oracle rule at n = 250 (line 1219). That is a factor of about 11 against the learned arms and about 9.5 against the oracle rule, below 30 on either reading of "worse".
  - Second part. The first sentence of line 1219 gained "largely" and the parenthesis with "about 11 to 150 times" in this pass. Appendix F lists for line 1219 only the wording "in three of the four comparisons" (3007) and says "No other figure is added" (3015); the Status paragraph says the pass makes the listed corrections "and nothing else" (64). So the record omits one edit and one figure.
- **Severity.** Minor. The item is marked quoted and directional, the note "takes nothing beyond the record" from it (line 1223), and no statement, label or conclusion uses the figure. In R3 the judge ruled two points of the same kind (F3, A7) nitpicks.
- **Suggested fix.** Delete the last sentence of the sub-item at line 1219; the first sentence already carries the corrected figure. In Appendix F add to the entry for line 1219: "first sentence: 'largely', and the log's corrected ratio, about 11 to 150 times, in place of '30 to 130 times'", and drop or amend "No other figure is added".

---

## Part 5. Notes that are not claims

1. Lines 126 and 1467: "every prior with L1 and L2 on the rows of Table rates: Gg is the example". Gg has L2 on the working-order rows only (`lem:grow`(a), (d)). The sentence is true with L2 as the text defines it ("for the selected rows"), and `thm:V1` needs L2 only on a row that contains the truth. "On some rows" in place of "on the rows" would remove the other reading. Optional.

No computation is requested.

## Verdict

1. No mathematical error, no dishonest label and no overclaiming frame found; the three R3 fixes resolve their points, and the proofs I had not read before (listed in Part 3) check.
2. One minor point: a stale ratio in one quoted empirical sentence at line 1219, with a matching omission in the record of Appendix F.
3. Recommendation: accept the document; delete the one sentence and complete the record.

**Claims filed: 1 — fatal 0, major 0, minor 1.**
