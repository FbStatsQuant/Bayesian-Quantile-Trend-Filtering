# T32 round log (Theory head; dates follow the commit calendar, CT)

## Round 1
- **Sun 2026-12-06.** Task written: `rounds/R1/PROPOSAL_TASK.md`. It follows the T31 route and forbids the condition-then-mix route.
- **Proposers spawned** (standing, blind; command 337628d8):
  - Fable on CT: `thread:delegated-task:command%3Amcp%3A337628d8-b2e2-42a6-b063-f915ae5089e9%3Adelegate-task%3Ab1344b56-4a49-48fb-bba3-8eda823e8333`
  - Astra on codex: `thread:delegated-task:command%3Amcp%3A337628d8-b2e2-42a6-b063-f915ae5089e9%3Adelegate-task%3A9f3f9cc2-7492-4909-8b20-afbf0ac649eb`
- **Proposal A in.** `rounds/R1/proposal_astra.{tex,pdf}`, 4 pp, self-labelled. The proposal from the other proposer is pending.
- **Proposal F in.** `rounds/R1/proposal_fable.{tex,pdf}`, 15 pp, self-labelled. It uses level-specific κ_j (the merge should confirm). Sol next.
- **Sol: COMPATIBLE.** Conflicts: the scope of κ (level-specific vs common), the Lemma cond label, and the onset dependence. Merge sent to the CT Fable: `rounds/R1/MERGE_TASK.md`.
- **Merge in.** `rounds/R1/merged.{tex,pdf}` (15 pp) and `unification.md`. Theorem J is stated for a common κ. Level-specific κ_j is a remark (single-proposer F). Lemma cond is labelled EXISTING, adapted. The n₀ dependence is listed, including a possible τ-dependence through n_I. cor:tv is unclaimed. The merged text cites paper/ at 4257cdc, because the W17 edits to theory.tex are uncommitted. Sweep next.
- **Sweep in** (`rounds/R1/sweep.md`): 3 must-fix, 4 should-fix, 5 nits. All scope rules pass and all citations exist. Must-fix items:
  - S-1: the summary drops the σ factor in M;
  - S-4: lem:bias and lem:jc are missing from the list of EXISTING inputs;
  - S-5: Remark 12 has no label.
  A narrow correction pass by the merger follows.
- **Correction pass done** (unification §6): all 12 sweep findings fixed. **Council task written; council launched next.**
- **Council launched** (exhaustive; blind; command 0e14e14d). Members: Fable on CW `…6968b3af…`, Astra `…3143c170…`, Neon `…cc1e5fde…`.
- **Council in.** No fatal or major claims; all three reviews say accept with minor fixes.
  - Fable: F1–F4. Astra: A1 onward. Neon: N1–N6.
  - Overlaps: F1/N1 (W′ = W attribution); F2/A1/N5 (Theorem 1 onset is τ-free; three reviewers).
  - Astra A4: the flat prior on the order cone has infinite mass, but the posterior is proper.
  - Judge next.
- **Judge ruled** (`rounds/R1/rulings.md`).
  - **Tally:** 15 distinct points; 11 SUBSTANTIATED, 4 NITPICK. No claim touches the bound, the constants or the proof.
  - **Fixes:** X1–X11. X1 is non-trivial: n₀ depends on the levels only through their minimum spacing. X2–X11 are trivial.
  - **Check list:** complete.
  - **Readiness:** READY after a fixes-only R2.
## Round 2
- **FIX_TASK:** both proposers fix blind, X1–X11 only.
- **Fix A in.** `rounds/R2/fix_astra.{tex,pdf,md}`, 17 pp. The X1 proof is at l.391–395, labelled fix-introduced. Fix F is pending and blind.
- **Fix F in.** `rounds/R2/fix_fable.{tex,pdf,md}`, 18 pp, 22 hunks, all at ruled lines. The X1 justification is at l.391–422, labelled fix-introduced. Sol next.
- **Sol: COMPATIBLE** (X1 COMPATIBLE; X2–X11 LOW; no out-of-scope edits). Merge sent: `rounds/R2/MERGE_TASK.md`.
- **R2 merge in.** `rounds/R2/merged.{tex,pdf}` (17 pp) and `unification.md`. The combined X1 paragraph is at l.390–404, and four pieces of its wording are the merge's own. 23 hunks against R1. Sweep next.
- **R2 sweep in.** Ruled edits match character for character, with no unlisted changes.
  - **Must-fix (merge-introduced citation errors in the X1 paragraph):** F1, a wrong W16 citation for the constants; F2, "no other occurrence of τ" is false.
  - **Flags for the council (in the judge's exact wording):** F3, "only through" three vs four ways τ enters; F4, "confirmed by R1 council" vs the header saying nothing is reviewed.
  - **Next:** a narrow correction pass for F1, F2 and unification §2.
- **R2 correction pass done** (only l.402–403 changed; unification §7). **Fixes-only council task written; council launched.**
- **R2 council, partial.**
  - **Astra:** X1–X11 all RESOLVED; ready for sign-off. Five minor fix-introduced claims: A1 (= F3), A2 (endpoints for t < 0), A3 (score-moment account), A4 (= F4), A5 (ordering mass of a replacement prior).
  - **Neon:** all RESOLVED; ready. N1 (= F3), N2 (= F4), N3 (endpoints; cited lines).
  - **Fable (CW) FAILED on its usage limit** (resets 11:20 CT). Per P3, Theory waits for the reset and does not switch provider. The CW Fable review is re-sent after the reset; the judge follows.
- **R2 council complete.** The CW Fable re-run gives: all RESOLVED and ready. Its claims are F5 (= F3/A1/N1) and F6 (= F4/A4/N2), both minor, with replacement sentences.
  - **Blindness note (head's error).** My commit subject 95f1589 summarised the other reviews' verdict ("all resolved, minor fix-introduced items"), and the CW Fable saw it in git log. It says it read nothing further.
  - **Next:** the judge.
- **Felipe's CP-only order (via HQ).** The first R2 judge was cancelled. The R2 Fable council review is re-run on CP as a fresh instance (`council_fable_cp.md`, command 0b2d9619 `…790236be…`); the CW review is superseded. A fresh CP judge is re-spawned after it lands. Any further proposer or merger work goes to a fresh CP Fable, not the CT thread.
- **HQ ruling (option b).** The CP Fable re-run (790236be) finishes. A fresh CP judge then rules on `council_fable_cp.md` plus Astra and Neon. The CW review is superseded and is not given to the judge.
- **Sign-off deliverable (HQ, Felipe order 12-06).** Theorem J goes into the paper (W18, done by Writing with Fable on CP). At sign-off, meaning a clean R2 judge plus close-out fixes applied and checked, send HQ "T32 signed off" with the final proof path, its commit hash, and the exact statement for Writing to use. Answer Writing's questions through HQ.
- **W18 prep (HQ/WD): Lemma cond self-containment.** Checked in R2 merged.tex: Lemma cond (l.410–419) and Lemma gap (l.421–431) are each stated with a complete proof inside T32. Lemma cond uses only Lemma tp and eq:tp; Lemma gap uses only Assumption B. Neither depends on the 4257cdc text, and the current paper tree has neither label. Close-out item (provenance only): add to both status lines that the source proof was removed from the paper in W17 and that the T32 proof is complete as written. The R2 judge or checker sees this edit.
