# E32 sampler check (ED head, 2026-12-07)

**Order:** Felipe, 12-07, relayed by HQ: "Use Fable and Opus agents to make sure all our samplers from individual to joint work well." The whole team runs on claude-personal at high effort.

## Samplers in scope

| ID | Sampler | Files | Used by | May it change? |
|---|---|---|---|---|
| H | Individual harness sampler | `engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R`, `harness_run.R`, `harness_priors.R` | the E31 selection, the resume chain, and (after the freeze) the production reruns | **FROZEN.** Findings go to HQ. |
| J | Old joint sampler | `method/joint/Joint_Sampler_PMALA_Augmented.R`, `prox_box_metric.cpp` | the paper's published joint results; the OLD arm of the E30 validation | **FROZEN.** Findings go to HQ. |
| I0 | Published individual sampler | `method/individual/Individual_Sampler_PMALA_Augmented.R` (+ `prox_admm_metric.cpp`) | the paper's published interior and air results | FROZEN (reviewed against the paper's "earlier version" text) |
| G | Growth joint copy | `applications/Growth/Growth_Joint_PMALA_k2.R` | the published growth figures (reviewed with J: diffs only) | FROZEN |
| E30 | Floored joint sampler | `engineering/E30_Joint/sampler/Joint_Sampler_Floored.R`, `prox_box_sqrt.cpp`, `joint_run.R` | the joint validation and reruns | Fix → re-test → bit-for-bit regression |
| K | C++ kernels | H01 `prox_admm_metric.cpp` (repo copy `engineering/E21_Hier_Lambda/sampler/`, sha256 ce4cf22c…), `method/joint/prox_box_metric.cpp`, E30 `prox_box_sqrt.cpp` | H, J and E30 | as the sampler that uses them |
| O | Banded Onizuka comparator | `engineering/E31_Engines/BQTF-function_banded.R` | the cycle's Onizuka arms | the E31 owner's rules apply |

ADMM QTF (`method/admm_qtf/`) is an optimiser, not a sampler, so it is out of scope.

## Team

| Role | Model | Covers |
|---|---|---|
| Reviewer | Fable 5.2 | H |
| Reviewer | Fable 5.2 | published samplers I0, J and G |
| Reviewer | Fable 5.2 | E30 |
| Reviewer | Fable 5.2 | C++ kernels K |
| Reviewer | Fable 5.2 | O |
| Test helper T1 | Opus 5.5 | re-runs the existing suites on the PC |
| Test helpers T2+ | Opus 5.5 | targeted tests for findings the reviewers suspect, with gates pre-registered and WRONG controls as in E30 |

## Rules

- The reviews are read-only.
- **H, J, I0 and G are frozen:** a finding goes to HQ with its evidence.
- **Compute:** PC only, toy n, ≤ 4 cores, ≤ 30 min per test, measured first. No NOTS compute.
- **Gates:** no loosened gates. Gates are pre-registered before a new test runs.
- **Severity:** correctness, robustness or nit. Nits are logged only.

## Deliverables

- `REVIEW_<ID>.md`, one report per sampler;
- the new tests, in `tests/`;
- `RESULT.md`, with a verdict per sampler: works, works-with-fixes, or problem.
