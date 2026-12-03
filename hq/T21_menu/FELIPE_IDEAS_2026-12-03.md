# Felipe's ideas on T21 after the CD walkthrough (2026-12-03)

These are brainstorm notes. Nothing here has been dispatched; each idea waits for Felipe's explicit go.

## I1. Prove only the soft-floor theorem; the hard floor is a special case

**Felipe:** "it seems the hard floor theorem is a special case of the soft floor one; if so we should just prove the latter."

**HQ reading, from PHASE_A_FINAL.tex:**
- Λ3H implies Λ3S(H) for every H, with C_R = 0 (lem:forms(a)).
- The statement of thm:II already says: "Under Λ3H the statement is Theorem I", and the term P(Q* > Hn) can then be dropped.
- But Theorem II's proof uses Theorem I as its engine. Step 2 applies Theorem I to the prior conditioned on λ ≥ ℓ_n. So the hard-floor argument (T-11 cor:A1(a)) cannot be skipped. It becomes a step inside the single proof.

**Possible restructure (not dispatched):** one main theorem whose bound is (C_I + C_−) n^{−1/(2r)} + 1{p_n > 0}·P(Q* > Hn). (T) is needed only when p_n > 0. The hard floor becomes a corollary, and Theorem I becomes a proposition or step.

**Status:** this is presentation work for TD and WD. It changes no mathematics.

**Follow-up (Felipe, go):** "spawn a Fable from CP and ask if we could have an unified proof that includes both soft and hard floor priors. If not, I could consider having both but the hard floor is an argument difficult to sell to the soft floor - or no floor distinction in the name - would be the theorem, the other one can maybe go to an Appendix."

HQ's private Fable adviser (CP, high) is now drafting `hq/T21_menu/unified_theorem_fable.md`. It covers five points:
- whether a unified statement is possible;
- whether a unified proof is possible;
- a main theorem with no "floor" in its name;
- what moves to the appendix;
- costs, i.e. (T) against the hard floor's (T)-free guarantee, plus the learned-σ bridge.
