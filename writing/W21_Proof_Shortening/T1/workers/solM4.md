# W21 / T1 worker solM4 (round four)

The edited file is ~/lean-build/w21/T1/r4main/lean/BQTF/RandLam/Main.lean. The starting file matches f7cf8a4d after normalizing line endings.

## Size and check time

| leancount.py metric | Before | After |
|---|---:|---:|
| Raw lines | 413 | 354 |
| Code lines | 378 | 320 (15.3% fewer) |
| Code characters | 14,542 | 12,459 (14.3% fewer) |
| Longest line | 100 | 99 |

The single-file check took 113.721 s through heavy.sh before the edit and 490.612 s after it. The latter includes about 395 s waiting for the shared slot, leaving about 96 s from lock acquisition to completion. Both successful checks emitted no warnings.

## Changes

- farSet_subset_shells and dyadic_decay now resolve to their private declarations in BQTF.Main through open private. Both local copies were removed.
- rand_main_unit_of_interfaces calls the base score_constant_bound in place of the inlined score-probability algebra. Its shell peeling step rewrites the geometric factor directly between the reals and ENNReal, saving two more lines.
- shell_ratio_bound remains local. It uses Tonelli to swap the data and penalty integrals before applying the G-almost-everywhere support bound. The base lemma bounds the posterior for the single fixed penalty lamSeq.
- The measurable_eval copy had already been removed, and the two shared set-measurability lemmas are supplied by RandLam.Interfaces.

All six public statements are byte-for-byte identical to the starting file. The assumptions and mathematical steps are the same.

## What needed adjustment

The first check resolved all three base lemmas but rejected the score bound because the application contained the real cast of k.succ and the goal used the real sum k + 1. Adding Nat.cast_succ to the simplification closed the goal.

## Cross-file and paper notes

The fixed-penalty and random-penalty shell-ratio proofs share the algebra that cancels the radius factor against the evidence lower bound. A shared helper could factor out that algebra while preserving each proof's integral argument. The appendix already states the shell cover and the geometric sum directly (pf:eq:shellsum).

## Final verification

~~~text
✔ [8989/8990] Built BQTF.RandLam.Main (71s)
✔ [8990/8990] Built BQTF.RandLam.Final (33s)
Build completed successfully (8990 jobs).
~~~

Lake replayed two existing unused-variable warnings from BQTF/Shift/PrekopaLaplace.lean.

~~~sh
grep -nE '\b(sorry|admit|axiom|native_decide|unsafe|implemented_by|set_option)\b|;|<;>' BQTF/RandLam/Main.lean
~~~

Grep returned exit 1 with zero matches.
