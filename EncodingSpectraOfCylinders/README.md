# Encoding spectra of cylinders

**Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed.** See "Audit (2026-12-07)" below.

Generic-case and coarse computability of a decision problem depend on how instances are numbered. This package determines, for every problem whose yes-set is a cylinder (which includes Hilbert's tenth problem over every integral domain, all solution-counting variants over Z, and the product-system fragments), exactly which asymptotic behaviours occur as the numbering ranges over all computable bijections. The answer depends only on the m-degree of the problem.

Full statements and proofs: [Proof.md](Proof.md).

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | If the yes-set A is a cylinder and ι is any asymptotic invariant unchanged by spreading a set over the non-squares (densities, generic computability bound, generic / coarse / absolutely generic status, γ-coarse bound), then the values of ι over all computable encodings are exactly { ι(X) : X ≤_m A }. | PROVED |
| Cor 2 | For c.e. P: P is creative ⇔ for every c.e. X some encoding agrees with X exactly off the squares ⇔ some encoding agrees with the halting set exactly off the squares. | PROVED |
| Cor 3 | Every undecidable cylinder (e.g. H10 over any computable domain, of any c.e. degree, including intermediate ones) has an encoding that is generically and coarsely computable and one with generic bound α = 0 and coarse agreement ≤ 1/2; densities 0 and 1 both occur. So none has intrinsic density, and none is generically or coarsely computable under every computable permutation. | PROVED |
| Cor 4 | The encoding spectrum of H10 over an integral domain is monotone in the m-degree; over computable domains it is a function of the ptt-degree. | PROVED |
| §4 | Fixed-shape generic decidability (height boxes in a coefficient space) is not affected: the admissible re-encodings there are shape-preserving, not arbitrary permutations. | remark |
| Q1 | Does every undecidable c.e. cylinder have an absolutely generically undecidable encoding (known for creative sets)? | OPEN |

## Audit (2026-12-07)

Internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed.

Encoding. "Encoding" means any computable bijection N → instances. Theorem 1 computes the full set of values over ALL such encodings; the encodings that realise a given value are constructed (Myhill isomorphism plus spreading over the squares). The statements that quantify over all encodings (Corollary 3(c): no intrinsic density; not generically or coarsely computable under every computable permutation) are encoding-free conclusions and are correct; nothing here concerns natural encodings. Densities are asymptotic densities in the order of N given by the encoding.

| Statement | Verdict | Literature |
|---|---|---|
| Thm 1 (cylinder spectrum) | VERIFIED | FOLKLORE-LIKELY (immediate from Rogers Thm 8-VI and Myhill; not found stated) |
| Cylinder list (a)–(d) | VERIFIED (for systems; single-polynomial instances need the renaming padding noted in the proof). For c.e. problems padding is redundant (m-complete c.e. ⇒ creative ⇒ 1-complete, Myhill) | CLASSICAL |
| Cor 2 (creative iff every c.e. X appears off the squares) | VERIFIED | FOLKLORE-LIKELY; the proof is two lines |
| Cor 3 (a), (c) | VERIFIED | Astor (intrinsic density), Jockusch–Schupp (intervals) |
| Cor 3 (b) | GAP-REPAIRED (lower density δ replaced by δ/2 in one inequality); statement unchanged | Jockusch–Schupp blow-up; Hirschfeldt–Jockusch–McNicholl–Schupp |
| Cor 4 | VERIFIED (≤_ptt = ≤_m on H10 of any integral domain: conjunction by union of systems, disjunction by products) | — |
| Q1–Q3 | OPEN, unchanged | — |

## Known versus new

Known: Myhill's isomorphism theorem; cylinders and Rogers' theorem that m-reducibility to a cylinder is 1-reducibility; the Jockusch–Schupp interval blow-up showing every nonzero degree has a non-generically-computable set; Astor's intrinsic density; the creative case of Theorem 1 (package EncodingSpectraOfUndecidableProblems, building on the remark of Astor that generic computability is not invariant under 1-equivalence). New here, as far as our search found: the exact spectrum for arbitrary cylinders (Theorem 1), the creativity criterion (Corollary 2), and the consequence that encoding dependence of generic tiers holds at every m-degree of Hilbert's tenth problem, not only at the complete one. All proofs are short given the cited theorems; overlap with folklore is likely.

## Context

This is the "one mechanism" behind the generic and coarse collapses in the synthesis FineGrainedUndecidabilityICollapseTheorem: computable isomorphism (Myhill) applied to cylinders, plus spreading over a decidable density-zero set.

## Credits

J. Myhill; H. Rogers; C. G. Jockusch Jr. and P. E. Schupp; D. R. Hirschfeldt, C. G. Jockusch Jr., T. McNicholl and P. E. Schupp; E. P. Astor; A. N. Rybalov (generic complexity of Diophantine problems).
