# Owner rules: the BQTF rulebook

This file is the single place where every rule Felipe (the owner) has set is written down, so that any thread on any machine can pick up the work from it. HQ owns the file. The scribe keeps it current.

**How it works**
- When a rule is set, it is added here the same day, with its date and source.
- A rule found elsewhere in the repo is copied here with a pointer to where it came from.
- If this file and an older document disagree, this file wins. Report the conflict to HQ.
- An owner quote in quotation marks is verbatim.

Last updated: 2026-12-02 (HQ, PC).

## 1. Organisation and command

| # | Rule | Set | Source |
|---|---|---|---|
| O1 | HQ on Felipe's PC is the CEO. The PC department threads (Theory, Engineering, Writing, Lean) are the managers of record. The Owls threads are superseded. | 12-02 | Felipe to HQ |
| O2 | Felipe takes questions only when they set the project's direction. HQ decides everything else and reports what happened. | 12-02 | Felipe to HQ |
| O3 | HQ deploys its own advisers (Fable and Astra) as agents inside the HQ thread. | 12-02 | Felipe to HQ |
| O4 | Departments may message each other directly. Engineering and Theory keep a standing direct line. Decisions are copied to HQ. | 12-02 | Felipe to HQ |
| O5 | Push and merge everything, so that every department can see all the information. Only HQ pushes. Departments commit locally. | 12-02, earlier | Felipe to HQ; engineering/README.md |
| O6 | Every rule Felipe sets is written down in the repo (this file), because threads move constantly. | 12-02 | Felipe to HQ |
| O7 | A Haiku scribe continuously updates and organises the repo (§9). | 12-02 | Felipe to HQ |
| O8 | Ask Felipe before reviving any Owls agent. When Owls returns: fetch and reconcile its unpushed commits before any push, tell the old Owls threads to stand down, and pull the Owls checkout before it commits again. | 12-02 | launcher brief |
| O9 | HQ does no math. The analysis belongs to Theory and to the advisers. | standing | HANDOFF_STATE §0 |
| O10 | Treat Felipe's personal details as private. | standing | all briefs |
| O11 | Report progress at every milestone, unprompted and short. Never stay silent for hours while work is running. Never overclaim. Label results PRE-REVIEW until a round comes back clean. | 12-01 | T-11 BRIEF §6; HANDOFF_STATE §2 |

## 2. Providers, models and effort

| # | Rule | Set | Source |
|---|---|---|---|
| P1 | Every Claude agent runs on Claude Third (`claudeAgent_claude_third`) only. This includes Fable (`claude-fable-5-2`) and Haiku. `claude-personal` and Claude Work are banned. Astra and Sol (`codex`) and Neon (`antigravity`) are not Claude and keep their own providers. | 12-02 | Felipe to HQ |
| P2 | Every Theory agent runs at **high** effort and nothing above it: Claude effort high, Codex reasoningEffort high, Neon thought_level high. This also covers HQ's advisers. | 12-01 | ADVISER_BRIEF §7 |
| P3 | On a usage limit, pause until the reset. Never switch provider or account. | standing | all briefs |
| P4 | Opus, Sonnet and Haiku only support the work: typesetting, statement checks, lookups, records. They prove nothing. Fable and Astra do the proving. | 12-01 | T-11 BRIEF §7 |

## 3. Theory review protocol (T-11 and every later theory task)

