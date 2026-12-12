# Rational curves, Hasse failures and other decision problems on varieties over every number field: proofs

Status: written proof, not independently audited. Items marked OPEN are not resolved here.

## 0. Inputs

K is a number field. SPGI means smooth, projective and geometrically integral. n_K is as in the package SmoothProjectiveRationalPointsAndTheHassePrincipleAreManyOneCompleteInBoundedDimensionOverEveryNumberField (cited as [SP]).

- **(★)** ℤ is Diophantine in K (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971).
- **[SP], Theorem 3.2.** f ↦ Y_f is computable, Y_f is SPGI of dimension n + 3 and everywhere locally soluble, and Y_f(K) ≠ ∅ exactly when f has a K-zero.
- **[SP], Corollary 3.5.** Y_f contains a K-rational curve exactly when Y_f(K) ≠ ∅.

A *K-rational curve* on X is the image of a nonconstant K-morphism ℙ^1_K → X.

## 1. Rational curves through a given point

**Theorem 1.1.** For every K, the following problem is Σ⁰₁-complete under many-one reductions. Input: a projective geometrically integral K-variety X and a point P ∈ X(K). Question: is there a K-rational curve on X through P? It stays complete when restricted to cones over SPGI varieties with P the vertex, and also for the plain question "does X contain a K-rational curve?".

*Proof.* Membership: search for a morphism ℙ^1 → X, given by forms of some degree without common zero, that is nonconstant and sends a K-point to P.

Hardness. Let B ⊆ ℙ^N be SPGI and let X = Ĉ(B) ⊆ ℙ^{N+1} be its projective cone with vertex P = (0 : ⋯ : 0 : 1). X is projective and geometrically integral, because its homogeneous coordinate ring is that of B with one free variable adjoined. Let pr: X ∖ {P} → B be the projection from the vertex.
- If b ∈ B(K), the ruling line through P and b is a K-rational curve through P.
- Conversely, let γ: ℙ^1 → X be nonconstant. Then γ^{−1}(P) is finite, and pr ∘ γ is a rational map ℙ^1 ⇢ B. It extends to a morphism, since ℙ^1 is a smooth curve and B is projective. That morphism sends ℙ^1(K) ≠ ∅ into B(K).

So each of "X contains a K-rational curve" and "X contains one through P" is equivalent to B(K) ≠ ∅. Take B = Y_f. ∎

**Remark 1.2.** For SPGI X with a given P ∈ X(K), the problem is OPEN. A smooth projective model of the cone is birational to B × ℙ^1, so by Lang–Nishimura it has no K-point when B(K) = ∅. Hence the vertex trick has no smooth analogue, and another gadget would be needed.

## 2. Hasse failures and complete obstructions

Call O a *c.e. obstruction* if it is a computably enumerable set of (presentations of) varieties with O ∩ {X : X(K) ≠ ∅} = ∅. Examples: the set of X with X(A_K) = ∅; for a fixed class where the relevant evaluations are effective, the set of X with an explicit finite set of Azumaya algebras B and a verified proof that X(A_K)^B = ∅ (as in Kresch–Tschinkel for surfaces).

**Theorem 2.1.** Let d ≥ n_K + 3 and let O be any c.e. obstruction. There are infinitely many pairwise non-K-isomorphic SPGI K-varieties of dimension d that are everywhere locally soluble, have no K-point, and are not in O.

*Proof.* Let H_d be the set of everywhere locally soluble, pointless SPGI varieties of dimension d. By [SP], Corollary 3.4, H_d is Π⁰₁-complete, so it is not c.e. Suppose only finitely many K-isomorphism classes X_1, …, X_r of members of H_d lie outside O. Then

H_d = (O ∩ ELS_d) ∪ {X : X ≅_K X_i for some i}.

Here ELS_d, the set of everywhere locally soluble SPGI varieties of dimension d, is decidable, and "X ≅_K X_i" is Σ⁰₁ (search for an isomorphism). So H_d would be c.e., a contradiction. ∎

**Corollary 2.2.** Over every number field, in every dimension d ≥ n_K + 3, no obstruction with finite checkable certificates explains all failures of the Hasse principle for SPGI varieties. The unexplained failures are infinite in number and cannot be listed by any algorithm.

## 3. The other decision problems

Write ≤ for the arithmetical upper bound, which in each case comes from an explicit search.

**Proposition 3.1 (upper bounds).**
(a) Existence of a zero-cycle of degree 1, and more generally "index(X) divides n": Σ⁰₁.
(b) Weak approximation ("X(K) is dense in ∏_{v ∈ S} X(K_v) for every finite S"): Π⁰₂.
(c) "X(K) is Zariski dense" and "X(K) is infinite": Π⁰₂.
(d) K-unirationality and K-rationality: Σ⁰₁.

