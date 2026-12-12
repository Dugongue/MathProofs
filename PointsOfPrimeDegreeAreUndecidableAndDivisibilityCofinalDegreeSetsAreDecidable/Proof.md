# Points of prime degree are undecidable, and divisibility-cofinal degree sets are decidable

Status: written proof, not independently audited.

## 0. Setting

K is a number field, given by a minimal polynomial. An instance is a finite system F of polynomials in K[x_1, …, x_m]; X = Spec K[x]/(F). A closed point x of X has residue field k(x), a finite extension of K, and degree deg x = [k(x) : K]. For a set S ⊆ ℤ_{≥1} put

  PtDeg_K(S) = { F : X_F has a closed point x with deg x ∈ S }.

For S ⊆ ℤ_{≥1}:

- d ∈ S is **divisibility-maximal in S** if no s ∈ S with s ≠ d is a multiple of d;
- S is **cofinal** if every e ≥ 1 has infinitely many multiples in S;
- Div(S) is the set of divisors of elements of S; S is **divisor-closed** if Div(S) = S.

The field form of the problem, "X has a point over some extension M/K with [M:K] ∈ S", is H10 over the class 𝒞_S(K) of such M. A K-point over M is a closed point of degree dividing [M:K], so the field form is PtDeg_K(Div(S)).

We use (★): for every number field L, ℤ is Diophantine in L (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale 2612.08971), so H10(L) is Σ⁰₁-complete. Fix for each L such a definition; the reduction below uses it for one fixed L.

**Lemma 0.1.** Exactly one of the following holds for nonempty S:
(i) S has a divisibility-maximal element;
(ii) S is cofinal;
(iii) S has no divisibility-maximal element and some e ≥ 1 has no multiple in S.
If S has no divisibility-maximal element, every element of S has infinitely many multiples in S.

*Proof.* If d ∈ S is not divisibility-maximal it has a proper multiple d₁ ∈ S, and so on, giving d | d₁ | d₂ | ⋯ strictly increasing, all in S. So without maximal elements every element of S, and every divisor e of an element, has infinitely many multiples in S; an e with finitely many multiples therefore has none. (i) and (ii) exclude each other: in a cofinal S a maximal d would have infinitely many multiples in S. ∎

## 1. A divisibility-maximal degree makes the problem Σ⁰₁-hard

**Theorem A.** Let S ⊆ ℤ_{≥1} have a divisibility-maximal element d. Then H10(ℤ) ≤_m PtDeg_K(S), with one extra unknown over an encoding of H10 over a fixed degree-d extension L/K. If S is c.e., PtDeg_K(S) is many-one Σ⁰₁-complete.

*Proof.* Choose L = K(θ) with [L:K] = d and θ a root of a monic irreducible f_L ∈ O_K[t] (an Eisenstein polynomial at some prime of K). By (★) there is a computable map g ↦ V_g sending an integer polynomial g to a finite system V_g ⊆ L[y_1, …, y_n] with: V_g has an L-point iff g has a zero in ℤ. Write each coefficient of V_g as a polynomial in θ with coefficients in K and replace θ by a new unknown t. This gives a system W_g(t, y) over K. Put

  Y_g = { f_L(t) = 0 } ∩ { W_g(t, y) = 0 } ⊆ 𝔸^{1+n}_K.

Let x be a closed point of Y_g, given by a K-embedding k(x) → K̄ and coordinates (t₀, y₀). Then t₀ is a root of f_L, so k(x) ⊇ K(t₀) ≅ L and d | deg x. If deg x ∈ S, maximality of d gives deg x = d, so k(x) = K(t₀). Let σ: L → K(t₀) be the K-isomorphism with σ(θ) = t₀. Then y₀ ∈ K(t₀)ⁿ is a zero of σ(V_g), so σ⁻¹(y₀) is an L-point of V_g, and g has an integer zero.

Conversely, an L-point y of V_g gives the closed point (θ, y) of Y_g with residue field L, of degree d ∈ S.

So g has an integer zero iff Y_g ∈ PtDeg_K(S). For c.e. S, membership is Σ⁰₁: search over number fields M ⊇ K of degree in S and over M-points. ∎

**Corollary A.1.** Over every number field K the following are many-one Σ⁰₁-complete:

- closed points of **prime** degree (every prime is divisibility-maximal among primes);
- closed points of **odd prime** degree; of prime degree in a fixed arithmetic progression; of degree in any c.e. set of primes;
- closed points of degree exactly d, or of degree in any nonempty finite set (its largest element is maximal);
- closed points of degree in {1} ∪ {primes} (that is, rational points or prime-degree points), since primes are maximal there too.

The field form "a zero in some extension of prime degree" was already covered by the maximal-member theorem of HilbertTenthOverFamiliesOfNumberFieldsHasTheEnumerationDegreeOfTheSubfieldClosure (Theorem 2), although that package and AlgebraicPointsOfBoundedDegreeAreUndecidableForEveryDegreeBound list it as open. The closed-point form, and sets such as {1} ∪ primes whose members are not maximal under inclusion of fields, are new.

## 2. Positive-dimensional varieties have points of all large multiples of a degree

**Lemma 2.1.** Let Z be a K-irreducible closed subscheme of X with dim Z ≥ 1. There is e ≥ 1 and N₀ such that Z has closed points of degree N·e for every N ≥ N₀.

