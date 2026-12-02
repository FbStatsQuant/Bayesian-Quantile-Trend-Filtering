# Head of Theory rulings on verify2_astra.md and audit_foldin_astra.md (2026-12-02, ~10:30 CT)

Source checked: WRITEUP at 2cdb8f3.

## verify2: 5 CLOSED, 2 PARTIAL

**F6, PARTIAL: HOLDS.** Re-derived.
- With class constants L = 2w, f̲ = τ/(2w), f̄ = τ/w, the certified interval's upper end is d·min{f̄/τ, 1/L} = d/(2w) = 16/9 (d = 32w/9).
- The Prop D(a) law at scale 1 has secant τ/w on [0, w] and τ/|z| on [w, 2w]. Both lie in [τ/(2w), τ/w], so the law is in the class, and D(a) settles c = 32/9, which is outside the interval.
- So "otherwise OPEN" (lines 768, 1201) overclaims openness.
- The remaining issue is wording in two summaries.

**F16, PARTIAL: HOLDS.** The table cell at line 1166 reads "σ learned: in addition (M)". It omits (L4a′) when triggered, which thm:A requires (lines 575, 578). A one-cell wording issue.

**Stall watch.** F6 and F16 fail at tries = 2. Per the stall rule they go to HQ, then to Felipe. **No third rewrite without HQ.** F7 is CLOSED.

## Fold-in audit: 10 findings, all HOLD

**A-FI1 (error): HOLDS.**
- E4 (line 408) quantifies over a fixed M at one knot. It proves that the pure base rate with a constant multiplier fails.
- It does not prove that a multiplier of order log log n is necessary, since a slower-diverging multiplier is not excluded.
- E8 is about certificates, not a statistical lower bound.
- So "the log log n cost is the price of adaptivity" (lines 92, 405, 427; sheet 163) is stronger than proved.
- **Escalated to HQ:** this is the wording Felipe sanctioned for V2.

**A-FI2 (error): HOLDS.** At line 427, "has the base rate … and does not adapt" for a floor-concentrated prior exceeds the general assertion at line 400, which needs (DC) and window mass. "Does not adapt" is not proved.

**A-FI3 (error): HOLDS.** This **revises the head's earlier ruling (5)**. E1's general-constants sentence carries default-specific numerical clauses over to arbitrary constants. Restrict it as Astra suggests.

**A-FI5, A-FI8 (errors): HOLD.** A-FI5 is the exact versus asymptotic proportionality at U = 0. A-FI8 is that the E5′ synopsis implies a two-sided rate where only a lower bound at a bounded knot is proved.

**A-FI4, A-FI6, A-FI7, A-FI9, A-FI10 (imprecisions): HOLD.** Each is checked against the cited A2e/A2f text, and all are wording only.

## Fix pass (batched)

Fable, under the fix-scope rule:
- A-FI1 through A-FI10;
- the approved editorial items: ψ_τ→ξ_τ, the prop:high note, the sheet's Meng paragraph.

Not in this pass:
- F6 and F16 wait for HQ's decision;
- A-FI1's wording waits for HQ's confirmation.

## PAPER_STATEMENT fidelity audit (audit_paperstatement_astra.md, at 629b568): 0 fatal, 3 major, 4 minor, all HOLD

**A-PS1 (major): HOLDS. Re-derived.**
- 2r/(2r+1) − (2r−1)/(2r) = 1/(2r(2r+1)) > 0, so the row-(1) radius is eventually smaller than M·d_r/n.
- E4 gives vanishing expected mass on every fixed-multiplier ball of radius d_r/n at the BV knot.
- So the faster exponent is FALSE for this default on any class containing the knot. It is not OPEN.

**A-PS2 (major): HOLDS.** n_* is the margin threshold in (D5) only. (D2) and (D6) depend on the target; see E3's row-by-row checks.

**A-PS3 (major): HOLDS.** Row (1) needs f ∈ W^{r,2}[0,1]. With an almost-everywhere derivative alone, the E4 knot itself would qualify.

**A-PS4 to A-PS7 (minor): HOLD.** All are wording.
