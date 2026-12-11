# Writing Department (WD): handoff to Owls (PC → Owls, 2026-12-11)

**Role.** WD owns every edit to `paper/`, made only on HQ's instruction (W1); Theory and Engineering send corrections through HQ. The head orchestrates and delegates drafting, review and verification to child agents, then checks, builds, splices and commits. Only HQ pushes. The last paper commit from the PC is `a8062cca` (W24): 80 pp, clean build.

## Standing rules (from hq/OWNER_RULES.md and practice)
- **Paper style (W3).** Cite with `\citet`/`\citep`. A paragraph never opens by repeating the label of the display before it. Define abbreviations once. Math in LaTeX. Say "support condition", never "hard/soft floor". No "P2", repo paths or internal labels in the rendered text. **No asymptotic caveats** (Felipe).
- **`paper/sections/abstract.tex` is read-only** (P15). Felipe wrote it on Overleaf (`dc302937`) and said "do not change it". Before every WD commit, verify that it matches HEAD byte for byte. P14 (W23) allowed abstract edits only for alignment; P15 supersedes that.
- **Overleaf.** HQ pushes to Overleaf only after Felipe confirms the change list, and nothing is pushed while he is away.
- **Commits.** Always commit with explicit paths, `git commit -m … -- <paths>` (E3). The index is shared between departments, and a plain commit picks up other departments' staged files. Never `git add -A` or `git commit -a`. If `.git/index.lock` exists, wait for it to clear; never delete it. A new file needs `git add -- <file>` before a pathspec commit.
- **Compute and children.** Run no R or Python (E2a); LaTeX builds are fine. Claude-model children go on `claude-personal` unless the order names another provider (P13 used CT workers; Neon runs on `antigravity`). On a usage limit, pause and never switch provider (P3).
- **LaTeX pitfalls.**
  - A `%` comment added partway through a line silently hides the rest of that line, and the build stays clean. Check after every edit: `grep -n '[^\\ ]%'`.
  - Concurrent `latexmk` runs in `paper/` corrupt each other's aux and log files. Build in a scratch copy when another agent may be building.
- **Splicing and verification.**
  - Keep theory-file edits behind a math safeguard: a fresh reviewer reads the diff.
  - When tasks run in parallel, split the files (W22 used `parts/T1.tex`, `parts/T2.tex` and `assemble.sh`), let child agents work in drafts and scratch builds, and splice and commit serially.

## Open items
1. **Sections 4–5 and Appendix C still describe the old untruncated prior and earlier samplers.** Examples: `numerical.tex:3`, `discussion.tex:6,8` ("data need not follow the working likelihood", "within a factor of 1.22"), `appendix_pmala.tex` C.6–C.8, the settings table and the "earlier version" checks. They now disagree with Sections 1–3 (W24) and **wait for E39** (κ = 1e-3, n ∈ {500, 1000, 2000}, P16 with the 12-11c amendment). The full list is in `writing/W24_Remove_Old_Prior_Notes/LOG.md` and the mismatch rows in `writing/W18_Joint_Theorem/MISMATCH_LIST.md`.
2. **The "25-point grid" ADMM footnote** (per HQ). It must state how the ADMM penalty was chosen once E39 fixes the production ADMM; HQ has the details.
3. **T35 κ wording** (`theory/T35_Kappa_Rule/NOTE.md`). P16 asks for a brief remark in Sections 2–3 that κ is user-adjustable, and the theory holds for any fixed κ > 0. If a piecewise rule is ever stated, use T35's safe wording: the conditions hold with κ = inf κ_n, the support condition holds at every n, and κ′ must not be reused. With the 12-11c amendment (no n = 4000) the paper uses the single κ = 1e-3.
4. **discussion.tex alignment.** Bring it in line with Sections 1–3 (W23/W24): the working-likelihood remark goes once, in §3, and the 1.22 wording goes. Do this with the Section 4–5 rewrite after E39.
5. **Smaller items:**
   - Felipe's publication picks: the title, keywords and MSC options in `writing/W20_Polish/PUBLICATION_OPTIONS.md`.
   - Strip the provenance comments before arXiv (`writing/W20_Polish/PROVENANCE_COMMENTS.md`: 38 blocks; leave `figures/*.R` out of the upload).
   - The doubtful bibliography items in `writing/W20_Polish/BIB_CHECK.md`.
   - Optional: write I = 2×150 and the full cost formula into App. C (W23 note).

## Only on the PC (untracked)
- **`writing/W17_Paper_Update/drafts/`:** the W17 helper fragments, superseded by commits 1fef7e3 and 64e4368. **Drop.**
- **`writing/W18_Joint_Theorem/paper_draft/`:** a copy of `paper/` at 1d35a4f used for the W18 draft, superseded by 807dcb0 onwards. **Drop.**
- **WD agent memory** (Claude Personal config on the PC). Its rules are restated above: the shared index, the comment-swallow pitfall, the abstract lock, no asymptotic caveats and the Overleaf confirmation.
- Nothing else of WD's is PC-only. The other untracked files on the PC belong to ED or TD (`TH1_B_ref.rds`, `E43_NOTS_Housekeeping/`, `T32 FINAL.aux/.log/.out`).
