# T21: pause state, Thu 2026-12-03 (Theory head)

**Why.** Felipe ordered Theory to stop immediately (relayed by HQ). The rounds in flight were **not** finished. Theory is idle until HQ relays Felipe's go.

## Update: Felipe's priorities (OWNER_RULES T27, 5536a4b; O15, O16)
- **B1 is deprioritised and B2 is on hold.** The theory assumes σ known, as in the Large Prior proof. B2 is revisited only if referees ask. The B1 and B2 drafts stay as they are.
- **They are NOT next steps.** The restart procedures below are kept only for the record, for use if Felipe re-opens a track.
- **The focus is Phase A,** in this order:
  1. Felipe fully convinced;
  2. the Lean formalisation;
  3. the design-assumption checks (T21-APPX-1, which continues);
  4. prior compliance.
- **O15.** Nothing beyond T21-APPX-1 starts without Felipe's sign-off.
- **Naming in paper-facing text** (source: `hq/T21_menu/FELIPE_IDEAS_2026-12-03.md:70–75`). Theorem 1 uses the **support condition** and Theorem 2 the **lower-tail condition**, which covers the whole Λ3S family: Λ3S(H) is "at level H" and Λ3S^∞ is "in its strong form". The "hard/soft floor" wording is retired.
- **O16.** The default working order is k = 2.
- **The queued items** below (τ ≠ ½, G-L, O5) are not next steps either.

## Read this first: nothing in Phase B is reviewed
Every Phase B result below (Theorem III, KP, Theorem IV, every per-prior label) is an **adviser self-label**. No council and no judge has seen any of it. The only Phase B step completed is B1's Sol rating, which rates divergence, not correctness.

## Phase A: CLOSED (unaffected)
- Final document: `PHASE_A_FINAL.{tex,pdf}` at 15aa20a, with a clean close-out sweep (`PHASE_A_CLOSEOUT_SWEEP.md`, bb0ce76).
- Status: the assumption set (Λ0, Λ1, Λ3H, Λ3S, (T), (M) ⇒ (T)) and the menu are settled for the headline rate at fixed σ (R2 judge, `rounds/R2/rulings.md`).

## Track B1: KP and the faster rows at fixed σ (`rounds/B1/R1/`)

**State.**
- **Proposals: both in (blind) and committed.**
  - Astra: `proposal_astra.tex`, 9 pp, commit 88ea562.
  - Fable: `proposal_fable.tex`, 16 pp, commit 76cfc39.
- **Sol: done.** It rated the proposals COMPATIBLE: `divergence_sol.md`, commit 1b90a1a. It lists five conflicts:
  - the KP budget;
  - the meaning of "genuinely faster";
  - the reason item 5 fails;
  - item 6's window endpoint;
  - P4 below the threshold.
- **Merge: CANCELLED at the stop.** The task (`MERGE_TASK.md`, 1b90a1a) had just been sent to the standing Fable proposer and was cancelled before it produced anything. No `merged.tex` exists.
- **Not done:** the sweep, the council and the judge.

**Self-labels (unreviewed).**
- **KP.** The two proposals agree in substance: an exponential moment in K at rate b*/2 above the floor, plus a floor term. KP is **not a pure prior condition**: it carries f̲, the margins and H.
- **Theorem III (KP ⇒ faster oracle rows):** NEW, PROVED (self-label).
- **P4:**
  - fixed rate above the threshold: PROVED;
  - fixed default rate: COND;
  - growing rate: PROVED, with a radius factor.
- **P2, P3, log-uniform, item 6:** KP FALSE; COND on L4b.
- **Item 5:** FALSE.

**Restart procedure (record only; NOT a next step under T27).** Re-send `rounds/B1/R1/MERGE_TASK.md`, unchanged, to the standing Fable proposer: `thread:delegated-task:command%3Amcp%3Aa270fa30-55ef-49e9-b2d6-999927baf511%3Adelegate-task%3Af3b5bde8-9ac0-499e-acbd-4528491a5110`. Then run, in order:
1. the pre-council sweep;
2. the exhaustive R1 council (fresh Fable on CP, Astra, Neon), with the check list from `divergence_sol.md`;
3. the judge.

## Track B2: ψ = σλ with σ learned (`rounds/B2/R1/`)

