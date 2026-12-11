# Hilbert's tenth problem for addition and one elliptic curve

**Status: informal, not independently audited.** No computation is used as proof.

**Question.** Let K be a number field and E : y² = x³ + ax + b an elliptic curve over K. Consider the structure 𝔄_E = (K; +, 0, 1, Γ_E), where Γ_E ⊂ K² is the set of affine K-points of E. Its Diophantine (positive existential) problem asks whether a system of linear equations, together with atoms "(s, t) ∈ Γ_E" for linear terms s, t, has a solution in K. This is the smallest H10-type structure that "sees" an elliptic curve. Is it decidable, and how does it compare with the same structure for a conic or for a curve of higher genus?

**Answer.** A genus law in three cells, with one open question at its centre.

| anchoring curve Γ (affine plane curve over K) | Diophantine problem of (K; +, 0, 1, Γ) | status |
|---|---|---|
| a parabola, or a hyperbola with K-rational asymptote directions | ≡ H10(K): squaring and then multiplication are positive-existentially definable. Undecidable for K = ℚ and every totally real K | PROVED (elementary + Bhargava–Burungale 2611.16130, 2612.08971) |
| a conic with no K-rational asymptote direction (ellipse type) | unknown | OPEN |
| an elliptic curve E, rank E(K) = 0 | decidable (linear algebra over K with finitely many points) | PROVED |
| an elliptic curve E, rank ≥ 1 | every Diophantine set is a linear image of a finite union of cosets of subgroups of E(K)^n (Faltings). The problem is **decidable relative to Mordell–Weil generators**, given the announced effective Faltings statement with cosets. Hence it is decidable for every E with Ш(E/K)[p^∞] finite for some p | structure PROVED (Faltings); decidability given announced `EffectiveFaltingsCosets` (Alpöge 2026) via EffectiveMordellLangForFinitelyGeneratedGroups, Thm 1 |
| genus ≥ 2 | Γ(K) is finite, so the structure is (K; +) with finitely many named pairs: decidable once Γ(K) is listed | PROVED; listing Γ(K) given the announced effective Mordell statement |

So the elliptic cell is the only place where Γ(K) is infinite and the structure stays tame: no ring is interpreted by the obvious gadgets. The decision procedure needs exactly the two inputs that rational points on subvarieties of abelian varieties need, Mordell–Weil generators and effective Mordell–Lang.

## Results

**Theorem A (structure).** Every Diophantine subset D ⊂ K^m of 𝔄_E (parameters allowed) has the form

  D = ⋃_{i=1}^{N} { u ∈ K^m : C u ∈ d − A·c(P_i + B_i(K)) },

where:
- c : E^n_aff → K^{2n} is the coordinate map;
- A, C, d are matrices and a vector over K, computable from the formula;
- each P_i + B_i is a coset of an abelian subvariety B_i ⊂ E^n contained in the linear section E^n ∩ L of E^n by a computable affine subspace L.

*Proof:* eliminate the free variables by linear algebra, then apply Faltings' theorem to E(K)^n ∩ (E^n ∩ L).

**Theorem B (decidability).**
- The Diophantine problem of 𝔄_E, uniformly in E and with parameters from K, is decidable relative to an oracle that returns generators of E(K), given the announced `EffectiveFaltingsCosets` statement.
- Without the announced statement it is decidable when rank E(K) = 0.

**Theorem C (genus-zero cells).** For the parabola y = x², z = xy is pp-definable by

  ∃u, v, w (Γ(x+y, u) ∧ Γ(x, v) ∧ Γ(y, w) ∧ 2z = u − v − w).

For the hyperbola xy = 1, squaring is pp-definable from 1/x − 1/(x+1) = 1/(x² + x), using a three-way disjunction at x ∈ {0, −1}. Every conic of these two affine types over K is K-affinely equivalent to one of them. So the problem is ≡ H10(K), and it is undecidable over ℚ and over totally real fields.

**Proposition D (multiplication is not absent, only confined).** If E has a K-rational 2-torsion point T = (e, 0), then for every P ∈ E(K) ∖ {O, T}:

  x(P)·x(P + T) = e·x(P) + e·x(P + T) + f′(e) − e²,

where y² = f(x). So the graph of multiplication restricted to the infinite curve-like set {(x(P), x(P+T))} is Diophantine in 𝔄_E. Theorem A says that such relations live on cosets of abelian subvarieties. Whether a product set A × A with A infinite can carry multiplication is the open question below.

## Open questions

1. **Is ℤ Diophantine in (ℚ; +, 0, 1, Γ_E) when rank E(ℚ) ≥ 1?** By Theorem A this asks whether a function f = λ ∘ c, which is regular on a coset of an abelian subvariety away from the pull-backs of O, can take infinitely many integer values on a finitely generated group.
   - If the polar divisor of f is ample and disjoint from its base locus, Faltings' theorem on integral points of abelian varieties minus an ample divisor says no.
   - In general the base locus forces a blow-up, and the question becomes a gcd-type problem for abelian varieties. That problem is covered by Vojta's conjecture, but not by any proved theorem we know.
2. The ellipse-type conic cell.
3. Unconditional decidability for rank one. Linear relations among x(mP) are an elliptic analogue of S-unit equations. Primitive divisors of elliptic divisibility sequences handle single-term cancellation, but not p-adic near-cancellation between ±P.

## Prior art

Faltings (Mordell–Lang for abelian varieties); Hrushovski (model theory of Mordell–Lang); the decidability of the existential theory of a finitely generated abelian group (Presburger, Szmielew). The genus-zero definitions of squaring are elementary and surely folklore. Our packages: EffectiveMordellLangForFinitelyGeneratedGroups (the conditional algorithm used in Theorem B), PlaneCubicsCarryNoConcurrenceWall (the projective counterpart: incidence instead of addition), TwoProductsCannotDefineTheNaturals. We did not find the structure (K; +, Γ_E) studied as an H10 problem.

## Credits

G. Faltings; P. Vojta; E. Hrushovski; M. Presburger; W. Szmielew; J. Robinson; M. Bhargava, A. Burungale; L. Alpöge and coauthor (announced statements, December 2026; proofs not public).

Files: [Proof.md](Proof.md).