| # | Rule | Set | Source |
|---|---|---|---|
| R0 | **The same agents are kept throughout the whole process** (Felipe, 12-02): the same two advisers (Fable, Astra), the same three reviewers (Fable, Neon, Astra), the same Fable judge, the same Sol divergence judge, the same Fable unifier, and HQ's same advisers. They spawn no new judges or advisers. Each agent is created once, the first time its role is needed on the PC, and is then continued on its own thread every round. Where any other rule here says "fresh", read it as "the standing agent for that role". Replace an agent only if its thread is unreachable (as with Owls); HQ decides, and records it here. | 12-02 | Felipe to HQ |
| R1 | The cycle: the advisers produce one write-up. Three blind reviewers (Fable, Neon, Astra; not advisers, and the same three every round per R0) review it independently. A judge rules on every claim, substantiated or nitpick, with a one-line reason. The advisers fix every substantiated claim. Repeat. | 12-01 | T-11 BRIEF §5 |
| R2 | Stop only when a round has zero substantiated claims. Nothing is labelled solved before that. "Perfectly worked out" means complete proofs and a clean blind round. | 12-01 | BRIEF §5; ADVISER_BRIEF §8 |
| R3 | **The judge is always Fable**, the same standing Fable judge every round (R0), on Claude Third at high. No other model judges. If Fable hits a usage limit, the round waits. | 12-02 | Felipe to HQ |
| R4 | **Adviser phase between rounds** (applies from the end of R1). (1) The Fable adviser and the Astra adviser (the standing ones, R0) each write their own proposal, blind to each other. (2) The standing **Sol 6.2** (codex `gpt-6.2-sol`, high) judges **how much they diverge, not correctness**: LOW, COMPATIBLE or EXTREME. (3a) If LOW or COMPATIBLE, the original Fable adviser unifies them. (3b) If EXTREME, a separate Fable unifier is used: it is created the first time this happens and then kept for every later round (R0). It unifies everything into one proposal and and may disregard a proposal entirely if it is much worse or incorrect. (4) The unified proposal goes to the reviewers. | 12-02 | Felipe to HQ |
| R5 | A round run on a pre-fix text cannot close the cycle. The stop rule applies only to a round on the finalised text. | 12-02 | HQ ruling (from R2) |
| R6 | Verify every adviser or auditor finding yourself before relaying it. No finding is accepted on the auditor's word. | standing | HANDOFF_STATE §2; T05 THEOREM_B_COMPLETE |
| R7 | SUPERSEDED by R0 on 12-02. The old rule was that every new review was a new agent. Now each review round continues the standing reviewer's own thread, and the reviewers stay blind to each other. | standing → 12-02 | HANDOFF_STATE §2; R0 |
| R8 | Never cite Madrid Padilla & Chatterjee (2022) Lemma 19 or Lemma 24. They fail as stated (T07 breakdown §8). | standing | HANDOFF_STATE §2 |
| R9 | Every assumption must be shown to hold on our simulation designs. | 11-23 | theory/T06_Alignment/L4a_assumption.md |
| R10 | Keep a round log (ROUND_LOG.md) with each review, each ruling and each fix. | 12-01 | BRIEF §5 |

## 4. T-11 (random λ): owner constraints

| # | Rule | Set | Source |
|---|---|---|---|
| T1 | The theorem is the priority of the whole project. Sampler and simulations wait for it. Quote: "i need the theorem worked out first, even if the sampler were dogshit …" | 12-01 | ADVISER_BRIEF §8 (verbatim) |
| T2 | The main target is Felipe's option (b), a prior on λ, and specifically the oracle-free general-noise (A/B) theorem. The template is Madrid Padilla & Chatterjee (2022) Thm 3: "this is the theorem they have to break down bit by bit". | 12-01 | BRIEF §2; ADVISER_BRIEF §8 |
| T3 | Meng's story ("deterministic λ uses oracle info via k; random λ adapts without it") is "critically important". The write-up must say explicitly whether it is true, partly true or false. | 12-01 | BRIEF §1 |
| T4 | The adviser chat (ADVISER_CHAT_2026-12-01.md) wins over any reading of it. | 12-01 | BRIEF §1 |
| T5 | Samplability is a hard rule. θ stays on the unchanged P-MALA proximal step, and every new block is "conjugate or at least samplable" in the same Gibbs sweep, with no extra MH tuning. The write-up states every full conditional and the ASIS point. HQ ruling of 12-02: an exact ARS draw from a log-concave conditional qualifies. | 12-01 / 12-02 | ADVISER_BRIEF §5 |
| T6 | The n^2.5 lead is dropped ("forget about the 2.5 if needed"). | 12-01 | ADVISER_BRIEF §5 |
| T7 | The λ-conditions block and check table are first-class. They are required in the write-up and in every round report, including whether beta-prime meets them. | 12-01 | ADVISER_BRIEF §6 |
| T8 | The frequentist side gets its own section (oracle-free estimator: ball centre, mode, selected λ), with each item labelled. | 12-01 | ADVISER_BRIEF §8 |
| T9 | Deadline: as soon as possible. Hard cap Thu 12-03 evening CT, when the status note for Felipe's Fri 12-04 update to Meng is due. | 12-01 | BRIEF §1, §6 |
| T10 | A proved negative result counts as a result. | 12-01 | BRIEF §2 |

