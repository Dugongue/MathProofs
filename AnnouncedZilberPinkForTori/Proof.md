# Proofs

The announced file ZilberPinkConjecture.lean states Zilber–Pink for "mixed Shimura" data given by a Lie lattice with a grading element w (ad w has eigenvalues in {0, 1, 2}), a rational subspace u of the weight-2 part, and arithmetic subgroups Γ ⊂ GL_n(Z). Its quantitative part MixedShimuraBounds.EffectiveBound says: if the datum has size ≤ s and Γ has index ≤ s, then for every closed set V cut out by forms of weight ≤ δ with characters of height ≤ δ, there are at most ack(26, δ + s + 1) optimal subvarieties of V.

## 1. Lemma 1 (the torus datum)

Fix N ≥ 1 and let n = N + 1, with basis w, e_1, …, e_N and brackets [w, e_i] = 2e_i, [e_i, e_j] = 0. The structure constants are integers of absolute value ≤ 2. Take D.w = w and D.u = 0. Then:

(i) *Datum axioms.* ad w acts by 0 on Q w and by 2 on g_2 = span(e_i), so ad w (ad w − 1)(ad w − 2) = 0. The centrality axiom is vacuous: the Killing form has κ(w, w) = tr((ad w)²) = 4N ≠ 0, so no non-zero x ∈ g_0 is orthogonal to w. The condition u ⊆ g_2 holds trivially.

(ii) *Period domain.* In the Lean predicate Pure, J ∈ g_0 = Qw must satisfy [J, s] = 0 for all s ∈ g_2, which forces J = 0. The weight-1 part is 0. Hence the period points are μ = (1 + ad s)(−w/2) = −w/2 + s for s ∈ C^N, a connected set ≅ C^N. At μ₀ = −w/2 + s₀, ad μ₀ + 1 kills every e_i and sends w ↦ w − 2s₀, so it has rank 1 and the complex dimension is n − 1 = N.

(iii) *Arithmetic group.* An automorphism a must fix g_2 pointwise and respect brackets. So a e_i = e_i and a w = λw + v, and [a w, e_i] = 2e_i forces λ = 1. It acts on period points by μ ↦ μ − v/2. Integral automorphisms are the translations by (1/2)Z^N, all of them. Hence Γ = all of them, with index 1, and Γ∖(period domain) ≅ (C^×)^N via x_j = e(2 s_j), where e(t) = exp(2πit).

(iv) *Forms.* The index axiom f((1 + ad s)ᵀ B) = e(χ·s) f(B), together with Γ-invariance, forces e(χ·v/2) = 1 for v ∈ Z^N, so χ ∈ 2Z^N. Weight k = 0 is allowed: the boundedness axiom holds, since real translations do not change |e(χ·s)|. A form with character χ = 2a is therefore a constant times the Laurent monomial x^a, and the "forms" of the Lean file (sums over finitely many characters) cut out exactly the Laurent-polynomial subsets of (C^×)^N. So "closed sets" are the Zariski-closed subsets of G_m^N, and Krull dimension is the usual dimension.

(v) *Special subvarieties.* A special set comes from a Q-subalgebra U ⊇ u = 0 whose complex span meets the period domain. Then U must contain some w + q with q ∈ Q^N, so U = Q(w + q) ⊕ U_2 with U_2 ⊆ Q^N a subspace; this is a subalgebra because [w + q, y] = 2y for y ∈ U_2. Its domain is {−w/2 + s : s ∈ −q/2 + span_C U_2}, and the Γ-hull is a translate of the subtorus with Lie algebra U_2 by the torsion point e(−q). Conversely every torsion coset of a subtorus arises this way. **So the special subvarieties are exactly the torsion cosets of subtori.**

(vi) *Size.* The datum has size s = N + 1 (n ≤ s, structure constants ≤ 2 ≤ s, w of height 1, u = 0), and the index of Γ is 1. A subvariety of G_m^N cut out by Laurent polynomials with exponents of absolute value ≤ E is cut out in weight δ = 2E (weight 0, characters of height ≤ 2E). ∎

**Remark (the role of u).** If instead u = g_2, then by the Lean definition every special set contains the full orbit under span_C(u), and the only special subvariety is the whole torus. So u must be taken to be 0 to model G_m^N. The same applies to G_m-extensions in the companion package PellFamiliesWithJetConditions.

## 2. Theorem 2 (count)

**Theorem 2.** Assume the announced statements MixedShimura.ZilberPink and MixedShimuraBounds.EffectiveBound. Let X ⊂ G_m^N be irreducible, cut out by Laurent polynomials with exponents bounded by E (any complex coefficients). Then X has at most ack(26, 2E + N + 2) optimal subvarieties. Every point of

    Z_X := X^{oa} ∩ ⋃ { H : H an algebraic subgroup, codim H > dim X }

is optimal. Hence |Z_X| ≤ ack(26, 2E + N + 2). Here X^{oa} is X minus all anomalous subvarieties in the sense of Bombieri–Masser–Zannier: W ⊂ X is anomalous if W lies in a coset gH' with dim W > max(0, dim X + dim H' − N).