*Proof.* Pick a closed point of Z_{K̄} and an irreducible curve C̄ ⊆ Z_{K̄} (every irreducible variety of positive dimension contains an irreducible curve, e.g. through any point: Mumford, Abelian Varieties, §6 Lemma). Its image C in Z is an integral K-curve. Let D be the regular projective model of the function field K(C); it is a smooth projective geometrically integral curve over the constant field K′ (the algebraic closure of K in K(C), c = [K′:K]), of genus g. The birational map D ⇢ C is an isomorphism D ∖ B → C ∖ B′ for finite B, B′, and preserves residue fields there.

Choose a closed point z ∈ D ∖ B, of degree e′ over K′. For N with (N−1)e′ ≥ 2g − 1, Riemann–Roch gives ℓ(Nz) − ℓ((N−1)z) = e′ > 0, so there is f ∈ K′(D) with polar divisor exactly Nz. Then f: D → ℙ¹_{K′} is finite of degree Ne′. K′ is Hilbertian, so for infinitely many a ∈ K′ the fibre f⁻¹(a) is a single closed point with residue field of degree Ne′ over K′ (Hilbert irreducibility applied to a primitive element of K′(D)/K′(f), avoiding the finitely many branch values). Only finitely many fibres meet B. A fibre point outside B maps to a closed point of C ⊆ Z with the same residue field, of degree c·N·e′ over K. Put e = c·e′. ∎

## 3. Cofinal degree sets are decidable

**Theorem B.** Let S be decidable and cofinal. Then PtDeg_K(S) is decidable, uniformly in K. Concretely: X_F ∈ PtDeg_K(S) iff dim X_F ≥ 1, or X_F is finite and one of its finitely many closed points has degree in S.

*Proof.* If dim X ≥ 1, some K-irreducible component Z has dim Z ≥ 1. Lemma 2.1 gives e and closed points of every degree Ne, N ≥ N₀. Cofinality gives a multiple of e in S that is ≥ N₀e. If dim X ≤ 0, X is a finite set of closed points; its maximal ideals and their residue degrees are computed by primary decomposition and factorisation over K. The dimension of K[x]/(F) is computable (Gröbner bases). ∎

**Corollary B.1.** Over every number field the following are decidable: closed points of degree divisible by a fixed m; of square degree; of composite degree; of degree ≥ 2 (non-rational closed points); of degree outside any fixed finite set; of degree with at least k prime factors.

So the bounded/unbounded boundary of AlgebraicPointsOfBoundedDegreeAreUndecidableForEveryDegreeBound is not the right one. Hardness is carried by a maximal degree in the divisibility order, decidability by cofinality, and boundedness is incidental.

## 4. The remaining case

**Proposition C.** If S is divisor-closed, PtDeg_K(S) is exactly H10 over the class 𝒞_S(K) of extensions M/K with [M:K] ∈ S. A divisor-closed S is cofinal iff S = ℤ_{≥1}. The following divisor-closed sets are in case (iii): odd degrees; degrees prime to p; p-power degrees; squarefree degrees.

*Proof.* Residue fields of closed points of degree in S are extensions of degree in S; a point over M with [M:K] ∈ S lies on a closed point of degree dividing [M:K], which is in S. If S is divisor-closed and cofinal, every e divides an element of S, so e ∈ S. For the four examples: every element n has a proper multiple in the set (3n for odd; 2n, or 3n if p = 2, for prime to p; pn for p-powers; qn with q a prime not dividing n, for squarefree), so there is no maximal element; and 2 (respectively p; a prime q ≠ p; 4) has no multiple in the set, so the set is not cofinal. ∎

An infinite divisor-closed set can still be in case (i), for example {1, 2, 4, 8, …} ∪ {3}, where 3 is maximal.

For degrees prime to p, the problem is H10 of a single field, the fixed field of a Sylow p-subgroup of G_K; this is worked out in the companion package PointsOfDegreePrimeToPAreHilbertTenthOverALargeSylowFieldAndDetermineTheIndex. In particular closed points of odd degree are H10 over the Sylow 2-field of K. That field is large, so ℤ is not Diophantine in it, and the forcing argument of Theorem A cannot be used.

## 5. Summary table

| Degree set S | Case | Status over every K |
|---|---|---|
| {d}, any finite set, primes, odd primes, c.e. sets of primes, {1} ∪ primes | (i) | many-one Σ⁰₁-complete (Theorem A) |
| multiples of m, squares, composites, n ≥ 2, cofinite sets | (ii) | decidable (Theorem B) |
| odd, prime to p, p-powers, squarefree | (iii) | open; prime-to-p ≡ H10 of the Sylow p-field |

## References

L. Alpöge et al. (Dec 2026, confirmed); M. Bhargava, A. Burungale, arXiv 2612.08971 (for (★)). D. Hilbert (irreducibility theorem); Riemann–Roch; D. Mumford, Abelian Varieties (curves through points). Companion packages: AlgebraicPointsOfBoundedDegreeAreUndecidableForEveryDegreeBound; HilbertTenthOverFamiliesOfNumberFieldsHasTheEnumerationDegreeOfTheSubfieldClosure; PointsOfDegreePrimeToPAreHilbertTenthOverALargeSylowFieldAndDetermineTheIndex.
