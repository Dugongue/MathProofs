# Degree sets into a fixed target: closure under self-degrees, subgroups for tori, and the cubic-form problem for CP³

Status: informal, not independently audited. Theorems 1, 2 and 4 and Corollaries 1 and 3 are proved in full in `Proof.md`. Theorem 3 is proved modulo Siegel's algorithm for quadratic Diophantine equations. Theorem 5 is proved modulo Wall's classification of simply connected spin 6-manifolds. Theorem 2(b) uses Sullivan's realisation of trilinear forms. These three are cited and not re-derived. The question Q2′ at the end is OPEN.

## The question

D(M, N) is the set of degrees of maps M → N between closed connected oriented n-manifolds. FixedObjectUniversalityForDecisionProblems (Open question 2) asked for one closed manifold N and a computable family M_e with

  D(M_e, N) = {0} ∪ W_e ∪ (−W_e) for every e.   (Q2)

The known realisation of symmetric c.e. sets as degree sets (SymmetricComputablyEnumerableDegreeSets) uses a target that depends on the set.

## Answer

Q2 as stated is impossible for most targets, and the obstruction is elementary. A degree set into N is closed under multiplication by the self-degrees D(N, N), and it is finite whenever N has positive simplicial volume. So a target for Q2 must be *inflexible* (D(N, N) ⊆ {−1, 0, 1}) and have simplicial volume zero. Three natural fixed targets are then computed exactly. For tori, every degree set is a subgroup cℤ. For CP², every degree set is the value set of an integral quadratic form, so it is decidable. For CP³, the uniform problem is equivalent to representing integers by integral cubic forms.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | Closure law: D(N, N) · D(M, N) · D(M, M) ⊆ D(M, N) | PROVED |
| Cor 1 | If a fixed N satisfies Q2 then D(N, N) ⊆ {−1, 0, 1} and ‖N‖ = 0. The same holds for a fixed source M with varying targets: D(M, M) ⊆ {−1, 0, 1} is necessary | PROVED (with Gromov's degree inequality) |
| Lemma | The value set of every integral multilinear form T is c(T)ℤ, where c(T) is the gcd of the coefficients of T | PROVED |
| **Thm 2** | (a) For every closed oriented n-manifold M, D(M, Tⁿ) = c_M ℤ, where c_M is the gcd of all ⟨a_1 ∪ … ∪ a_n, [M]⟩, a_i ∈ H¹(M; ℤ); it is computable from a triangulation. (b) For n ≥ 3 every cℤ (c ≥ 0) occurs; for n ≤ 2 only {0} and ℤ occur. So the degree sets into a torus are exactly the subgroups, and sets such as 2ℤ ∪ 3ℤ, which are closed under the self-degrees ℤ of Tⁿ, never occur | PROVED; (b) for n ≥ 3 modulo Sullivan's realisation theorem |
| **Thm 3** | For every closed oriented 4-manifold M, D(M, CP²) = {Q_M(x, x) : x ∈ H²(M; ℤ)}, the value set of the intersection form. It is decidable, uniformly in M | PROVED modulo Siegel (1972) |
| Thm 4 | If ‖N‖ > 0, then D(M, N) ⊆ [−B(M), B(M)] with B computable from a triangulation of M. So M ↦ D(M, N) is a c.e. subset of a computable finite interval (limit-computable as a finite set) | PROVED (Gromov) |
| **Thm 5** | For every closed oriented 6-manifold M, D(M, CP³) = {μ_M(x, x, x) : x ∈ H²(M; ℤ)}, the value set of the cubic form of M. Every form 2μ(x, x, x), μ a symmetric integral trilinear form, occurs. Hence the uniform problem "d ∈ D(M, CP³)?" is Turing-equivalent to the representation problem "d ∈ F(ℤ^b)?" for classically integral cubic forms F | PROVED modulo Wall (1966) |
| Cor 3 | For each of the targets S^n, Tⁿ, CP², and every target with ‖N‖ > 0 or with a self-map of degree ≥ 2, Q2 fails. The same holds for every strongly inflexible target, in particular every simply connected target whose minimal model is rationally inflexible (SimplyConnectedStronglyInflexibleManifolds) | PROVED |

## Consequences

- *Fixed-target Murphy's law needs an inflexible target of simplicial volume zero that is not strongly inflexible.* Simply connected targets whose minimal model is rationally inflexible (Arkowitz–Lupton, Crowley–Löh, Amann, Costoya–Viruel, and the blocks of Costoya–Muñoz–Viruel 2024) are excluded: they are strongly inflexible, so every D(M, N) is finite (SimplyConnectedStronglyInflexibleManifolds). The remaining candidates are inflexible nilmanifolds (Dyer's Lie algebra; see NilmanifoldTargetsAndTheDegreeSetZLeqOne) and other aspherical targets, and simply connected inflexible targets whose minimal model is not rationally inflexible, such as the 729-dimensional example of SimplyConnectedStronglyInflexibleManifolds. Hyperbolic, locally symmetric of non-compact type and all other targets with ‖N‖ > 0 are excluded by finiteness. Spheres, tori, projective spaces and every target with a self-map of degree ≥ 2 are excluded by closure.
- *Tori are completely rigid.* The fixed target Tⁿ realises exactly the subgroups of ℤ, and the realised subgroup is computable. So for this target every index-set question is decidable. This is the topological form of the fact that multilinear value sets carry no arithmetic: the readout ⟨a_1 ∪ … ∪ a_n, [M]⟩ has no constraint attached, and a one-term multilinear equation with no side conditions is always solvable up to its content. Universality for torus cup products appears only when several products are prescribed simultaneously (CupProductGatesOnThreeManifolds; TopDegreeProductsOfDegreeOneClassesOnClosedManifolds).
- *CP³ is the first fixed target whose degree problem is a genuine Diophantine question.* By Theorem 5 it is the representation problem for integral cubic forms in an unbounded number of variables. The decidability of that problem is not known to us. An undecidability proof would answer the "modulo cubes" version of Q2 for CP³.