**State.**
- **Astra proposal: in and committed** (`proposal_astra.tex`, 8 pp, commit 6a6b52f).
- **Fable proposal: COMPLETE.** It finished, with a 21-pp PDF, just before the stop order arrived; it is not partial. It is committed together with this file.
- **Not started:** Sol, the merge, the sweep, the council and the judge.

**Self-labels (unreviewed).**
- **Theorem IV:** NEW, PROVED, from **both** proposers, by different bracketing routes:
  - Astra: a log-grid with Hoeffding.
  - Fable: cells of scale ratio 1 + 1/m, also with Hoeffding.
- **Menu.** All four hard-floor priors on ψ qualify.
- **(M) is needed.** prop:B1 is also a counterexample for ψ ⊥ σ.
- **Equivariance.** Both proposers find it exact only jointly with **b_σ → c·b_σ**. A fixed numerical IG(0.1, 0.1) is not equivariant.
- **Default κ on ψ.** Fable recommends 1.5 × 10⁻⁵, for continuity with today's raw floor on the pilot designs; the other option is 10⁻⁴. This is HQ's and Felipe's product decision.
- **No code was changed.**

**Restart procedure (record only; NOT a next step under T27).** Spawn a fresh Sol (gpt-6.2-sol, high) on `rounds/B2/R1/proposal_{fable,astra}.tex` against `rounds/B2/R1/PROPOSAL_TASK.md`. Then follow the protocol:
1. the merge, by B2's standing Fable: `thread:delegated-task:command%3Amcp%3Abee7945d-1db3-4bda-8e44-efda89d5d8a4%3Adelegate-task%3A1d36ed52-f504-4e5a-95d1-79509fc37bc9`;
2. the sweep;
3. the exhaustive council;
4. the judge.

B2's standing Astra is `thread:delegated-task:command%3Amcp%3Abee7945d-1db3-4bda-8e44-efda89d5d8a4%3Adelegate-task%3A47c46b28-635e-4571-9cb2-efe3fd9f3795`.

## Queued, not started
- τ ≠ ½ necessity: a side round between B1's rounds.
- G-L: after B2 closes, or earlier if B1 stalls.
- O5: parked.

## Other open items
- **Engineering's pending reruns.** ED's defensive importance-sampling reruns for P3 and P4 (H02/H03) will be appended to `SIGNOFFS.md` when they are reported.
- **SF-RP kernel.** ED's SF-RP two-kernel mixture is expected for a statement-level check. Answering it during the pause is allowed; starting a review round is not.
- **Phase A wording.** The three optional wording points from the close-out sweep (N1–N3) stand unless HQ wants them applied.

## T21-APPX-1: COMPLETED Fri 2026-12-04 (APPX1_FINAL signed off; see appendix_design_checks/README.md). The restart notes below are historical.

**State at the stop.**
- **R1:** closed. The judge's rulings are `appendix_design_checks/rounds/R1/rulings.md` (X1–X20; "ready for WD after a fixes-only R2").
- **R2:** done up to and including the council.
  - Both blind fixes, Sol (COMPATIBLE), the merge, the sweep and the correction pass are finished.
  - The R2 document is `appendix_design_checks/rounds/R2/merged.tex` (23 pp).
  - The fixes-only council reviews are committed at **e6c23e8**:
    - Fable: 20 RESOLVED, with trivial claims F1/F2;
    - Neon: 20 RESOLVED, with N1, the same r:247 slips;
    - Astra: 16 RESOLVED, plus four minor fix-introduced claims on X2, X11, X17 and X19.
  - All three reviewers say the document is ready for WD.
- **R2 judge:** CANCELLED at the stop. It wrote no output, so no partial rulings file exists.

**Exact restart step.**
1. Re-run the R2 judge on the committed council reviews (e6c23e8): a fresh Fable on CP at high, with the same brief as the cancelled run. The task text is in this thread's record. It gives the inputs `rounds/R2/merged.tex`, `unification.md`, `MERGE_NOTES.md`, `sweep.md`, `council_{fable,astra,neon}.md` and R1 `rulings.md`.
   - Output: `rounds/R2/rulings.md`, with exact fixes stated so that they can be applied verbatim.
2. Run the close-out pass. Apply the judge's exact fixes verbatim, as Phase A did with R3-1, without another round if HQ agrees. Produce the final document at `appendix_design_checks/` root, then run a support sweep on the changed lines.
3. Hand off to WD through HQ, together with the Notes for WD (W1–W9, as ruled).
