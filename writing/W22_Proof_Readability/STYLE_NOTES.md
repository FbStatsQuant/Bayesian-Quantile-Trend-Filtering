# W22 STYLE_NOTES: proof cadence of Madrid Padilla and Chatterjee

Source: `literature/Padilla_Risk Bounds for Quantile Trend Filtering.pdf` (*Risk bounds for quantile trend filtering*), supplement pp. 16–47. Page numbers below are the printed page numbers. Two caveats on how to use this:

- Padilla is a **model for cadence, not a ceiling for rigor**. Their proofs are compact and leave steps implicit. Our proofs must keep every hypothesis, constant and conclusion of the Lean-verified baseline `855ccecc`. Imitate how they *write*, not how much they *skip*.
- Their cross-references are sometimes wrong ("A as in Lemma 3", "Lemma 4" for Proposition 4, "Theorem 12" for Theorem 7). Do not copy that. Check every `\ref`.

Counts in pp. 16–47 (one pass of text search): "Notice/notice" 24, "Hence" 24, "follows from" 18, "Therefore" 14, "proceeding as / as in the proof / similarly" 10, "Recall" 9, "standard" 5, "Clearly" 2. "It is easy to see", "obvious" and "straightforward" appear **0** times. The words doing the work are *Notice*, *Hence* and *where the first inequality follows from…*.

---

## 1. Structure of a lemma unit

- **Introduction.** Usually none, or one plain sentence. Examples: "We first recall the following well known fact bounding Rademacher Width by Gaussian Width; e.g see Page 132 in Wainwright (2019)." (p.16, Lemma 8). "Next, we proceed to bound the right hand side of Equation 17 by the standard technique of symmetrization." (p.17, before Lemma 10). "The following corollary can be used for proving upper bounds for general constraint estimators as in (16) when the set K is compact." (p.19).
  - The motivation sentence **follows a transition word** ("Next, we proceed to…", "We now recall…", "Towards that end we first prove a lemma." p.27).
  - Padilla gives much less per-lemma intuition than Felipe's directive 2 asks for. For W22, write 1–3 sentences of motivation, in their voice: the transition word, then what the lemma controls, then where it is used.
- **Statement.** Bold label (`Lemma 17.`), then one sentence "Let θ ∈ ℝⁿ. Then" and a **displayed, numbered** conclusion, e.g. (22). Hypotheses are stated in the lemma; the constant's dependence is stated in the same sentence ("for a positive constant b_r that only depends on r", p.23).
- **Opening the proof.** `Proof.` followed by one of "First, notice that…", "We notice that…", "Let … be …", "Recall that…", "Suppose that…". Never a restatement of the lemma.
- **Steps inside a proof.** Run-in headings ("Bounding T₁.", "Bounding T₂.", p.27) or a case split "Suppose now that … If … then … If … then …" (p.32). Otherwise the proof is a plain chain of "Hence/Therefore/Next" paragraphs, each ending in a displayed inequality.
- **Closing.** One short sentence: "The claim follows." / "Hence, the claim follows." / "The conclusion follows combining the three different cases." / "This completes the proof." For corollaries and theorems the whole proof is often **one line**: "Proof. This follows from Lemmas 9–11." (p.19); "This follows immediately from Proposition 2 and Corollary 14 by setting …" (p.28).
- **Length.** Lemma proofs are about 5–25 lines. The longest (Lemma 18, Proposition 1) are about one page. A main theorem's proof is one paragraph when everything is in lemmas.
- **Remarks** (p.26, p.41) explain differences or reading advice in 1–2 sentences ("the reader can safely think of m(t,n) … as t").

## 2. Level of detail

