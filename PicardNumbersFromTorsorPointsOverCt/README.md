# Picard numbers of all varieties from points on 2-coverings over ℂ(t)

**Status: informal, not independently audited.**

## Statements

F = ℚ̄(t). TOR2 is the problem: given a curve C/F of genus g ≥ 1 with an F-point and a class s ∈ H¹(F, Jac(C)[2]), decide whether the 2-covering T_s of the Jacobian has an F-point (equivalently a ℂ(t)-point). TOR2^Lef restricts to curves that are generic fibres of Lefschetz pencils.

**Theorem 1 (proved).** The Picard number of a smooth projective surface over ℚ̄ is computable by a truth-table reduction to TOR2^Lef. The queries are the elements of a Selmer group that is purely topological. In a Lefschetz pencil every Néron component group vanishes, so every local Kummer image is zero and the Selmer group is the set of monodromy-cohomology classes that are locally trivial at the critical values. The answer is

ρ(X) = 2 + Σ_v (r_v − 1) + dim J(F)/2 − dim J(F)[2] + 2q(X) − (number of base points),

which is a Shioda–Tate formula for any genus, with exact 2-torsion bookkeeping for the trace part.

**Theorem 2 (proved).** TOR2 ≤_T RHO_surf, with one query: knowing ρ of the spread-out surface fixes dim J(F)/2, and a search over F-points of Sym^g C then finds the Kummer image exactly.

**Corollary 3.** RHO_surf ≡_T TOR2 ≡_T TOR2^Lef.

**Corollary 4.** The Picard number of every smooth projective variety over ℚ̄, in every dimension, is computable from TOR2^Lef. The proof uses a surface section, the Lefschetz hyperplane theorem and Lefschetz (1,1).

**Corollary 5.** RHO ≤_tt H10(ℂ(t)). If Hilbert's tenth problem over ℂ(t) is decidable (open), then Néron–Severi ranks of all smooth projective varieties over ℚ̄ are computable. Today that is known only assuming the Tate conjecture (Poonen–Testa–van Luijk).

**Corollary 6 (conditional / partial).** Assume the Tate conjecture for divisors on surfaces over number fields. Then existence of ℂ(t)-points on 2-coverings of Jacobians of every dimension g is decidable. Unconditionally it is decidable whenever the spread surface has computable ρ. This gives a fragment of H10(ℂ(t)) of unbounded dimension, beyond the curve layer.

## Relation to earlier results in this collection

| Earlier result | What happens here |
|---|---|
| HilbertTenthForCurvesOverCtAndPicardNumbers, Theorem B (ρ of elliptic surfaces ≤_tt quartic 2-coverings) | genus-one special case of Theorem 1. The Lefschetz choice removes all local conditions, so any genus works, and every surface is covered rather than only elliptic surfaces |
| same package, genus-one step of Theorem A | genus-one case of Theorem 2 |
| HodgeSandwichAndUniformWitnessReductions (deciding membership in Hdg does not give its dimension) | for degree-2 classes, Hodge membership is decidable, while the dimension ρ is exactly as hard as TOR2 |
| **New** | Corollaries 4–6: ρ in all dimensions reduces to a Diophantine problem over ℂ(t). H10(ℂ(t)) decidable ⇒ ρ computable everywhere. There is a conditionally decidable higher-dimensional torsor fragment of H10(ℂ(t)). |

Honest assessment: this is a clean generalisation of the companion elliptic-surface equivalence, from elliptic surfaces to all varieties. It does not settle the computability of ρ or the decidability of H10(ℂ(t)). It shows that the two questions are linked in one direction for all varieties, and are equivalent for the torsor fragment.

## Prior art

- Poonen, Testa, van Luijk, arXiv 1210.3720: algorithm for NS assuming the Tate conjecture and computability of étale cohomology with finite coefficients (abstract opened).
- Shioda–Tate formula: Shioda for elliptic surfaces, with higher-genus versions in the literature. The version used here, including the 2-torsion of the trace part, is proved in full in Proof.md §1.
- Raynaud's description of Néron component groups; Lefschetz pencils (SGA 7). Both classical and cited by name, not opened.
- Companion package HilbertTenthForCurvesOverCtAndPicardNumbers (the elliptic case).
- We found no prior statement that relates Picard numbers of general surfaces to H10 over ℂ(t) (web search, not exhaustive).

## Open questions

1. The converse of Corollary 5: is H10(ℂ(t)), or its surface layer, reducible to RHO? The curve layer is (companion package).
2. Torsors of arbitrary abelian varieties over ℂ(t), not just Jacobians of pencil fibres, and torsors of order n > 2.
3. Higher codimension: is dim Hdg^p (p ≥ 2) reducible to a Diophantine problem over ℂ(t) or ℂ(t₁, …, t_k)?
4. Can the reduction be made many-one?

## Credits

Builds on the companion elliptic-surface package. Cited authors: B. Poonen, D. Testa, R. van Luijk; T. Shioda; M. Raynaud, S. Bosch, W. Lütkebohmert; P. Deligne, N. Katz (SGA 7); O. Zariski; S. Lefschetz.
