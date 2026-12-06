# writing/

Working records of the Writing department. The manuscript itself is in `paper/`. This folder holds each Writing task's brief, drafts, reviews and reports, one folder per task. Working rules for every department are in `engineering/README.md`.

Writing edits the paper only on HQ's instruction. Theory results reach the paper through HQ. Lean's corrections are tracked in `lean/notes/PAPER_CORRECTIONS.md`, and the theorem statements in `theory/THEOREM_INDEX.md`.

## Tasks

| Task | Folder | What | Status (2026-12-02) |
|---|---|---|---|
| W-01 | `W01_Statements/` | Statement drafts for the learned-σ program (11-23) | Historical. The paper's scope was limited to fixed λ and σ on 11-24 and 11-25 |
| W-02 | `W02_Theorems/` | "The theorems, as proved on 23 November", from `theory/ALIGNMENT_MEMO.md` | Historical, superseded by the paper and `theory/THEOREM_INDEX.md` |
| W-03 | `W03_Theorem/` | The audited single-level theorem, the source of Section 3's mathematics | Historical. Section 3 and Appendix A are now authoritative |
| W-04 | `W04_Paper/` | Voice pass on the whole paper (11-24) | Done. `STYLE_GUIDE.md` is still the style reference for every paper edit. `INCONSISTENCIES.md` is the open-items log, with a status check on 2026-12-02 at its end. `VOICE_REVIEW.md` is a record |
| W-05 | (no folder) | Theorem 2 and Section 3.3 text in the paper | Done, signed off by Theory (5d5eb81) |
| W-06 | `W06_E17/` | E-17 paper patch (b₀ = 10⁻⁵) | Closed, NOT ADOPTED (11-26). The patch must not be applied |
| W-07 | `W07_Appendix/` | Rebuild of Appendices C, D and E | Done (last 66094be). The main-text items in `C_REPORT.md` were resolved later, as checked on 2026-12-02 |
| W-08 | `W08_Repo/` | Public-repo arrangement and the root `README.md` | Done (9ed57f5). Later prose fixes are under W-10 |
| W-09 | `W09_Thm1_Guide/` | Reading guide to the proof of Theorem 1 (19 pp) | Done (b05be37). Statements still in step: Theorems 1–2 and Appendix A are unchanged since its check at 9ed57f5. The 12-02 wording changes in §3.4 and Appendix B (W-10) touch only its §3.4 paraphrase, which was updated on 12-02 |
| W-10 | `W10_PC_Review/` | PC review round and audit fixes (2026-12-02): build check, Lean corrections, theorem index, README prose, `CITATION.cff`, HQ-approved paper fixes | Paper fixes done (8e69a59 … 0f03379). Open items are listed in its README |
| W-11 | `W11_Compliance_Matrix/` | T21 compliance matrix (16 pp): every hypothesis of Theorems 1–2 and `cor:A1L` against the data designs, priors P1–P6, σ and the code, each cell proved / empirically verified / gap with its source. Writer Fable 5.2 (claude-personal); reviews by Astra (codex, correctness) and Neon (antigravity, clarity); writer's rulings in `REVIEW_LOG.md` | Done 2026-12-04 (Felipe's go via HQ) |
| W-13 | `W13_Theorem2_Doc/` | Stand-alone note on Theorem 2 (lower-tail condition), 33 pp: assumptions, statement (R03 form), proof sketch, dependence graph, and appendix A1–A3 from TD dossier T21-LT-CHECK, with one GAP (learned σ with P5/P6, E32). Writer Fable 5.2 (Claude Third); clarity review by Neon (antigravity); rulings in `REVIEW_LOG.md` | Done 2026-12-05, except the ED J1/J2 tables (marked slots in A1/A2) |
| W-14 | `W14_Theorems_Doc_Neon/` | Writer experiment (Felipe): a short document on Theorems 1 and 2 (8 pp): assumptions, priors P1–P6 at their defaults, both statements, a proof breakdown with a dependence graph for each theorem; fixed σ₀ only (T29/T30). Written by Gemini 4 Neon (antigravity), with one GPT-6.2 Sol (codex) correctness check | Done 2026-12-05. Felipe compares it with W13 and chooses |
| W-15 | `W15_Theorem1_Statement/` | A statement-only note on Theorem 1 (support condition) for Felipe's advisor meeting (4 pp): the model, the assumptions on the truth and the likelihood, the prior conditions, P2 with its defaults and a "Why truncate?" paragraph, and Theorem 1 as in PHASE_A_FINAL Theorem I. Written by Gemini 4 Neon, with one GPT-6.2 Sol correctness audit | Done 2026-12-05 |
| T21 brief | `T21_Brief/` | Brief for Felipe on the T21 natural-prior result: assumptions and Theorems I–II (5 pp), from T21 R1 `merged.tex` and `rulings.md`. Written by Fable 5.2 on claude-personal, checked by WD (`CHECK.md`) | v1 done (a25dfe8, 12-03). v1.1 HELD until HQ's go after the R2 judge rules: align X1 (t_n) with R2's ruled form, add the ramp-Pareto default α, add the class-free Λ3S form. Same writer and check discipline |

## Waiting for HQ

- **T-11, random λ.** Theory's write-up (`theory/T11_Random_Lambda/WRITEUP.tex`) is PRE-REVIEW. It must not enter the paper until a review round comes back clean and HQ routes it.
- **R03, Theorem 2 presentation in the paper (queued; W12).** Felipe's directive via CD (`communications/requests/2026-12-04_R03_WD_theorem2_presentation.md`). Put (T)$(H,t)$ in Theorem 2's hypotheses, promote form (i) to the headline, move the A/B-only bound to a remark, and add a remark that (T) holds for the simulation noises (T21-APPX-1, DC1). Done in the T21 brief as v1.2. The paper version waits for the paper write-up (T28). Do not edit `paper/` until HQ routes it.
- **Open paper items.** These are listed at the end of `W04_Paper/INCONSISTENCIES.md`. Items that touch mathematical content or Section 3 wording go to HQ; Writing does not change them on its own.
