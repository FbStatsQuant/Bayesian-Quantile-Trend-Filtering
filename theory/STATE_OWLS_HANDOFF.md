# Theory department: state for the move to Owls (TD head, 12-11)

## Role
Head of the BQTF Theory Department. Theory proves and checks the paper's theory and answers HQ's theory questions. Work arrives from HQ (Felipe's orders come through HQ), and TD reports back to HQ unprompted at every milestone, briefly. TD does not edit the paper unless HQ relays an explicit order from Felipe, as in T33.

## Standing rules (Felipe's, via HQ)
1. **Providers.** Every Claude child runs on Claude Personal (CP); never Claude Work or Claude Third. Fable 5.2 on CP. Astra is `codex` / `gpt-6.2-astra`, Sol is `codex` / `gpt-6.2-sol`, Neon is `antigravity` / `gemini-4-neon`.
2. **Effort.** Every agent runs at high, never above (Claude effort high, Codex reasoningEffort high, Neon thought_level high).
3. **No compute.** No R or Python without Felipe's OK through HQ; LaTeX is fine. No compute on the NOTS login node.
4. **Git.** Commit with explicit paths (`git commit -- <paths>`), because the git index is shared across departments. Only HQ pushes.
5. **Padilla.** Never cite Padilla Lemma 19 or Lemma 24 as valid.
6. **Reviews.** Verify adviser findings yourself. Each review or check is a new delegate. Keep reviewers blind to one another, and keep commit messages neutral so no verdict leaks through `git log`. Don't poll.
7. **Usage limits.** On a usage limit, wait for the reset; never switch provider.
8. **Paper wording.** Add no "only asymptotic" or "n₀ is huge" caveats to the paper (Felipe, 12-06).
9. **Labels.** Label work PRE-REVIEW until a review round comes back clean.
10. **Protocol for new proofs (T23).** Two blind proposers (Fable CP and Astra), Sol for divergence, then a merge, a sweep, a council of three (Fable CP, Astra, Neon) and an independent Fable CP judge. At most 3 rounds; from round 2, fixes only.

## T-tasks
| Task | State | Next step |
|---|---|---|
| T32: joint Theorem J, random λ | **Signed off** 12-06. `T32_Joint_Random_Lambda_Proof/FINAL.tex`; the paper statement is Corollary R (`cor:raw`). Folded into the paper as Theorem 2 (W18). | None. Writing's questions about it come to TD through HQ. |
| T33: full review of the paper's proofs | **Done** 12-06. 0 ERROR and 0 GAP for both theorems. Fixes FIX-1, 2 (amended), 4, 5 and 6 are in the paper at 6c37b59; the verifier passed 16 of 16. | None. |
| T34: line-draw constant c for the E33 air data | **Note filed** (ea3f370a, PRE-REVIEW heuristic). Keep c = 1.1 at τ = .05 and .10. At τ = .01 the calibration argument fails; the proposal is one pilot arm at c = 2.2 in the simulation first. | **Waiting on HQ** to approve the c = 2.2 arm. If approved, Engineering runs it and Theory reads the θ-ESS-per-core-h result. |
| T35: piecewise κ rule (P16) | **Done** 12-11 (3128022c). Answer: yes, with a caveat, using κ = min = 1e-4. Safe wording for Writing is in the note. | None, unless Writing asks. |
| T11 / T21 / T31 | Closed. Records stay in their folders; `T11_Random_Lambda/HANDOFF_STATE.md` is the older full job description. | None. |

**No child agents are running.** Every T32 and T33 delegate has finished. The department is idle under HQ's full stop, apart from one-off questions HQ lifts the stop for.

## Only on the PC
- **Uncommitted:** the LaTeX build byproducts `theory/T32_Joint_Random_Lambda_Proof/FINAL.{aux,log,out}`, which are disposable. Nothing else in `theory/` is uncommitted.
- **No local-only tools.** Builds use MiKTeX and `paper/compile.bat`; on Owls, use the equivalent pdflatex/latexmk passes.
- **Thread ids** of earlier PC delegates (all finished) are recorded in the T32 and T33 `ROUND_LOG.md`/task files. None needs to carry over.