*Proof.* (a) Closed points of X correspond to Galois orbits of K̄-points. Enumerate number fields L and points of X(L). The index divides n exactly when some finite family of closed points has degrees with gcd dividing n.

(b) Opens in X(K_v) have a countable basis of boxes with algebraic centres and rational radii. "Box ∩ X(K_v) ≠ ∅" is decidable by quantifier elimination for ℝ, ℂ and finite extensions of ℚ_p. So WA is "for all S and all boxes meeting X(A_S), there exists a K-point in the boxes".

(c) For all proper closed Z (respectively all n), there exists a K-point outside Z (respectively n distinct K-points).

(d) Search for a dominant (respectively birational) rational map from projective space. Dominance and birationality of an explicit map are decidable. ∎

**Proposition 3.2 (periods of torsors).** Let A be an abelian variety over K and X an A-torsor, both given explicitly. "The period of [X] ∈ H^1(K, A) divides n" is equivalent to (nX)(K) ≠ ∅, where nX is a torsor computable from X. It is decidable if Ш(A) is finite: Manin's theorem (Skorobogatov, *Torsors and Rational Points*, Thm 6.2.3) makes the Brauer–Manin obstruction, computed by descent, the only one for torsors under abelian varieties. The finiteness of Ш is NOT among the 41 confirmed statements, so this row remains conditional.

**Observation 3.3.** Y_f is never K-unirational: the map U_f → C_aff induces a dominant rational map Y_f ⇢ C onto a curve of genus 2, and a unirational variety admits no such map. Y_f also never satisfies weak approximation when it is everywhere locally soluble: its K-points lie over the finitely many K-points of C, so they are not Zariski dense. So the encoding of [SP] says nothing about unirationality or weak approximation; it is built to defeat both.

## 4. Table (every number field K)

| Problem | Class | Verdict |
|---|---|---|
| K-point on SPGI, dimension d ≥ n_K + 3 | SPGI | Σ⁰₁-complete ([SP]) |
| Hasse principle, dimension d ≥ n_K + 3 | SPGI | Σ⁰₁-complete ([SP]) |
| Hasse principle | projective geometrically integral | Σ⁰₁-complete (earlier package) |
| contains a K-rational curve, d ≥ n_K + 3 | SPGI | Σ⁰₁-complete ([SP], Cor. 3.5) |
| K-rational curve through a given K-point | projective geometrically integral (cones) | Σ⁰₁-complete (Thm 1.1) |
| K-rational curve through a given K-point | SPGI | OPEN (Rem. 1.2) |
| Brauer–Manin / étale-Brauer sufficiency | projective geometrically integral | Σ⁰₁-hard (earlier package) |
| Brauer–Manin / étale-Brauer sufficiency | SPGI | OPEN |
| HP failures outside any c.e. obstruction, d ≥ n_K + 3 | SPGI | infinitely many, non-c.e. (Thm 2.1) |
| zero-cycle of degree 1 / index divides n | any | Σ⁰₁; hardness OPEN |
| period of a torsor under an abelian variety | torsors | decidable if Ш finite (conditional); unconditionally OPEN |
| weak approximation | any | Π⁰₂; hardness OPEN |
| Zariski density / infinitude of K-points | any | Π⁰₂; hardness OPEN |
| K-unirational, K-rational | any | Σ⁰₁; hardness OPEN |

## 5. Open questions

1. Rational curves through a given point on SPGI varieties.
2. Σ⁰₁-hardness of the index or of zero-cycles of degree 1. The curve gadget does not help, because curves have closed points of all large degrees.
3. Π⁰₂-completeness of weak approximation.
4. Brauer–Manin sufficiency for SPGI varieties.

## References

L. Alpöge et al. (Dec 2026, confirmed). M. Bhargava, A. Burungale, arXiv 2611.16130, 2612.08971. B. Poonen, JEMS 11 (2009). A. Kresch, Y. Tschinkel, Effectivity of Brauer–Manin obstructions, Adv. Math. 218 (2008). Yu. Manin (1971). A. Skorobogatov, Torsors and Rational Points (2001). S. Lang; H. Nishimura (Lang–Nishimura lemma). Companion packages: SmoothProjectiveRationalPointsAndTheHassePrincipleAreManyOneCompleteInBoundedDimensionOverEveryNumberField, HassePrincipleAndBrauerManinSufficiencyAreUndecidableOverEveryNumberField, HypersurfaceHassePrinciple.
