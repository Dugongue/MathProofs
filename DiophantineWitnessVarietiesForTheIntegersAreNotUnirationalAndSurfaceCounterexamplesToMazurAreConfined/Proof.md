# Diophantine witness varieties for the integers are not unirational, and surface counterexamples to Mazur are confined: proofs

Status: written proof, not independently audited.

## 0. Conventions and inputs

K is a number field and v an archimedean place, so K_v is ℝ or ℂ, and K is dense in K_v. Varieties are geometrically integral unless they are called otherwise. For a variety X, cl_v(S) denotes the closure of S ⊆ X(K_v) in the analytic topology.

- **(★)** ℤ is Diophantine in K (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971).
- **(BL)** Bombieri–Lang non-density: if X is of general type, X(K) is not Zariski dense (Alpöge et al., statement 25, confirmed).
- **(Fa)** Faltings: curves of genus ≥ 2 have finitely many K-points.
- **(Sub)** Subanalytic geometry (Bierstone–Milman, IHÉS 67, 1988). Semialgebraic and compact real-analytic subsets are subanalytic. The image of a subanalytic set under a proper real-analytic map is subanalytic. A relatively compact subanalytic set has finitely many connected components. The closure of a subanalytic set is subanalytic.
- **(Cur)** For every curve C over K, cl_v(C(K)) has finitely many connected components. This is Proposition 4.1 of HassePrincipleAndBrauerManinSufficiencyAreUndecidableOverEveryNumberField: genus ≥ 2 is finite, genus 0 is dense in a circle, and genus 1 is a closed subgroup of a compact Lie group.

**Definition.** A *witness pair* (V, π) consists of a variety V over K with V(K) Zariski dense and a regular function π: V → 𝔸^1, such that π(V(K)) is infinite and contained in a set D ⊆ K that is closed and discrete in K_v. Example: let W be the variety of any Diophantine definition of an infinite subset of ℤ (e.g. of ℤ itself, by (★)). Some K-irreducible component V of the Zariski closure of W(K) gives a witness pair with D = ℤ. It is geometrically integral, as shown in AbelianImagesAndDiophantineIntegersOverEveryNumberField, Proposition 2.1. Here ℤ is closed and discrete in ℝ and in ℂ.

## 1. Tame parametrisations

**Lemma 1.1.** Let T = ℙ^m × A, with A an abelian variety over K and A(K) Zariski dense in A (m ≥ 0; A = 0 is allowed). Let T° ⊆ T be a dense open subvariety. Then T°(K) is Zariski dense in T, and cl_v(T°(K)) ∩ T°(K_v) has finitely many connected components.

*Proof.* T(K) = ℙ^m(K) × A(K) is Zariski dense, so T°(K) = T(K) ∩ T° is too. Let G := cl_v(A(K)), a closed subgroup of the compact Lie group A(K_v). Then G is a compact embedded real-analytic submanifold with finitely many components. K is dense in K_v, so cl_v(T(K)) = F := ℙ^m(K_v) × G, a compact real-analytic, hence subanalytic, subset of T(K_v). Since T°(K_v) is open,

cl_v(T°(K)) ∩ T°(K_v) = F ∩ T°(K_v).

This uses the fact that for an open set O, cl(S ∩ O) ∩ O = cl(S) ∩ O. The set F ∩ T°(K_v) is F minus the closed algebraic set (T ∖ T°)(K_v). It is subanalytic and relatively compact in the compact T(K_v), so by (Sub) it has finitely many components. ∎

**Theorem 1.2.** Let (V, π) be a witness pair. There is no dominant rational map φ: ℙ^m × A ⇢ V over K with A an abelian variety such that A(K) is Zariski dense in A. In particular:
(a) V is not K-unirational;
(b) V is not K-birational to ℙ^m × A for any abelian variety A (including A = 0: V is not K-rational);
(c) V is not K-birational to C × ℙ^m for a curve C.

*Proof.* Let T = ℙ^m × A, let T° be the domain of φ, and put ρ := π ∘ φ: T° → 𝔸^1, a regular function. Then φ(T°(K)) ⊆ V(K), so ρ(T°(K)) ⊆ D. Let Φ := cl_v(T°(K)) ∩ T°(K_v), and let Φ_1, …, Φ_k be its connected components (Lemma 1.1).

Now ρ is continuous on T°(K_v). It maps T°(K), which is dense in Φ, into D, so it maps Φ into cl_v(D) = D. Each ρ(Φ_i) is connected and contained in the discrete set D, hence is a point. So ρ takes at most k values on T°(K). Since T°(K) is Zariski dense in T (Lemma 1.1), ρ is constant, and then φ(T°) lies in one fibre of π.