## Open questions

- **Q2′ (corrected form of Q2).** Is there an inflexible N with ‖N‖ = 0 that is not strongly inflexible, and a computable family M_e with D(M_e, N) = {0} ∪ ±W_e? A positive answer must avoid both obstructions of Corollary 1.
- **Q2 modulo closure.** For a flexible fixed N, can the family D(M_e, N) realise every c.e. set up to the D(N, N)-closure? Tori: no (Theorem 2). CP³: equivalent to the cubic-form problem (Theorem 5).
- **Representation by cubic forms.** Is "∃ x ∈ ℤ^b : F(x) = d" decidable, uniformly in the integral cubic form F and in d?
- **Positive simplicial volume.** For a fixed closed hyperbolic N of dimension ≥ 3, is the finite set D(M, N) computable from M? Theorem 4 gives only limit-computability.

## Prior art

Gromov's inequality |deg f| · ‖N‖ ≤ ‖M‖ (Gromov, *Volume and bounded cohomology*, Publ. IHÉS 56 (1982)); the closure law and the description of maps into K(ℤⁿ, 1) and into CP^∞ by cohomology classes are standard. Löh–Uschold showed that degree sets are c.e. Recent degree-set papers (arXiv 2303.11922, 2301.13719, 2505.16285, 2607.27993) realise finite sets, progressions and monoids. We did not find the statement that degree sets into a torus are exactly the subgroups. It is elementary and may be folklore.

## Credits

M. Gromov; D. Sullivan; C. L. Siegel; F. Grunewald, D. Segal; C. T. C. Wall; C. Löh, M. Uschold; M. Arkowitz, G. Lupton; D. Crowley; J. Dyer (nilpotent Lie algebras); C. Costoya, V. Muñoz, A. Viruel and coauthors (degree sets).
