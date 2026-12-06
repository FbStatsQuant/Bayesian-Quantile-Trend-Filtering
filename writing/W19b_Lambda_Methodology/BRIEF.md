# W19b: methodology matches the current λ treatment (Felipe, via HQ, 12-06)

**Order:** W19 → W19b → W20.

**Gate:** ED's authoritative spec `engineering/LAMBDA_SPEC_FOR_PAPER.md`, forwarded by HQ. It gives the current choice, code file:line citations and the known paper/code differences. Wait for it.

**Lead:** a fresh Fable 5.2 on claude-personal, high.

## Task
- Align these with the spec:
  - `methodology.tex`: the hyperprior, the λ full conditional, the λ update, Algorithm 1, and subsec:joint;
  - the λ parts of `appendix_pmala.tex`;
  - any λ sentence in the introduction or abstract.
- Re-derive every full conditional or density the paper states, including the interweaving density and the truncation at $\ell_n$.
- Check consistency with the prior of Theorems 1–2 (Prop. 2, the truncated Gamma).

## Limits
- No change to theorem statements or proofs.
- Where the code's current choice differs from what the theorems cover, report it and do not paper over it.
- Where a choice is still open pending selection, write the paper's current choice and flag it for Felipe.
- Numerical sections stay untouched, except for a MISMATCH_LIST entry if needed.

## Deliverable
`writing/W19b_Lambda_Methodology/LOG.md`, recording each change with its spec or code citation; a clean build; a local commit. W20 then runs on top of it.

## Input: `engineering/LAMBDA_SPEC_FOR_PAPER.md` (ad56380). HQ rulings:
1. **Prior and conditional (spec §1–3).**
   - The code's current choice matches the paper: raw λ ~ Gamma(1, n⁻³) on [10⁻⁴ n^{5/2}, ∞), with an exact truncated draw. Keep it.
   - In LOG.md, flag that this choice stays provisional until the selection RESULT.md (spec §3.6 lists what changes if another candidate wins).
   - No text about the candidates goes in the paper, and no "P2" label.
2. **Individual sampler (items 1–7).** The paper describes what the code does, citing the spec:
   - λ is held fixed during the 200 warm-up sweeps;
   - θ starts from the pilot fit;
   - δ is frozen after burn-in;
   - the interweaving step runs on the spline subspace, cycling q = 10/20/40 with the floor. The "interior version" paragraph is the right form, with rate b₀n⁻³ and η ≥ log ℓ_n;
   - the line-draw count rule;
   - the warm-up moves from ADMM to the interior-point solver;
   - σ is reset during burn-in;
   - the residual floor is 10⁻¹⁰⁰.

   Use judgment on which details belong in the main text and which in appendix_pmala.
3. **Joint sampler (item 8), Felipe's ruling.** The paper describes the FLOORED joint sampler, matching Theorem 2:
   - per-level λ_j with the same truncated prior;
   - the uncapped square-root metric with line draws;
   - starts at μ_c ℓ_n;
   - it inherits items 1–5 of the individual sampler.

   ED builds it as E30. Add a MISMATCH_LIST row: "joint sampler code not yet floored (E30); joint runs to be redone with it." Do not describe the current unfloored joint code.
4. **Settings table (item 9).** Its extreme rows say "Sec. methodology" but were run with the old prior and kernel. Relabel them accurately (old prior, old kernel) without changing any number, and add a MISMATCH_LIST row.
