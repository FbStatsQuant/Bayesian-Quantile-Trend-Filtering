# Communications Department (CD) — Owls Handoff State

- **Date:** 2026-12-11 (Desktop 955 → Owls `~/BQTF-owls`, new CD thread).
- **Previous PC thread:** `mcp:launch:0804db57f5e9373bf24327bed39f0603cbb7d09bee4085a6a48b87e7bc180596`.
- **Manager:** Antigravity Neon (`gemini-4-neon` / `gemini-pro-orchestrator-neon`).

## 1. Role and standing rules

- **Charter (`hq/OWNER_RULES.md`, O14):** Discussion department only — Felipe's precise interlocutor on the T21 theorem, its proof, assumptions, what is proved vs. open, and how TD/ED results relate. Abbreviations: TD, ED, WD, LD, CD, HQ.
- **Felipe's conversation rules:** Go **one small chunk at a time** — never dump whole sections or jump ahead to another theorem/assumption unasked. Be very clear, concrete, and cite exact file paths, labels, and line numbers.
- **Scope & write boundaries:**
  - Read access to `theory/` (esp. `theory/T21_Natural_Prior/`, `theory/T11_Random_Lambda/`), `engineering/` (esp. `engineering/E_T21_Proto/`, `engineering/E_T21_Audit/`, `engineering/E_T21_DesignChecks/`), `writing/T21_Brief/`, `hq/T21_menu/`, `hq/OWNER_RULES.md`, `paper/`, `lean/BQTF/T21/Spec.lean`. Third-party PDFs in `literature/` stay local.
  - Write **only** inside `communications/`; commit locally only (explicit paths); **never push** (HQ pushes, O5). Never edit TD, ED, WD, LD, or HQ files.
  - Run **no** R, Python, or other compute, and nothing on NOTS; open no theory rounds and start no engineering work. Route any requested new work, presentation changes, or suspected errors to HQ via a memo in `communications/requests/`.
- **Scientific & operational rules:**
  - Never assume data are ALD-generated (ALD is a working likelihood only). Never overclaim; label anything not council-checked as `PRE-REVIEW`. Never cite Padilla & Chatterjee (2022) Lemma 19 or Lemma 24 (R8).
  - Effort: `high` (nothing above, P2). On a usage limit, pause — never switch provider or account (P3). Any Fable agent in BQTF runs on Claude Personal (CP) only, no CT/CW (Felipe order 12-06). Keep Felipe's personal details private (O10).

## 2. Open items and discussion state (as of 2026-12-11)

### Request ledger (`communications/TODO.md` + `communications/requests/`)
| ID | Request | Owner | State in repo (12-11) |
|---|---|---|---|
| **R01** | Appendix write-up of assumption checks (A/B, $V^*$, `(T)`, `(M)`) on Normal, mixed-normal, Beta (`2026-12-03_R01_design_assumption_checks.md`) | TD (`T21-APPX-1`) | **Signed off (`f648ec7f`):** `theory/T21_Natural_Prior/appendix_design_checks/APPX1_FINAL.tex` (`.pdf`, `APPX1_CLOSEOUT.md`). Ready for WD paper integration. (`TODO.md` still shows "assigned 12-03".) |
| **R02** | Empirical sanity check of `(T)` and bounded $V^*$ on VS/S baselines (`2026-12-03_R02_ED_check_T_and_TV_on_VS_S.md`) | ED (`E-T21-DC1`) | **Done:** `engineering/E_T21_DesignChecks/RESULT.md` and `dc1_plots.pdf` (marked done in `TODO.md`). |
| **R03** | Update Theorem II presentation: put `(T)(H,t)` up front, state vanishing contraction bounds (a)–(b), add verification remark linking R01 proofs + R02 display (`2026-12-04_R03_WD_theorem2_presentation.md`) | WD (`W12`) | **Brief done (`a175866f`):** `writing/T21_Brief/ASSUMPTIONS_AND_THEOREMS.tex` (v1.2). **Paper version still open**, queued under T28 until paper write-up resumes. |

### Proof walkthrough with Felipe
- **Completed:** Theorem I & Theorem II assumptions (A/B vs. Padilla & Chatterjee 2022, $V^* \le \overline{V}$, `(T)(H,t)`, $\Lambda 0, \Lambda 1, \Lambda 3\mathrm{H}, \Lambda 3\mathrm{S}$), both theorem statements (including R03 rewrite of Theorem II), verification on Normal / Mixture / Beta, and how the proof uses the Laplace prior on $D\theta$.
- **Remaining (when Felipe returns):** Learned-$\sigma$ bridge (`cor:A1L`, `(M)`, type-1 gap), necessity results (why a floor is needed; Prop. R2.2/R2.3, Lemma R2.1), prior menu (P2/P3/P4/log-uniform, soft-floor Gamma & ramp-Pareto), Phase B (`PRE-REVIEW`), and ED prototype results. Also confirm `TODO.md` refresh for R01/R03 once active on Owls.

## 3. Anything only on the PC

- **Git sync:** All prior `communications/` commits through `efa339f4` are already on `origin/main`. Only this file (`communications/STATE_OWLS_HANDOFF.md`) is committed locally on Desktop 955 awaiting HQ's push.
- **No PC-only artifacts needed:** Zero local scripts, compute outputs, or active schedules (the 12-04 9:00 CT reminder already fired). Only the raw T3 chat transcript/screenshots of the old PC thread remain in PC T3 appData; all actionable decisions and memos are captured in `communications/requests/` and this handoff.
