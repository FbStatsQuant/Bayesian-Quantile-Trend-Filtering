# E32 sampler check: state at the 15:00 CT stop, 2026-12-07 (ED)

## Reviews: all five done, no CORRECTNESS defect in live code

| Report | Verdict |
|---|---|
| `REVIEW_H.md` | H: **works** |
| `REVIEW_J.md` | **J at HEAD:** works-with-fixes. **J-pub:** problem (published chains unmixed; finding against the published numbers). **I0:** works. **G:** works-with-fixes, not used by the paper. |
| `REVIEW_E30.md` (+ `../E30_Joint/REVIEW2_E30.md`) | E30: works-with-fixes, all fixed in ab33d2c3 |
| `REVIEW_KERNELS.md` | **H01:** works. **prox_box_metric:** works. **prox_box_sqrt:** works-with-fixes (R1 fixed in ab33d2c3). |
| `REVIEW_ONIZUKA.md` | O: **works** |

## Correctness findings in frozen code (HQ ruled: report only)
- **C1:** the old z root cancels below 1e-8, in J-pub and G. There is a KNOWN_ISSUES.md beside each.
- **R2:** J and I0 draw the noise with chol(P) but evaluate the Hastings norms with P. Size: ~1e-9 normally, up to 3e-3 in σ spikes (measured by T-J3). H and E30 are clear.

## Tests
- **T-H1:** Part A and B′ PASS at full power. B-G2 is FAILED AS REGISTERED (control power).
- **T-J1/T-J2:** correct arms PASS. Of the WRONG controls, B has no gate result.
- **T-J3:** PASS.
- **Onizuka checks A and B:** in `tests/onizuka`.
- **T1 suite reruns:** see `tests/rerun/` and its STATE note. H tests 1–9, 11 PASS; others as logged.

## Left for after the resume
- `RESULT.md`, the per-sampler verdict table: compile it from the above.
- The T1 reruns that didn't fit (listed in `tests/rerun/`).