That fibre is a proper closed subset of V, because π is nonconstant on V: π(V(K)) is infinite. This contradicts dominance.

For (a): a unirational V is dominated by ℙ^m, the case A = 0.
For (b): if V is birational to T, then T(K) is Zariski dense, because V(K) is. Since ℙ^m(K) is dense, A(K) is dense in A.
For (c): if C has genus ≥ 2, then C(K) is finite, so (C × ℙ^m)(K) is not dense and V(K) could not be dense. If C has genus 0 with a K-point, then C ≅ ℙ^1. If C has genus 1, then C(K) is dense, so C is an elliptic curve with infinitely many points, and this is (b). ∎

**Remark 1.3.** Theorem 1.2 holds for *every* Diophantine definition of *every* infinite subset of ℤ (or of 𝒪_K, or of any infinite D closed and discrete at one archimedean place), with any number of unknowns. It says the witness geometry of (★) can never be rational, unirational, or of abelian-times-projective type. It is consistent with (BL): witness components have dense points, so they are not of general type either. Their place in the classification is strictly between, for example rationally connected but not unirational over K, or of Kodaira dimension 0 or 1 without abelian or rational parametrisations.

## 2. Surfaces and Mazur's conjecture

**Mazur at v** for a variety X means that cl_v(X(K)) has finitely many connected components. Over every K the conjecture fails in some dimension (package MazurTopologyConjectureFailsAtEveryPlaceOfEveryNumberField), and the least such dimension satisfies 2 ≤ d_M(K, v) ≤ n_ℤ(K) + 1 (HassePrincipleAndBrauerManinSufficiencyAreUndecidableOverEveryNumberField, §4).

**Lemma 2.1.** Let X be a variety whose K-points are not Zariski dense and whose Zariski closure of X(K) has dimension ≤ 1. Then X satisfies Mazur at v.

*Proof.* X(K) lies in a finite union of curves and points. Apply (Cur) to each curve. ∎

**Theorem 2.2.** Let S be a surface over K and v archimedean. S satisfies Mazur at v in each of these cases:
1. S(K) is not Zariski dense. This includes every surface of general type, by (BL), and every surface birational to C × ℙ^1 with C of genus ≥ 2.
2. S is K-birational to ℙ^2.
3. S is K-birational to E × ℙ^1 with E an elliptic curve.
4. S is K-birational to an abelian surface.

*Proof.* (1) is Lemma 2.1, because the Zariski closure of S(K) is then a finite union of curves and points.

In (2)–(4), let T be ℙ^2, E × ℙ^1 or A, and let ψ: T° → S° be an isomorphism of dense opens. If T(K) is not dense, then S(K) is not dense either (it lies in S° ∪ (S ∖ S°)), and (1) applies. Otherwise A(K) or E(K) is dense and Lemma 1.1 applies to T°. We have

S(K) = ψ(T°(K)) ∪ (S ∖ S°)(K),

and S ∖ S° is a finite union of curves and points, with finitely many components by (Cur).

For the first part, ψ is a homeomorphism T°(K_v) → S°(K_v). So cl_v(ψ(T°(K))) = cl_v(ψ(Φ)), where Φ := F ∩ T°(K_v) as in Lemma 1.1. Let Γ ⊆ T̄ × S̄ be the closure of the graph of ψ, for projective compactifications T̄ ⊇ T and S̄ ⊇ S. The set {(a, ψ(a)) : a ∈ Φ} is subanalytic and relatively compact in Γ(K_v). Its closure is compact and subanalytic, and its image under the proper projection to S̄(K_v) is cl_{S̄}(ψ(Φ)), which is subanalytic by (Sub). Intersect with the open set S(K_v): the result is subanalytic and relatively compact in S̄(K_v), so it has finitely many components.

A finite union of sets with finitely many components each has finitely many components. ∎

**Corollary 2.3 (where a surface counterexample can live).** Let S be a smooth projective surface over K with S(K) Zariski dense that fails Mazur at some archimedean place. Then κ(S) ∈ {−∞, 0, 1}, and S is of one of these types:
- (R) geometrically rational but not K-rational;
- (E) geometrically ruled over an elliptic curve E of positive rank, but not K-birational to E × ℙ^1, that is, the generic conic has no K(E)-point;
- (K0) a K3, Enriques or bielliptic surface;
- (K1) a properly elliptic surface.

*Proof.* κ = 2 is excluded by Theorem 2.2(1). Suppose κ = −∞. Then S is geometrically birationally ruled over a curve C, which is defined over K as the base of the ruling when g(C) ≥ 1.
- If g(C) ≥ 2, then S(K) lies over the finite set C(K), so it is not dense.
- If g(C) = 1 and C(K) is finite, the same holds.
- If g(C) = 1 and C(K) is infinite, then C = E is an elliptic curve of positive rank. If moreover the generic fibre has a K(E)-point, then S is K-birational to E × ℙ^1 and Theorem 2.2(3) applies. Otherwise S is of type (E).
- If g(C) = 0, then S is geometrically rational. It is either K-rational, so Theorem 2.2(2) applies, or of type (R).

