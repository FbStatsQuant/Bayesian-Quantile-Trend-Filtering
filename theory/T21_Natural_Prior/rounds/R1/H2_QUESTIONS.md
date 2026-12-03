# R1: hand-off H2 questions for the merge step (or the arbiter), the council and the judge

**Source.**
- Engineering audit E-T21-1: `engineering/E_T21_Audit/AUDIT.md` (2d7bd2c), §2, §3 and §5.
- HQ rulings: `hq/T21_menu/PLAN_FINAL.md` §4b (be1bb29).

**Routing.** HQ ruled that the proposers are **not** interrupted. These questions go to the step after Sol:
- if Sol does not rate the proposals divergent, the original Fable adviser's merge;
- if Sol rates them divergent, the fresh Fable arbiter.

The merged or ruled document answers them in a dedicated section, with labels. The council reviews those answers and the judge rules on them in round 1. The judge's ruling fixes the product's default (H3).

## Context
- **Theorem coordinates.** D4 states the prior on σ₀λ. At fixed σ₀ this is equivalent to raw λ by the sec:sigma reduction of T-11 (cf5d81e), up to constants. The real question is therefore **what the product does when σ is learned**.
- **Code coordinates.** Every floored prior in the code puts its floor, and P2's rate b₀n^{−r}, on **raw** λ, independent of σ. The current product's Gamma(1, 1e-3) is also on raw λ.
- **HQ rulings, already made.** Prototype 1 is provisionally P2 on raw λ under cor:A1L, and this is a type-1 gap. P4 is headline only. Soft-floor prototypes run at σ fixed only.

## Questions

**Q1 (D4).** Which coordinates should the prior use when σ is learned?
- **Raw λ, independent of σ.** This is what the code does, and it is cor:A1L's object, so a theorem covers it. It is not scale-equivariant: under y → cy the equivalent raw penalty is λ/c, but the floor κ n^{r−1/2} and P2's rate stay fixed, so their meaning depends on the units of y.
- **ψ = σλ, independent of σ.** This is equivariant, but no theorem covers it.

Answer which one the product should use, and why. Say what theorem, if any, would cover ψ = σλ and what it would need: is it a new learned-σ statement, or a reduction to cor:A1L? Label each claim.

**Q5 (D4).** Does the default κ = 10⁻⁴ apply to raw λ (as in the code and the pilots) or to σ₀λ? At σ ≈ 0.14 the two differ by a factor of about 7. Answer:
- which reading the theorem's "Theorem 1's c, accepted as a fixed default" refers to;
- whether either reading meets D4 (no constant that depends on the noise law or on V*) once σ is learned;
- what the stated default should be.

**Q3.** P3's default rate β: 1 (Astra's menu) or 1000 (the code, the E-21 Theory default)? In which coordinates? State whether either choice changes the floor-order window mass of prop:tlg or its label.

## Flag (audit §3.5, G-L)
- **Status.** With σ learned, soft-floor priors (#5, #6) have **no theory**. cor:A1L needs the hard floor L3. The audit records Fable's expectation that a learned-σ soft floor would need ι_n ≤ e^{−(1+η) n log n}; that has not been sketched.
- **Risk for #5.** Its p_n ≤ e^{−a_n(log 2 − 1/2)} ≈ e^{−0.19 n log(en)} may not reach that.
- **Instruction to the merge or arbiter step.** If either proposal says anything about learned σ with a soft floor, flag it explicitly as out of round-1 scope (D2), and give it a label. Do not absorb it into Theorem II.

## Added by the head: D4 wording (raised by the Astra proposal, §5 "D4 audit")
- **The issue.** D4 says a prior's only n-dependence is the floor order. Read literally, that excludes three menu items:
  - P2, with its separate n^r scale;
  - the log-uniform, with its n^r upper endpoint;
  - the growing-shape Gamma, with its n log(en) shape.
  P3 passes. P4 passes in K coordinates.
- **HQ RULED (12-03). PLAN_FINAL D4 is revised.** The prior may depend on n and k only through explicit, fixed, known functions, such as the n^r scale, the floor order n^{r−1/2}, or a shape like n log(en). This mirrors Large Prior's dimension-dependent deterministic scale. The rest of D4 stands: no constant that depends on the noise law or on V*; fixed default constants; the user sets nothing. So P2, the log-uniform and the growing-shape Gamma qualify.
- **Instruction to the merge or arbiter step.** **Use HQ's revised D4 wording as given; do not propose a new one.** Apply it in the D4 audit of every prior. The judge may still flag a problem with the wording.