- **Spelled out:** the non-routine move of each proof, such as the intermediate-value construction in Proposition 1 (p.19), the Legendre-basis argument in Lemma 18 (p.23–24), and the case split on |Δ_i| in Lemma 13 (p.20). Each is shown in a displayed chain.
- **Cited by name, not proved:** triangle inequality, Hölder, Cauchy–Schwarz, Markov, convexity, monotonicity of a CDF, Lipschitz continuity of ρ_τ, the sub-Gaussian maximal inequality. Pattern: "where the first inequality follows from Hölder's inequality, the second from the triangle inequality and the last by the definition of H₂" (p.25). An explicit chain is displayed first and the justifications are listed afterwards, in order, in a single "where…" sentence.
- **Dismissals actually used** (this is the whole vocabulary):
  - "Clearly, these are 1-Lipschitz continuous functions." (p.18)
  - "as simple algebra shows that" (p.34), always followed by the displayed inequalities that the algebra yields.
  - "The case Δ_i < −L can be handled similarly." (p.20)
  - "proceeding as in the proof of …" / "exactly similarly as in the proof of Theorem 1" (p.30, 37).
  - "This is done exactly similarly as in bounding the corresponding term T₁…" (p.37).
  - "The proof is almost identical to that of Lemma A.2 in Ortelli and van de Geer (2019a)." (p.39)
- **Citing known results:** exact locator plus a purpose clause. Examples: "by Equation B.3 in Belloni and Chernozhukov (2011)" (p.20); "Theorem 4.12 in Ledoux and Talagrand (2013)" (p.19); "by Lemma B.1 from Guntuboyina et al. (2020) and Lemma 8" (p.27); "as in the proof of Lemma 3 from Belloni and Chernozhukov (2011)" (p.32). Equation numbers in the *supplement* are cited as "(38)" or "Equation 17". A cited lemma is sometimes restated in full as a numbered Lemma and then used (Lemma 23).

## 3. Displays

- **Inline:** short definitions and facts. Examples: g(0)=0 and g(1)=q²; "for t > 0"; `‖θ‖_∞ ≤ L`; "Let M := D^{(r)+} ∈ ℝ^{n×(n−r)}". Rule of thumb: inline if it fits in about half a line (≲ 40 characters, no fraction, no sup/sum with limits).
- **Displayed, unnumbered:** most chains, and anything with `sup`, `Σ_{i=1}^n`, `E`, fractions or integrals.
- **Numbered:** only those referred back to later: (15) Rademacher–Gaussian, (18) the bad event, (24)–(25), (27)–(28), (35), (37), (47)–(49). Numbering is **one sequential counter across the supplement**, and numbers sit at the right margin. Roughly 1 in 4 displays is numbered.
- **Multi-line chains:** a left-aligned first line, then each new line starts with `≤` or `=` (no repeated left side), e.g. Lemma 17, Lemma 20, Lemma 22. The "where the first/second/last inequality follows from…" sentence comes right after the chain, with no blank prose in between.
- **Two-line displays** are used to define a quantity ("where T₁ := … and T₂ := …"), then the prose continues with "where".
- **Equation tag convention:** the sentence that cites an equation says "the claim follows combining (72)–(73)" or "implies that", never "by the previous display" when a number exists.
- Displays end with a comma or period, and the next sentence begins lowercase "where …" or "Hence, …".

## 4. Constants

- **Dependence is always stated at first use, in words:** "a positive constant b_r that only depends on r"; "a constant C̃_r > 1 that depends on r"; "for some constant c_r > 0 that only depends on r"; "where C is a constant that only depends on the distributions of y₁,…,yₙ" (p.20); "C′, C̃, a only depending on τ" (p.30).
- **Generic-constant convention** is declared once at the top of a section: "Throughout this section we will use C as a generic positive constant that can change from line to line." (p.29, repeated p.35). Subscripts mark dependence in sections A–B (b_r, c̃_r, C_r); sections C–D use plain C and c with the section-level declaration.
- **"large enough"** is the idiom for thresholds: "for any constant C > 1 large enough", "for large enough n", "provided that c is large enough", "choosing c large enough". The threshold is not computed.
- **Explicit numerals:** only small integers or ratios, such as 2, 3, 4, 6, "λ = 3A", "A = λ/3", "b > 5", "δ/4, δ/8". **No explicit decimals** appear in any proof. All rate constants are symbolic.
- **Absolute vs dependent constants** are distinguished only by the phrase ("a universal constant C independent of c′", p.44), not by notation.

