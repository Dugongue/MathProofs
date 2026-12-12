# Infinitely many rational points on projective hypersurfaces is equivalent to the affine problem over every number field: proofs

Status: written proof, not independently audited. Unconditional.

## 0. Conventions and inputs

K is a number field, 𝔭 a fixed finite prime of K. For a finite system F of polynomials over K, Inf_K(F) means "F = 0 has infinitely many solutions in K^n", Fin_K its negation, and Count_K(F) ∈ ℕ ∪ {∞} the number of solutions. For a projective variety X over K, INF(X) means X(K) is infinite.

Inputs.
- **Lemma 0.1 (𝔭-unit norm forms; RationalPointsOnGeometricallyIntegralProjectiveHypersurfacesAreManyOneCompleteOverEveryNumberField, Lemma 1.1).** For every m ≥ 1 there is a computable form N_m of degree m in m variables with v_𝔭(N_m(y)) = 0 for every primitive y ∈ O_𝔭^m. In particular N_m(y) = 0 with y ∈ K^m forces y = 0.
- **Local confinement (same package, Theorem 1.2).** If X ⊆ ℙ^N (N ≥ 3) is cut out by forms F_1, …, F_r with r ≥ 2 and every component of X has codimension ≥ 2, there is a computable form Φ such that H = V(Φ) is a geometrically integral hypersurface with H(K) = X(K). (The proof there does not use irreducibility of X.)
- InfinitelyManySolutionsOverNumberFieldsReduceToTheIntegers (Corollary 2.2): Inf_K ≤_m Inf_ℤ.

## 1. A projective closure with at most one rational point at infinity

**Theorem 1.1.** Given F = (f_1, …, f_k) ⊂ K[x_1, …, x_n] with n ≥ 2, one can compute a closed subvariety X_F ⊆ ℙ^{n+1} such that
(a) X_F(K) = ι(V(K)) ⊔ Z, where V = V(F) ⊆ 𝔸^n, ι(x) = [1 : x : N_n(x)], and Z ⊆ {[0 : … : 0 : 1]};
(b) X_F is geometrically integral if V is;
(c) whether Z is empty is decidable.

*Proof.* Let N = N_n (degree n ≥ 2). The graph Γ = {(x, w) : x ∈ V, w = N(x)} ⊆ 𝔸^{n+1} is closed and isomorphic to V via x ↦ (x, N(x)); so Γ(K) ↔ V(K). Embed 𝔸^{n+1} ⊂ ℙ^{n+1} by (x, w) ↦ [1 : x : w], with coordinates [z_0 : x : w], and let X_F be the closure of Γ. Its ideal is the homogenisation of the ideal of Γ with respect to z_0, computable from a Gröbner basis for a degree order.

Γ lies on the affine hypersurface w = N(x), whose closure is Q := {z_0^{n−1} w = N(x)}. So X_F ⊆ Q. On the hyperplane z_0 = 0, the equation of Q becomes N(x) = 0, whose only K-solution is x = 0 (Lemma 0.1). So every K-point of X_F with z_0 = 0 is [0 : 0 : 1]. Off z_0 = 0, X_F ∩ 𝔸^{n+1} = Γ, since Γ is closed in 𝔸^{n+1}. This proves (a). Closures of geometrically integral varieties are geometrically integral, which proves (b). (c) is a membership test of one point. ∎

**Corollary 1.2.** For every K and every finite system F, Count_K(X_F) = Count_K(F) + ε_F with ε_F ∈ {0, 1} computable. So INF, FIN, "exactly m points", and "|X(K)| ∈ M" for any M ⊆ ℕ ∪ {∞} on projective varieties over K are many-one equivalent to the same problems for affine systems over K. Zariski density also transfers: X_F(K) is dense in X_F iff V(K) is dense in V (V is open dense in its closure).

The reverse reductions are by affine charts: X(K) is the disjoint union of the K-points of the n + 1 standard charts minus overlaps, each an affine K-variety (charts are distinguished by which coordinate is the first nonzero one, which is a constructible condition expressible by the equations x_j = 0 for j < i together with an extra variable u with u x_i = 1). The disjoint union of finitely many affine systems is one affine system (add a variable t with ∏(t − j) = 0 and select system j when t = j).

## 2. Hypersurfaces

