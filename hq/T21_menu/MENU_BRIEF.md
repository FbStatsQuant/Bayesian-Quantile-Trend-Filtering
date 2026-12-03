# T21 natural-prior track: initial-menu discussion (HQ, 2026-12-02)

Felipe asked HQ to discuss **which priors on λ go on the initial menu** with a Fable adviser and an Astra adviser. This is a discussion memo, not a proof round. Theory has not been dispatched; the full T21 track starts only on Felipe's explicit go.

## 1. Felipe's goal (verbatim intent)

- Identify the **key property** the prior on λ needs for posterior contraction in Bayesian quantile trend filtering.
- Codify it as a **fixed set of assumptions** on the prior that drive contraction (a general theorem), then **prove the assumptions hold for several priors natural to λ**.
- Structural template: his **Large Prior** paper (Ghosal-style conditions satisfied by four priors under different restrictions; the horseshoe is one of several) and **Wei & Ghosal (2020)**, shrinkage priors for logistic regression. Wei–Ghosal supplies the STRUCTURE only. Felipe: "needless to say im not necessarily looking for those exact priors, that is a different statistical model, but serves as an example of what we ultimately want."
- Felipe: "still worth pursuing the optimal but most natural way", even if the sampler has to be redesigned from scratch.

## 2. Felipe's decisions for this track (12-02)

1. **σ is fixed first**, because it is simpler. Learned σ (moment condition (M), cor:A1L) comes later.
2. **A hard floor is acceptable**, but only if the algorithm has a matching implementation that is **invisible or tuning-free** to the user. That means a default derived from n and k, with no knob the user must set. **Also explore** whether the same goal can be met by a prior with **different behaviour and no hard floor**, for example a soft floor where the small-λ mass decays fast enough.
3. **Sampling comes later.** Engineering designs the sampler once there is a good prior set. Do not drop a prior because it is hard to sample. You may add one line on how λ would be drawn.
4. **Noise scope (Felipe):** keep T-11 v1's general noise assumptions A/B (sec:setting). **Never assume ALD-generated data**; none of our cases or simulations are ALD. A no-floor result may add an explicit, mild tail condition on the noise. Flag it.

## 3. Read first, in this order

1. `literature/Large Prior.pdf`: Felipe's paper. Find the prior conditions, and see how each of the four priors is shown to meet them.
2. `literature/Wei_Ghosal_2020_ShrinkagePriorsLogistic.pdf`: the structure of general prior conditions → contraction → verification for named priors.
3. `theory/T11_Random_Lambda/HEADLINE_STATEMENT_TENTATIVE.md`: the current theorem (Theorem A / Cor A1), conditions L1, L3 and window mass, and priors P1/P2.
4. `theory/T11_Random_Lambda/SUMMARY_FOR_FELIPE.md` and `theory/T11_Random_Lambda/THEOREM_SHEET_v2.tex`.
5. Optional: `theory/T11_Random_Lambda/WRITEUP.tex`. Relevant parts are props C/D (some floor is necessary for an unbounded-tail Gamma), prop:P12, cor:A2 and the open items O4/O5.

**Setup in one line.** ALD working likelihood; Laplace prior on Dθ given λ; k-th order differences, r = k+1. The headline rate is n^{-1+1/(2r)}. The current floor is ℓ_n = κ n^{k+1/2}, κ = 1e-4. P1 = Gamma(a0, b0) floored; P2 = Gamma(a0, b0 n^{-(k+1)}) floored. The trouble with an unfloored Gamma is too much mass at small λ, which means under-penalisation and too many effective parameters.

## 4. HQ's conjectured framing (UNVERIFIED; reject or improve it freely)

- **A1** proper, data-free.
- **A2** small-λ control (soft floor): G_n((0,t]) ≤ exp(−C·K(t)), where K(λ) = n λ^{-1/(k+1)} is the effective dimension. A hard floor is the special case where the mass is zero.
- **A3** window mass near the oracle λ (the current floor-order window).
- **A4** a log-flat (heavy) upper tail, for adaptivity across smoothness.

Candidates raised so far:
- P1/P2 (floored Gamma);
- floored beta-prime;
- log-uniform on [ℓ_n, c_U n^{k+1}];
- P4, a Gamma on K(λ);
- Gamma on λ² (Park–Casella);
- half-Cauchy;
- A2, the unfloored growing-shape Gamma (R3 candidate, not proved).

## 5. Your task

Write a memo of at most about 6 pages, in markdown with LaTeX math allowed. It must contain:

1. **The parallel.** In a few lines, how the Large Prior conditions and the Wei–Ghosal conditions map onto the λ problem. Say what plays the role of "prior mass near truth" and what plays the role of "sieve/remaining mass" here.
2. **Your proposed key property and assumption set** (your own, or HQ's improved), stated precisely. Say which assumption you expect to be close to necessary, and why. Cite props C/D where relevant.
3. **The initial menu: 4–6 priors, ranked.** For each prior:
   - the distribution and its parameters, including any n-dependence;
   - whether it has a hard floor, a soft floor, or neither;
   - why it should satisfy each assumption (a sketch);
   - a label: PROVED in T-11 / plausible with sketch / OPEN / doubtful;
   - why it is *natural* for λ;
   - the closest Large Prior or Wei–Ghosal analogue;
   - main risk;
   - one line on how λ might be drawn.
4. **At least one negative example**: a natural-looking prior that fails, and why. This sharpens the property.
5. **Your recommendation**: which 3–4 to prove first, and which to drop.

## 6. Rules (standing owner rules)

- **Do NOT run python, python3, Rscript or R, including version checks.** No NOTS. No compute of any kind beyond reading files.
- Do not commit and do not push. Write only your own output file. HQ commits.
- Stay **blind**: do not read the other adviser's memo in `hq/T21_menu/` until HQ sends it to you.
- Third-party PDFs in `literature/` stay local. Do not copy them anywhere.
- Label every claim honestly: PROVED (in T-11, with its label), sketch, conjecture, OPEN. Do not present a sketch as a proof.
