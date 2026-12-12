# Rational points on varieties of general type reduce to lower dimension over every number field

Status: written proof, not independently audited.

## 0. The input

Alpöge et al. (Dec 2026, confirmed) include an effective Bombieri–Lang statement for projective varieties (the statement file "BombieriLangHypersurface", part FromEquations, clause GeneralOver, with G(g) = Ack(19, g + 6)). We restate it in the form used here.

**Data.** Let k be a number field with primitive element θ, and let X ⊆ ℙ^M_k be a projective variety (homogeneous prime ideal over k) of dimension n ≥ 1. Choose:

- a coordinate x_b that does not vanish identically on X;
- indices T₁, …, T_n such that t_l = x_{T_l}/x_b form a transcendence basis of k(X) over k.

Let g be an integer with M ≤ g, such that θ and every x_o/x_b satisfy a nonzero integer polynomial relation with the t_l whose degree is at most g and whose coefficients have absolute values summing to at most 2^g. ("AlgOfSize g".)

**(BL-eff).** If X is of general type, then for every number field F ⊇ k and every point x ∈ X(F), at least one of the following holds:

1. x_b = 0;
2. H(x_{T₁}/x_b, …, x_{T_n}/x_b) = 0 for some nonzero H ∈ ℤ[Y₁, …, Y_n] of total degree ≤ G(g) with coefficient sum ≤ 2^{G(g)};
3. the logarithmic height of x is ≤ G(g + [F:ℚ]) · (1 + log|disc F|).

**Remarks.**

- The size parameter g is computable from equations for X: search for the integer relations, which exist because each coordinate ratio is algebraic over k(t).
- The list ℋ_g of polynomials H allowed in (2) is finite and explicit.
- Since t₁, …, t_n are algebraically independent on X, H(t) ≠ 0 in k(X) for every H ∈ ℋ_g, so Z_H := X ∩ {x_b^{deg H} H(x_T/x_b) = 0} is a proper closed subset of X.

## 1. The reduction theorem

Throughout, K is a number field, and "variety" means a projective variety over K given by equations. A **K-point problem** for a class 𝒞 asks, given X ∈ 𝒞, whether X(K) ≠ ∅.

**Theorem 1.1 (finite plus lower-dimensional).** Let X/K be a projective variety of general type, of dimension n ≥ 1. One can compute, uniformly from equations of X (with the general-type property as a promise, not as an input to check):

- a finite set Φ ⊆ X(K);
- finitely many proper closed subsets Z₁, …, Z_s ⊊ X defined over K,

such that X(K) = Φ ∪ Z₁(K) ∪ … ∪ Z_s(K).

*Proof.* Apply (BL-eff) with k = F = K.

- Points of type (1) lie in Z₀ = X ∩ {x_b = 0}.
- Points of type (2) lie in ⋃_{H∈ℋ_g} Z_H.
- Points of type (3) have height at most B = G(g + [K:ℚ])(1 + log|disc K|). The K-points of ℙ^M of height ≤ B form a finite set that can be listed (Northcott, effectively). Testing each against the equations of X gives Φ.

All Z are proper by the remarks in §0. ∎

**Corollary 1.2 (Turing reduction).** For every n ≥ 1, the K-point problem for varieties of general type of dimension n is Turing reducible to the K-point problem for projective varieties of dimension ≤ n − 1. The reduction is uniform in K.

*Proof.* X(K) ≠ ∅ iff Φ ≠ ∅ or some Z_j(K) ≠ ∅. Each Z_j has dimension ≤ n − 1, and its equations are computed. ∎

**Definition 1.3.** Let d_min(K) be the least d such that the K-point problem for projective varieties of dimension d is undecidable. Let d_gt(K) be the least d such that the K-point problem for projective varieties of general type of dimension d is undecidable (∞ if there is none).

**Corollary 1.4 (general type is strictly above the frontier).** For every number field K, d_gt(K) ≥ d_min(K) + 1. Together with the existing bounds:

- d_min(K) ≤ n_K + 2, by SmoothProjectiveHassePrincipleIsManyOneCompleteInDimensionTwoAboveTheUnknownCount (the hard varieties there are smooth projective);
- d_min(K) ≥ 1, and d_min(K) = 1 iff the genus-one layer is undecidable. Curves of genus ≠ 1 are decidable, by TwoLeftUnknownBilinearSystemsAreNPCompleteAndTheCurveLayerIsDecidableOverEveryNumberField and by Theorem 1.1 in dimension 1.

