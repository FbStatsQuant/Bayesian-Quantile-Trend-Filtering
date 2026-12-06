# W20: presentation polish (Felipe, via HQ, 12-06)

**Start:** after W19 is committed, on top of it.

**Goal (Felipe):** work on the aesthetics and readability of the paper, tie up loose ends in the writing, and make the writing quality and presentation as good as possible.

**Lead:** a fresh Fable 5.2 on claude-personal, high. **Safeguard:** a separate fresh Fable on CP, high, reads only the diff of the files that contain math and confirms that no mathematical content changed. Anything it flags is reverted or fixed.

## Scope: the whole paper
- **Prose:** clarity, flow, transitions, consistent terminology and tense, no repetition or filler, paragraph and section structure.
- **Presentation:**
  - section and subsection titles; theorem, lemma and remark formatting; display layout;
  - equation numbering (number only what is referenced);
  - floats, captions, table typography and figure references;
  - bad page and line breaks. Fix the old §2 float warning if possible.
- **Loose ends:**
  - dangling or vague cross-references, and "see below" with no target;
  - leftover drafting text;
  - inconsistent capitalisation of Theorem/Section/Appendix;
  - citation style, and a bibliography with complete, consistent entries.
- **Specific:** the abstract, introduction and conclusion name the bound $\bar V$ alongside the two distributional conditions (one clause).

## Hard limits
- No mathematical change. Rewording inside proofs is allowed only if the logic stays identical.
- Numerical sections: prose and presentation only. No number, table value or claim about results changes; these sections wait for the selection results (MISMATCH_LIST).
- ~~No notation renames without Felipe's OK.~~ SUPERSEDED by the widened mandate below: renames are authorized where they remove a real clash.
- Keep the provenance comments.
- Same length or shorter, unless there is a reason.

## Deliverable
- `writing/W20_Polish/POLISH_LOG.md`: changes grouped by section, plus proposals for Felipe.
- A clean build: 0 errors, 0 undefined refs, 0 overfull.
- A local commit. Report to HQ with the hashes, page count, a summary and the open proposals.

## Widened mandate (Felipe, via HQ): "make all necessary changes inside the writing to make it consistent end to end"
1. **Authority.** The lead may make every change needed for consistency from the abstract to the last appendix:
   - terminology, notation, and assumptions as named and stated;
   - the prior and λ treatment, aligned with W19b;
   - cross-references;
   - claims in the abstract, introduction and discussion against what the theorems and results actually say;
   - the Algorithm against the text and the appendix.
2. **Renames are authorized** where they remove a real clash. This covers the three open overlaps ($\ell_j$ vs $\ell_n$, the metric $M_j$ vs the constants $M_j$, $w_j$ vs $w_{ij}$) and W19's proposals. Pick the least disruptive rename, apply it everywhere, and log it.
3. **Still off limits:**
   - Mathematical content. A real mathematical inconsistency goes to HQ, which passes it to Theory.
   - Numerical results: no number, table value or result claim changes. Where a numerical section describes a setting that differs from the current method (the old prior, $a_0=n$ in air, the joint simulations outside the theorem's setting), make the text say accurately what was run. Never relabel old runs as the new method. At most one short, honest note per section is optional. Keep MISMATCH_LIST current.
4. **Safeguard:** a separate fresh Fable CP checks the diff of every file with math, renames included.
5. **End-to-end check:** after the polish and the safeguard, one more fresh Fable CP, high, reads the full PDF cold, front to back, for consistency and loose ends. Its fixes are applied and logged.

## HQ in charge (OWNER_RULES P9, 5c319c6)
- Every "for Felipe" item now goes to HQ, which decides with its advisers. Don't hold work waiting for Felipe.
- Still for Felipe only: publication items (title, keywords, licence, author e-mails, repo) and anything that would change a theorem statement.
- E30 (the floored joint sampler) is being built now. Keep the MISMATCH_LIST row until ED reports E30 validated.
- Final delivery to HQ: the final PDF, the hashes, a one-page summary of the changes, and the list of decisions HQ made or still needs to make.

## HQ paper rulings under P9 (Fable adviser's risk review), binding on W20
1. "Final" means TEXT-final, with the numerics pending. The prior is marked provisional internally (LaTeX comment only; W19b adds it at eq:hyperpriors). Nothing is submitted before the rerun.
3. **MANDATORY, overriding the "optional note" in mandate item 3 above:** a short note at the start of the numerical part (`numerical.tex:2`) saying that the reported results were produced with the earlier prior and sampler and will be updated.
4. Fix the sentences that are untrue of the Section 2 method, so they say accurately what was run:
   - `abstract.tex:2`;
   - `introduction.tex:23`;
   - `discussion.tex:8` ("the numerical results illustrate the two samplers");
   - `simulations.tex:92` ("the joint sampler of Section 2.6 fits…").
6. Never present the $n=500$ joint table as illustrating Theorem 2, since $n_0$ depends on the 0.01 spacing.

(Rulings 2, 5 and 7, on the joint methodology framing, the relabelled joint exactness checks and the $z_j$ clamp, went to W19b.)

## Sequencing (Felipe via HQ)
1. W20 polish.
2. Math-diff safeguard.
3. Commit and tell HQ. **Freeze `theory.tex` and `appendix_theory.tex`** until HQ says TD's proof corrections are in. TD's review uses two read-only CP Fables, and its fixer applies the corrections.
4. Cold end-to-end read, on the corrected version.
5. Deliver.

POLISH_LOG must have a separate list of the renames in those two files, for TD's line mapping.

## Cold end-to-end read: standing preference (Felipe via HQ)
- Remove "only asymptotic / $n_0$ may be very large" caveats everywhere: abstract, intro, discussion, methodology and the appendices. TD removes them from `theory.tex`. Keep a caveat only where a correct statement needs it.
- Still required: stating the theorems' assumptions and the shared-penalty limitation.
