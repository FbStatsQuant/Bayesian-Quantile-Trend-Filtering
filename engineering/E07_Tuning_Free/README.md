# E-07 Efficient, tuning-free sampler

**Purpose.** A search for a more accurate, tuning-free sampler than the paper's P-MALA, judged against the paper's exact code. The goal is an efficient sampler that scales in n and in the joint setting, not P-MALA as such (`PROPOSAL.md:7–9`).

**Status.** DONE, negative (`hq/STATUS_2026-12-02.md`, E-07). Route B was closed on 11-23, after the joint gate failed (`ROUTE_B_CLOSEOUT_INTERNAL.md:3`, `:8`). The non-proximal track is frozen (`PLAN_v3_INTERNAL.md:6`). The MSE bar's text is UNKNOWN (`hq/OWNER_RULES.md` E20).

**Internal.** Several files are marked internal, so the folder is not for Felipe as it stands (`ROUTE_B_CLOSEOUT_INTERNAL.md:1`, `sigma_sprint/README_INTERNAL.md:1`). The `for_felipe/` package named at `sigma_sprint/README_INTERNAL.md:7` is not in the tree or in git.

**Key files.**
- `PROPOSAL.md`: the revised plan, v2.
- `PROPOSAL_v1.md`: the first plan. It is superseded by `PROPOSAL.md` (`PROPOSAL.md:3`).
- `PLAN_v3_INTERNAL.md`: the last plan.
- `ROUTE_B_CLOSEOUT_INTERNAL.md`: the joint gate results.
- `PAPER_RISK_convergence.md`: convergence of the published sampler.
- `sampler/e07_sampler.R`: the Engineering copy of the sampler.
- `sigma_sprint/`, `joint_gibbs/`, `hq_reviews/`, `advisors/`, `route_a/`, `r1/`, `hyper/`, `joint/`, `v0t/`, `nots/`: sub-projects and reviews. Each has its own files.
- Five `.rds` files are not tracked (joint smoke outputs and validation inputs).

**Made by.** Newest commit `c4aedda` (2026-11-25). Oldest commit `6fb245a` (2026-11-23). Owner: Engineering.

**Superseded by.** `PROPOSAL_v1.md` by `PROPOSAL.md`. Otherwise none stated.

**Notes.** Some joint runs were on Owls (`joint_gibbs/RESULTS_v3.md:2`), which has been down since 2026-12-02 (`hq/STATUS_2026-12-02.md`). The Owls copies of those runs are lost; whether a NOTS copy exists is not stated in the folder.