## 5. Signposting

- **Roadmap before the formal proofs:** a section opens with "We first provide a sketch of our proofs for the sake of convenience of the reader." (p.21) or "We now provide a high level overview of the proof of Theorem 3." (p.29, 36), with **numbered Steps 1–5 (or 1–10)**. Each Step is 2–5 lines and names the lemma it uses.
- **The formal proof then points back:** "Steps 1–2 in proof outline." (p.33), "Step 3 in proof outline." (p.34), "Steps 4–5 in proof outline." This is cheap, readable and worth copying for our Theorem 1 and Theorem 2 proofs.
- **Transitions:** "We now start our formal proofs. We first state some lemmas that we will require." (p.22). "We now proceed to bound T₂. Towards that end we first prove a lemma." (p.27). "Next we proceed to bound T₁, T₂ and T₃." (p.43). "Hence, we proceed to bound T₁ and T₂." (p.26).
- **Why-a-step-is-needed sentences** are short and rely on rank words: "The bound for T₂ is going to be the leading order term." (p.22); "T₁ and T₂ turn out to be lower order terms as compared to T₃." (p.37); "The key observation we use here is Lemma 17" (p.22); "Hence, the main task is to get good bounds on T₂." (p.22).
- **Contrast bullets:** "Proof of Theorem 1: …" / "Proof of Theorem 2: The main difference with Theorem 1 is in the way we handle T₂." (p.22). Useful for Theorem 2 framing.

## 6. Notation in prose

- **Membership, spans and sets in words:** "the subspace spanned by the rows of D^{(r)}", "the orthogonal complement of 𝓡", "the column space of the matrix", "{v₁,…,v_r} form an orthonormal basis of 𝓡", "the line segment between θ̂ and θ*", "if θ̃ is in the line segment between…, then … belongs to a restricted set A", "the last n−r columns of the (r−1)th order falling factorial basis matrix", "the tangent cone at … with respect to the convex set K_V".
- **Events and probabilities in words:** "happens with probability at least 1 − δ/4", "We call this event E₁", "From here on, we suppose that (37) holds.", "we do our analysis conditioning on E₁ ∩ E₂".
- **Orders of magnitude:** "for some t̃ that is of the same order of magnitude as t", "a lower order term".
- **Cases:** "Suppose now that |Δ_i| ≤ L … Suppose now that Δ_i > L … The case Δ_i < −L can be handled similarly."
- **Intervals** are written in symbols (û ∈ [0,1]), but the verbs are words: "there exists", "we observe that", "Notice that for any c₁ > 0 we have that…".
- Quantifiers are almost never symbolic (no ∀, ∃ in running text).

## 7. Probabilistic housekeeping

Essentially none. There is **no** mention of measurability, integrability, Fubini or Tonelli in pp. 16–47; every swap of E and sup, conditioning on y, and symmetrization with a ghost sample is done silently. The nearest things are:

- "Let ỹ₁,…,ỹₙ be an independent and identically distributed copy of y₁,…,yₙ… Condition on y₁,…,yₙ and let X_v = …" (p.18)
- "We can take the expected value with respect to y₁,…,yₙ to get" (p.18)
- "where the first equality follows because (…) and (…) have the same distribution. The second equality follows because −ε₁,…,−εₙ are also independent Rademacher variables." (p.18)
- "First, notice that M is continuous. To see this, let θ, θ̃ ∈ ℝⁿ. Then…" (p.19). This is the **only** regularity check, and it appears only because the intermediate-value step needs it.

Lesson: justify a regularity property only when the next step visibly uses it, and do it in 2–3 lines. Otherwise say nothing.

## 8. Verbatim excerpts (cadence models)