Suppose κ = 0. The minimal model is abelian, K3, Enriques or bielliptic (or a twisted form). A geometrically abelian S with a K-point is an abelian surface, and Theorem 2.2(4) applies. The rest is (K0). Finally, κ = 1 is (K1). ∎

So the open question d_M(K, v) = 2 is a question about these four classes only.

## 3. The Hindry–Silverman union form of Bombieri–Lang

(BL-union) for X with X(K) dense: the union of φ(A(K) ∩ dom φ), over all abelian φ: A ⇢ X, is Zariski dense in X. This is the form Koenigsmann takes from Hindry–Silverman §F.5.2. It is OPEN in general (package AbelianImagesAndDiophantineIntegersOverEveryNumberField). Its single-map and finite-union strengthenings are FALSE over every K.

**Lemma 3.1.** Let γ: ℙ^1 ⇢ X be a nonconstant K-rational map, and let P = γ(a) with a ∈ ℙ^1(K) in the domain of γ. Then P ∈ φ(E(K) ∩ dom φ) for some abelian φ: E ⇢ X with E an elliptic curve.

*Proof.* Choose an elliptic curve E over K and a degree-2 map β: E → ℙ^1 with β(O) = a. For example, move a to ∞ by an automorphism of ℙ^1 over K, and take E: y² = x³ + x + b with x-coordinate β, choosing b ∈ K so that E is nonsingular. Put φ = γ ∘ β. This is a nonconstant rational map, O lies in its domain, and φ(O) = P. ∎

**Theorem 3.2.** (BL-union) holds over every K for:
- every curve;
- every K-unirational variety;
- every variety K-birational to ℙ^m × A with A(K) dense;
- every surface in cases (1)–(4) of Theorem 2.2.

*Proof.*
- **Curves.** Genus ≥ 2 has no dense points. Genus 0 with a point is covered by Lemma 3.1. Genus 1 with dense points is the identity map of an elliptic curve.
- **Unirational X.** Let χ: ℙ^m ⇢ X be dominant, with domain O. For p ∈ O(K), choose a K-line ℓ ∋ p on which χ is nonconstant. Such a line exists, because χ is nonconstant near p and the lines through p dominate ℙ^m. Then χ|_ℓ is a rational map ℙ^1 ⇢ X with p in its domain. By Lemma 3.1, every point of χ(O(K)) lies in an abelian image. The set χ(O(K)) is Zariski dense, since O(K) is dense in ℙ^m.
- **ℙ^m × A.** The images of the translates {p} × A, for p ∈ ℙ^m(K) in the domain of the birational map, are abelian images, and their union is dense.
- **Surfaces.** Case (1) is vacuous. Cases (2)–(4) are instances of the previous items. ∎

**Corollary 3.3.** A counterexample to (BL-union) is neither a curve, nor K-unirational, nor K-birational to ℙ^m × A. Among surfaces it has one of the types (R), (E), (K0), (K1) of Corollary 2.3. The witness components of Diophantine definitions of ℤ, which are the natural candidates, satisfy the same exclusions by Theorem 1.2.

## 4. Open questions

1. A surface counterexample to Mazur in the classes (R), (E), (K0), (K1). Type (E) reduces to the shape of {b ∈ E(K) : the conic over b has a K-point} inside the closed subgroup cl_v(E(K)): infinitely many components would be needed.
2. (BL-union) for K3 surfaces and for elliptic surfaces with dense points.
3. Whether a witness component for ℤ can be rationally connected over K̄ (it cannot be K-unirational).

## References

L. Alpöge et al. (Dec 2026, confirmed), statement 25 (Bombieri–Lang). M. Bhargava, A. Burungale, arXiv 2611.16130, 2612.08971. G. Faltings (1983, 1991). E. Bierstone, P. Milman, Semianalytic and subanalytic sets, Publ. IHÉS 67 (1988). B. Mazur, The topology of rational points, Experiment. Math. 1 (1992). M. Hindry, J. Silverman, Diophantine Geometry, §F.5.2. J. Koenigsmann, Defining ℤ in ℚ, arXiv 1011.3424. Companion packages: AbelianImagesAndDiophantineIntegersOverEveryNumberField, MazurTopologyConjectureFailsAtEveryPlaceOfEveryNumberField, HassePrincipleAndBrauerManinSufficiencyAreUndecidableOverEveryNumberField.
