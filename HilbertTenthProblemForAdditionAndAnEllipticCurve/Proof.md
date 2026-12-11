# Proofs

Status: informal, not independently audited.

**Notation.** K is a number field and E : y² = f(x) = x³ + ax + b, with E^n_aff = (E ∖ {O})^n ⊂ 𝔸^{2n} and coordinate map c. A *pp formula* (positive existential formula) of 𝔄_E = (K; +, 0, 1, Γ_E) is ∃z̄ ⋀ (atoms), where an atom is either a linear equation over ℚ (with parameters from K, if parameters are allowed) or Γ_E(s, t) for linear terms s, t. Disjunctions can be moved outside, so a positive existential formula is a finite disjunction of pp formulas.

## Theorem A

Take a pp formula φ(ū) with n atoms Γ_E(s_j, t_j). Introduce new variables (x_j, y_j) with x_j = s_j, y_j = t_j and the atoms Γ_E(x_j, y_j). Then φ(ū) is equivalent to

  ∃ w̄ ∃ P ∈ E^n_aff(K) : A c(P) + B w̄ + C ū = d,

where w̄ ∈ K^k collects the remaining existential variables. Let π be a projection with ker π = im B. Applying π, the condition becomes

  ∃P : π A c(P) + π C ū = π d.

Conversely, every solution of the projected system lifts to some w̄. Write A′ = πA, C′ = πC, d′ = πd. Then D = {u : C′u ∈ d′ − A′c(P) for some P ∈ E^n_aff(K)}.

The set of P with d′ − A′c(P) ∈ im C′ is Y = E^n_aff(K) ∩ L for a computable affine subspace L of 𝔸^{2n}. Let X be the Zariski closure of E^n_aff ∩ L in E^n. By Faltings' theorem (Mordell–Lang for the finitely generated group E(K)^n), X(K) is a finite union of cosets (P_i + B_i)(K) with P_i + B_i ⊂ X. Then Y = X(K) ∩ E^n_aff, and D is the stated finite union, with each coset intersected with E^n_aff. ∎

## Theorem B

**Rank 0.** E(K) is finite and computable (torsion: reduce at good primes, and use the division polynomials). The atoms then range over a finite list. The problem becomes finitely many linear systems over K: decidable.

**Rank ≥ 1, relative to generators.** Given generators of E(K), Γ := E(K)^n has explicit generators. The announced statement `EffectiveFaltingsCosets` gives an algorithm computing Γ ∩ X as a finite union of cosets γ + Γ′, with Γ′ given by generators (EffectiveMordellLangForFinitelyGeneratedGroups, Theorem 1, which uses that announced statement). Apply the same algorithm to X ∩ Z_j, where Z_j = {P_j = O}, j = 1, …, n.

Then Y ≠ ∅ iff some coset γ + Γ′ ⊂ Γ ∩ X is not covered by the finitely many cosets that make up Γ ∩ X ∩ ⋃Z_j. Coverage of a coset of a finitely generated abelian group by finitely many cosets is decidable. By B. H. Neumann's lemma, a covering stays a covering after discarding the cosets of infinite index in Γ′. The remaining finite-index situation reduces to a finite quotient, which can be checked exhaustively. ∎

If Ш(E/K)[p^∞] is finite for some p, generators of E(K) are computable: compute the rank (RanksOverInfiniteAlgebraicExtensionsAndEllipticTiers, Theorem 7), find that many independent points, and saturate (TheBirchSwinnertonDyerConjectureIsPiOne, Lemma 3; the argument works over any number field with a height gap). The oracle is then unnecessary.

## Theorem C

**Parabola.** Γ = {(x, x²)}. Then (x+y)² − x² − y² = 2xy, so z = xy ⇔ ∃u, v, w (Γ(x+y, u) ∧ Γ(x, v) ∧ Γ(y, w) ∧ 2z = u − v − w). Every pp formula of (K; +, ·) translates, so the Diophantine problem of the structure is H10(K).

**Hyperbola.** Γ = {(x, 1/x) : x ≠ 0}. For x ∉ {0, −1}, 1/x − 1/(x+1) = 1/(x² + x). So

  q = x² ⇔ (x = 0 ∧ q = 0) ∨ (x = −1 ∧ q = 1) ∨ ∃a, b, c (Γ(x, a) ∧ Γ(x+1, b) ∧ Γ(a − b, c) ∧ q = c − x).

Multiplication then follows as for the parabola.

**Affine types.** A non-degenerate affine conic over K, char 0, has either one point at infinity (a parabola) or two. With one point at infinity, it is K-affinely equivalent to y = x². With two points at infinity that are K-rational (rational asymptote directions), it is K-affinely equivalent to xy = 1: move the centre to the origin, take the asymptotes as axes, and scale. K-affine maps with coefficients in K preserve pp-definability, since multiplication by a constant of K is a parameter. Over ℚ the coefficients are rational and need no parameters: a rational scalar q·x is pp-definable from + alone.

**Undecidability.** H10(ℚ) is undecidable (Bhargava–Burungale, arXiv 2611.16130), and so is H10(K) for K totally real (arXiv 2612.08971). ∎

## Genus ≥ 2

Γ(K) is finite (Faltings). Once it is listed, the structure is (K; +) together with finitely many constants, and its pp problem is linear algebra. Listing Γ(K) for the smooth projective model is possible given the announced effective Mordell statement. The finitely many singular and boundary points are handled directly. ∎

## Proposition D

Let T = (e, 0) with f(e) = 0, so f(x) = (x − e)(x − e′)(x − e″). The translation formula gives

  x(P + T) = e + (e − e′)(e − e″)/(x(P) − e) = e + f′(e)/(x − e).

Write x′ = x(P + T). Then

  x·x′ = e·x + f′(e)·x/(x − e) = e·x + f′(e) + e·f′(e)/(x − e) = e·x + f′(e) + e(x′ − e).

This holds for P ∉ {O, T}. ∎

## What could be wrong

- Theorem B inherits every caveat of EffectiveMordellLangForFinitelyGeneratedGroups: the announced statement, the effective Poincaré complements, and the handling of the special locus.
- The coset-covering decision is standard, but we have only sketched it.