*Proof.* If d ≤ d_min(K), every dimension ≤ d − 1 < d_min(K) is decidable, so general type in dimension d is decidable by Corollary 1.2. ∎

So any undecidable family of varieties of general type must live strictly above the least undecidable dimension. In particular, a Σ⁰₁-complete family of general-type varieties in dimension n_K + 2 would require dimension n_K + 1 to be undecidable already.

## 2. Hereditarily general type: computable points

**Definition 2.1.** A variety X/K is **hereditarily of general type** if every geometrically integral closed subvariety Y ⊆ X_{K̄} of positive dimension is of general type. Examples: curves of genus ≥ 2, and and products of such curves. A curve of genus ≤ 1 maps constantly to each factor, so no such curve lies in the product, and every positive-dimensional subvariety of the product is a curve of genus ≥ 2 or the product itself. Over ℂ, very general hypersurfaces of large degree are hereditarily of general type (Ein, Voisin, Pacienza in ℙ^N; Xu for surfaces of degree ≥ 5 in ℙ³). "Very general" excludes countably many families, so these results do not identify explicit hypersurfaces over a number field with the property.

**Theorem 2.2.** Given equations for a variety X/K that is hereditarily of general type (as a promise), X(K) is finite, and the set X(K) is computable.

*Proof.* Induction on dimension. For dimension 0, X(K) is a finite computation. For dim X = n ≥ 1, decompose X into K-irreducible components.

- A K-irreducible component Y that is not geometrically irreducible has Y(K) contained in the intersection of its geometric components. That intersection is a K-closed subset of smaller dimension; recurse.
- A geometrically integral component Y of positive dimension is of general type by hypothesis. Theorem 1.1 gives Y(K) = Φ ∪ ⋃ Z_j(K) with dim Z_j < dim Y, and every Z_j is again hereditarily of general type. Recurse.

The recursion terminates because the dimension drops. Every step is computable from equations: decomposition into components, intersections, and the data of Theorem 1.1. Finiteness follows from the same induction. ∎

The promise is essential: the algorithm does not certify that X is hereditarily of general type. Being of general type is semi-decidable (exhibit pluricanonical forms with independent ratios, as in the definition used by (BL-eff)). Being hereditarily of general type is not known to be decidable.

## 3. Hypersurfaces and complete intersections

**Corollary 3.1.** Let X ⊆ ℙ^N_K be a smooth hypersurface of degree d ≥ N + 2, or a smooth complete intersection with Σ d_i ≥ N + 2. Then X is of general type (K_X = O(Σ d_i − N − 1) is ample), so:

1. the K-point problem for this class is Turing reducible to K-points on varieties of dimension ≤ dim X − 1, namely the explicit subvarieties Z_j ⊊ X;
2. if X is hereditarily of general type, then X(K) is finite and computable;
3. for surfaces (N = 3, d ≥ 5) the problem reduces to the genus-one layer. This is made exact in RationalPointsOnSurfacesOfGeneralTypeAreTuringEquivalentToTheGenusOneLayerOverEveryNumberField.

So Poonen's question (iii) for smooth hypersurfaces of degree ≥ N + 2 cannot have a hardness answer in dimension N − 1 unless dimension N − 2 is already hard. The remaining dimension-N − 1 candidates are degree ≤ N + 1: Fano (d ≤ N) and Calabi–Yau (d = N + 1) hypersurfaces.

## 4. What is not proved

- Recognition: we do not decide whether a given X is of general type, or hereditarily so. Theorem 1.1 and Corollary 1.2 are stated for a promise class. For smooth complete intersections, general type is read off from the degrees (Corollary 3.1), so there is no promise there.
- Whether d_min(K) ≤ n_K + 1, or anything below n_K + 2. Corollary 1.4 only places general type strictly above d_min.
- Fano and Calabi–Yau smooth hypersurfaces. Theorem 1.1 says nothing about them.

## References

Alpöge et al. (Dec 2026, confirmed), effective Bombieri–Lang statement (GeneralOver, G = Ack(19, ·+6)). Northcott. Clemens; Ein; Voisin; Pacienza (subvarieties of very general hypersurfaces). Repository packages named above.