**Theorem 2.1.** For every number field K, INF on geometrically integral projective hypersurfaces is many-one equivalent to Inf_K, uniformly in K. The same holds for FIN, for "exactly m points" (with a computable shift by 0 or 1), and more generally for "|X(K)| ∈ M".

*Proof.* Given F in n variables, first add two dummy variables x_{n+1}, x_{n+2} with equations x_{n+1} = x_{n+2} = 0; this preserves solutions and makes every component of V(F) have codimension ≥ 2 in 𝔸^{n+2}, and n + 2 ≥ 3. Build X_F ⊆ ℙ^{n+3} by Theorem 1.1; its components still have codimension ≥ 2, and it is cut out by at least two forms. Apply local confinement: a geometrically integral hypersurface H_F ⊂ ℙ^{n+3} with H_F(K) = X_F(K). Then Count(H_F) = Count(F) + ε_F. The reverse direction is Corollary 1.2 (a hypersurface is a projective variety). ∎

**Corollary 2.2 (complexity).** Over every number field K, INF on geometrically integral projective hypersurfaces is:
- in Π⁰₂ and Σ⁰₁-hard (InfinitelyManyPointsAcrossRings, Theorem 1.1, transferred by Theorem 2.1);
- many-one reducible to Inf_ℚ (Weil restriction: (R_{K/ℚ}V)(ℚ) = V(K) bijectively) and to Inf_ℤ;
- Π⁰₂-complete if and only if Inf_K is.

In particular a proof that INF is Π⁰₂-complete on projective hypersurfaces over any number field would prove Π⁰₂-completeness of Inf_ℤ, the classical problem that is open without Matiyasevich's finite-fold hypothesis. Conversely, any finite-fold Diophantine definition of ℤ (or of a model of ℕ) in K, together with finite-fold representations over ℕ, makes INF on projective hypersurfaces over K Π⁰₂-complete.

## 3. What does not transfer, and why the nice case is different

**Proposition 3.1.** Zariski density, weak approximation and the Hilbert property are not preserved by the passage X_F ↦ H_F. After the dummy variables, X_F is a proper closed subset of H_F, so H_F(K) = X_F(K) is never Zariski dense in H_F, and density, the Hilbert property and weak approximation all fail on every H_F.

*Proof.* H_F(K) = X_F(K) ⊆ X_F ⊊ H_F, and non-dense sets are thin. For weak approximation: H_F is geometrically integral, so by Lang–Weil and Hensel it has smooth K_v-points for all v of large residue field; near such a point H_F(K_v) is a K_v-manifold of dimension n + 2 > dim X_F, so it contains a nonempty open set missing X_F(K_v) ⊇ H_F(K). ∎

**Remark 3.2 (nice varieties).** For smooth projective X the analogue of Theorem 2.1 is open. Two mechanisms change the count:
- resolving singularities changes the points over the singular locus, which may add a positive-dimensional exceptional set with infinitely many K-points or remove isolated singular K-points;
- the known smooth encodings (Poonen bundles, SmoothProjectiveHassePrincipleIsManyOneCompleteInDimensionTwoAboveTheUnknownCount) have Châtelet-surface fibres, so a single solution produces infinitely many K-points.
A smooth version would need a family of varieties with finitely many K-points over every K-point of an affine base and no K-point over the boundary. The family of fibres cannot have a rational section (it would extend over the boundary by the valuative criterion), so its fibres must acquire points "non-algebraically", as Châtelet surfaces do, but with finite point sets; no such device is known.

## References

M. Davis, Proc. AMS 1972 (on the number of solutions of Diophantine equations). Yu. Matiyasevich (finite-fold and single-fold representations). B. Poonen, JEMS 11 (2009). Alpöge et al. (Dec 2026, confirmed) and M. Bhargava, A. Burungale, arXiv 2612.08971, for the Σ⁰₁-hardness over every K. Companion packages: RationalPointsOnGeometricallyIntegralProjectiveHypersurfacesAreManyOneCompleteOverEveryNumberField, InfinitelyManySolutionsOverNumberFieldsReduceToTheIntegers, InfinitelyManyPointsAcrossRings, SmoothProjectiveHassePrincipleIsManyOneCompleteInDimensionTwoAboveTheUnknownCount.