## 5. Paper scope and writing

| # | Rule | Set | Source |
|---|---|---|---|
| W1 | Only Writing edits the paper, and only on HQ's instruction. Theory and Engineering send corrections through HQ. | standing | BRIEF §7 |
| W2 | Paper scope (owner rules of 11-24 and 11-25): the paper states fixed-λ, fixed-σ theorems with upper bounds only. The learned-σ and learned-λ programme stays out of the paper. Pre-review T-11 results stay out until a clean round. | 11-24/25 | theory/THEOREM_INDEX.md |
| W3 | Paper style: no section named "Theory"; citations only via natbib (`\citet`/`\citep`); a paragraph after a displayed equation, table or algorithm does not open by repeating its label; abbreviations are defined once; captions stay short. | ≤11-26 | writing/W07_Appendix/BRIEF.md item 7 |
| W4 | THEOREM_INDEX is kept in step with every Lean correction packet that changes a statement. Each paper change forced by Lean is logged in lean/notes/PAPER_CORRECTIONS.md. | 11-25 | THEOREM_INDEX; PAPER_CORRECTIONS |
| W5 | The repository goes public when the paper is submitted, so the scrub covers every commit, not only the tip. | 11-26 | writing/W08_Repo/PROPOSAL.md item 7 |
| W6 | The E-17 / W-06 b0 = 1e-5 patch is NOT adopted and must not be applied. The paper keeps its current b0 values (decision of 11-26). | 11-26 | W-06; E-15/E-17 |

## 6. Engineering and compute

| # | Rule | Set | Source |
|---|---|---|---|
| E1 | Engineering works mostly on NOTS, inside a single project folder (`~/BQTF`), as before. One BQTF folder per machine. | 12-02; E-12 | Felipe to HQ; engineering/E12_Disk_Reorg |
| E2 | No R or Python compute without approval through HQ, with a measured pilot cost. LaTeX is always fine. Since 12-02, HQ approves on Felipe's behalf (O2). | standing | HANDOFF_STATE §2 |
| E3 | Commit with explicit paths in one command. Never use `git commit -a`, `git add -A` or `git add .`. | standing | engineering/README.md |
| E4 | No absolute paths in repo files. Use repo-relative paths, `$HOME` or environment variables. | standing | engineering/README.md |
| E5 | No file over 5 MB without HQ's OK. Chains, raw draws and raw data never go into git. | standing | engineering/README.md |
| E6 | Task IDs: T-xx, E-xx, W-xx. Commit messages start with the ID. | standing | engineering/README.md |
| E7 | Results and figures from arms that fail the MSE bar stay internal. A package for Felipe is built only for an arm that passes in every cell and works in the joint setting. | 11-23 | engineering/E07_Tuning_Free/sigma_sprint/README_INTERNAL.md |

## 7. Lean

| # | Rule | Set | Source |
|---|---|---|---|
| L1 | Lean theorem statements (Spec.lean) do not change without a statement audit. Only comments and new modules may be added. | 12-02 | HQ ruling |
| L2 | Lean work on T-11 starts only after its statements freeze after a clean round, and then with a statement-only Spec and an audit, before any proving. | 12-02 | HQ ruling, Lean recommendation |

## 8. Open rules to confirm

The scribe lists here any rule it finds in the repo whose source or current validity is unclear, for HQ to confirm or drop.

- (none yet)

## 9. The scribe

- **Who.** A Haiku 5.5 agent on Claude Third, started and tasked by HQ.
- **What it does.**
  - Keeps this file current.
  - Keeps the status board `hq/STATUS.md` current.
  - Keeps indexes and pointers accurate: folder READMEs, cross-links, dead thread ids, stale status lines.
  - Organises repo documentation.
- **What it does not do.**
  - It doesn't touch math, the paper's content, code or data.
  - It doesn't move or delete files without HQ's OK.
  - It doesn't push.