*Proof.* The bound on optimal subvarieties is EffectiveBound for the datum of Lemma 1, with δ = 2E and s = N + 1.

Let p ∈ X^{oa} lie in an algebraic subgroup H with codim H > dim X. The component of H through p is a torsion coset of H°, hence special. So δ(p) = dim⟨p⟩ ≤ dim H < N − dim X.

Suppose W ⊆ X strictly contains p and δ(W) ≤ δ(p). Then dim W ≥ 1 and dim⟨W⟩ ≤ dim W + δ(p) < dim W + N − dim X, so dim W > dim X + dim⟨W⟩ − N. Since ⟨W⟩ is a coset, W is anomalous, contradicting p ∈ X^{oa}. So every W ⊋ {p} in X has δ(W) > δ(p), and p is optimal. ∎

**Consistency (reverse direction).**
- Theorem 2 contains Maurin's theorem for curves: when X is a curve not contained in a proper coset, X^{oa} = X.
- It contains Bombieri–Masser–Zannier's finiteness for curves.
- It agrees with the effective finiteness for curves (Habegger, arXiv 1201.3255) and with Habegger's bounded height theorem, which it complements: heights are bounded there, and the count supplies the degree bound.
- It is compatible with the obvious infinite families: points in subgroups of codimension ≤ dim X are not optimal in general, and Theorem 2 says nothing about them.

Zilber–Pink for G_m^N with dim X ≥ 2 is open in general. The announced statement therefore implies an open case, as advertised, but contradicts nothing known.

## 3. Theorem 3 (effective)

**Theorem 3.** Assume the announced statements as in Theorem 2. For X ⊂ G_m^N defined over a number field K, the finite set Z_X is computable.

*Proof.*
1. X^{oa} is Zariski open in X. Its complement is a finite union of anomalous subvarieties attached to finitely many subtori, which can be listed effectively (Bombieri–Masser–Zannier, "Anomalous subvarieties – structure theorems and applications", 2007). So X^{oa} is computable.
2. Z_X is Gal(Q̄/K)-stable, because X^{oa} and the set of algebraic subgroups are. With Theorem 2, every p ∈ Z_X has [K(p) : K] ≤ ack(26, 2E + N + 2).
3. Points of X^{oa} in algebraic subgroups of codimension ≥ dim X have bounded height. This is Habegger's bounded height theorem (Invent. Math. 2009), with effective forms in Habegger (Math. Ann. 2008) and arXiv 1201.3255.
4. With degree and height bounded, Northcott enumeration lists finitely many candidates. For each one, decide membership in X^{oa} (step 1) and compute its multiplicative relation lattice (Masser; Ge), which tells whether it lies in a subgroup of codimension > dim X. ∎

*Alternative to step 3.* The announced ZilberPinkHeights.lean (MixedShimuraBounds.Models.Heights) gives, for optimal points, polynomial equations over Z of bounded size in some projective model θ whose existence is asserted, not described. For the torus datum, the forms in θ are constant multiples of monomials. The model axioms (equations of bounded size, special subvarieties cut out over Z) then force θ to be the standard monomial model up to an algebraic translation and scaling of bounded size. With this, the announced heights statement also yields a computable height bound without Habegger. We only sketch this comparison.

## 4. Application: Pell families with value conditions over a higher-dimensional parameter space

Masser–Zannier case (c) (P_D generically torsion) over an irreducible parameter variety S of dimension k, with s value conditions at split points, reduces as in PellFamiliesWithJetConditions (Proposition 1 and Case B) to: c ∈ S with Φ(c) ∈ H_n = {y_j = x_j^n}. Here Φ : S → G_m^{2s} is algebraic and H_n has codimension s. Let X be the closure of Φ(S).

**Corollary 4.** If s > dim X, the parameters c with Φ(c) ∈ X^{oa} ∩ ⋃_n H_n are finite in number and computable, conditionally on the announced statement as in Theorem 3. The parameters with Φ(c) in the anomalous locus of X lie in the preimage of finitely many computable cosets. There the problem restarts with a smaller torus. Whether this recursion always terminates in a decision is OPEN; it does for k = 1, unconditionally, by PellFamiliesWithJetConditions.

## 5. Self-check

- Fidelity. Lemma 1 was checked against every clause of the Lean definitions used (Datum, Pure, periodPoints, complexDimension, IsAut, Arithmetic, IsForm, forms, Special, Small, Index, formsLe). The one point of interpretation is that the analytic "closed sets" of the Lean file, cut out by forms on the universal cover, are identified with algebraic subsets of the quotient torus. This holds because forms are Γ-invariant finite sums of characters.
- Quantifiers. The count holds for every X with exponent bound E, uniformly in the coefficients, as the Lean statement quantifies over all closed V.
- Weakest step. The effectivity of the bounded height theorem for X^{oa} in arbitrary dimension (Theorem 3, step 3), which we cite. For curves it is fully effective (arXiv 1201.3255).