1. (p.16) "We first recall the following well known fact bounding Rademacher Width by Gaussian Width; e.g see Page 132 in Wainwright (2019)."
2. (p.17) "Next, we proceed to bound the right hand side of Equation 17 by the standard technique of symmetrization."
3. (p.19) "Next, let q² := M(θ̂). Then define g : [0, 1] → ℝ as g(u) = M{(1 − u)θ* + uθ̂}. Clearly, g is a continuous function with g(0) = 0, and g(1) = q². Therefore, there exists û ∈ [0, 1] such that g(û) = t²."
4. (p.20) "The case Δ_i < −L can be handled similarly. The conclusion follows combining the three different cases."
5. (p.22) "Step 2: Bounding T₂. The bound for T₂ is going to be the leading order term. The key observation we use here is Lemma 17 which states that …"
6. (p.25) "…where the first inequality follows from Hölder's inequality, the second from the triangle inequality and the last by the definition of H₂."
7. (p.27) "We now proceed to bound T₂. Towards that end we first prove a lemma."
8. (p.29) "Throughout this section we will use C as a generic positive constant that can change from line to line."
9. (p.34) "…and the fourth by definition of A, B and t as simple algebra shows that …" (followed by three displayed inequalities)
10. (p.39) "The proof is almost identical to that of Lemma A.2 in Ortelli and van de Geer (2019a)."
11. (p.41) "This lemma can be proved by following the standard proof argument of the original result. We provide this proof here for the sake of completeness."

## 9. Do / Don't for the W22 writers

**Do**
- **Open a proof with `First, notice that …`** or `Let … Then …` and end with a one-sentence close (`The claim follows.`). No restatement of the lemma.
- **Chain, then justify:** write one aligned display (`=`/`≤` at the start of each line) and follow it with a single "where the first inequality follows from …, the second from …, and the last by …" sentence. This replaces Lean-style line-by-line justification.
- **Add 1–3 sentences of motivation before each lemma** (Felipe's directive 2): transition word, what the lemma controls, where it is used. Use rank words ("leading order term", "key step", "lower order").
- **Use a roadmap with numbered steps**, and mark the formal proof with "Step k in the outline". Give Theorem 2 its own "main difference with Theorem 1 is…" paragraph.
- **State constants' dependence once, in words** ("a constant C > 0 depending only on …"), and declare a generic-constant convention at the top of each section. Keep the explicit constants that the Lean-verified baseline needs, but move them into a named display or an ancillary (lemma) rather than an inline decimal.
- **Cite with locator and purpose:** "by Lemma B.1 of …", "Theorem 4.12 in …". Name standard inequalities (Markov, Hölder, Cauchy–Schwarz, triangle) with no proof.
- **Write sets, spans, events, cases in words**: "the span of …", "on the event E₁", "Suppose now that … Otherwise …".
- **Number only displays that are cited later**, with one counter per appendix section.
- **Justify a regularity fact only if the next step visibly uses it** (as for continuity of M before the intermediate-value step), in 2–3 lines.

**Don't**
- **Don't justify elementary facts** (Pythagoras, triangle inequality, monotonicity of a CDF, E sup ≥ sup E). One name, or nothing.
- **Don't insert Tonelli/Fubini/Borel-measurability/integrability paragraphs** or Lean-formalization detours. Padilla has none; assume the reader grants them.
- **Don't write "it is easy to see" or "obviously".** Padilla's actual hedges are "Clearly", "Notice that", "as simple algebra shows that" followed by the displayed result, and "can be handled similarly". Use those, and only where the skipped step really is routine.
- **Don't display short formulas** (g(0)=0, ‖θ‖_∞ ≤ L, a definition of ≲ 40 characters). Keep them inline.
- **Don't copy Padilla's looseness:** wrong lemma numbers, "this a lower order term", undefined `E₁`, and unexplained "simple algebra" without the displayed outcome. Every constant and cross-reference in our proofs must still match the Lean-verified baseline `855ccecc`.
