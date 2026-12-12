# Sylow fields are computable with decidable root sets, and their Hilbert tenth problem is a birational problem that descends to the rationals

Status: written proof, not independently audited.

## 0. Setting and notation

K is a number field, given by the minimal polynomial of a primitive element; K̄ is an algebraic closure and G_K = Gal(K̄/K). For a prime p, a **Sylow p-field** of K is K̄^P for a Sylow pro-p subgroup P of G_K. All Sylow p-fields of K are K-isomorphic (Sylow subgroups of profinite groups are conjugate), and we write K_(p) for any of them. H10_K(K_(p)) is the set of finite systems of polynomial equations with coefficients in K that have a zero in K_(p).

We use from the companion package PointsOfDegreePrimeToPAreHilbertTenthOverALargeSylowFieldAndDetermineTheIndex:

- **(L1)** a finite extension M/K embeds into K_(p) over K iff p ∤ [M:K]; every finite extension of K_(p) has p-power degree;
- **(TA)** a K-variety X has a K_(p)-point iff X has a closed point of degree prime to p;
- **(LG)** K_(p) is large.

A useful reformulation of (L1): a subfield L ⊆ K̄ containing K is a Sylow p-field of K iff (i) every finite subextension of L/K has degree prime to p, and (ii) every finite extension of L has p-power degree. Indeed (i) says that the supernatural index [G_K : G_L] is prime to p, and (ii) says that G_L is pro-p. A pro-p closed subgroup of index prime to p is a Sylow subgroup. Conversely a Sylow subgroup has both properties.

**Lemma 0.1 (Sylow fields of intermediate fields).** If L is a Sylow p-field of K and M ⊆ L is a finite extension of K, then L is a Sylow p-field of M. In particular (TA) holds over M with K_(p) = L.

*Proof.* G_L is pro-p, and [G_M : G_L] = [G_K : G_L]/[M:K] is prime to p. ∎

## 1. A computable presentation with a splitting algorithm

**Theorem 1.** There is an algorithm which, given K and p, enumerates an increasing chain of number fields K = M_0 ⊆ M_1 ⊆ M_2 ⊆ ⋯ (each given by a primitive element over K, with the embeddings M_s ⊆ M_{s+1} explicit) such that p ∤ [M_s : K] for every s and L = ∪_s M_s is a Sylow p-field of K. The field L, with its arithmetic, is a computable field, uniformly in (K, p).

*Proof.* Fix a computable enumeration of all pairs (s, h), where s ∈ ℕ and h is a polynomial in one variable X whose coefficients are written as polynomials in the primitive element of M_s. The pair (s, h) is only meaningful once M_s has been built, so at stage t we only look at pairs with s ≤ t that occur among the first t pairs of the enumeration. This is a finite list.

*Stage t.* Start with N := M_t. Go through the list. For a pair (s, h) with s ≤ t, factor h into irreducibles over N; this is computable (factorisation over number fields). While some irreducible factor has degree d with d > 1 and p ∤ d, adjoin a root of that factor to N and refactor over the new N. Each adjunction has degree prime to p over the current field. The procedure stops, because each adjunction lowers the sum of the degrees of the nonlinear factors of h. After the whole list has been processed, put M_{t+1} := N. Then [M_{t+1} : M_t] is a product of integers prime to p, so p ∤ [M_{t+1} : K].

*L is a Sylow p-field.* Condition (i) holds by construction: every finite subextension of L/K lies in some M_s. For (ii), suppose G_L is not pro-p. Let S be a Sylow p-subgroup of G_L. Then S ≠ G_L, and [G_L : S] is prime to p. Since S is closed, there is an open subgroup U with S ⊆ U ⊊ G_L, and then [G_L : U] is finite, larger than 1 and prime to p. Write K̄^U = L(β), and let μ be the minimal polynomial of β over L, of degree d = [G_L : U]. The coefficients of μ lie in some M_s. The pair (s, μ) occurs in the enumeration, so at some stage t ≥ s it is processed. At that stage μ is irreducible over N, because it is irreducible over L ⊇ N. Its degree d > 1 is prime to p, so a root of μ is adjoined, and μ has a root in M_{t+1} ⊆ L. This contradicts the irreducibility of μ over L with d > 1. So G_L is pro-p. ∎

**Theorem 2 (decidable root sets).** For the field L of Theorem 1 (and hence for K_(p) up to K-isomorphism):
1. A polynomial h with coefficients in M_s has a root in L iff some irreducible factor of h over M_s has degree prime to p. Hence the set of polynomials over L with a root in L is decidable, uniformly in (K, p).
2. In particular Root(K_(p)) := { g ∈ K[X] : g has a root in K_(p) } = { g : some irreducible factor of g over K has degree prime to p }. It is decidable and does not depend on the choice of P.
3. L has a splitting algorithm: factorisation of polynomials over L into irreducibles over L is computable.

*Proof.* (1) By Lemma 0.1, L is a Sylow p-field of M_s. Apply (TA) over M_s to the zero-dimensional M_s-variety h = 0: its closed points are the irreducible factors, and their degrees are the factor degrees. (2) is the case s = 0. (3) For an algebraic extension of ℚ, a decision procedure for "h has a root" gives a splitting algorithm. Whether h of degree n has a factor of degree k over L is decided by asking whether a resolvent polynomial has a root in L. The resolvent has as roots the values ∑_i λ^i e_i(T) over k-subsets T of the roots of h, where e_i are the elementary symmetric functions and λ ∈ ℤ is chosen so that distinct k-subsets give distinct values. Its coefficients are computable over M_s. Recursing on the factor found gives the full factorisation. (This is the classical resolvent argument; see Fried–Jarden, Field Arithmetic, §19.1.) ∎

**Corollary 2.1.** H10_K(K_(p)) is c.e. It is many-one above Root(K_(p)), which is decidable. Any reduction of the form "H10(K_(p)) ≤_T Root(K_(p)) ⊕ D" amounts to "H10(K_(p)) ≤_T D". For geometrically integral X the root data say nothing: every K-variety with a geometrically integral component passes every necessary condition coming from Root(K_(p)).

*Proof.* Search for closed points of degree prime to p (TA). The last claim holds because the only constraint that Root places on X(K_(p)) ≠ ∅ is that some component of X has constant field (algebraic closure of K in its function field) of degree prime to p. For a geometrically integral component that constant field is K. ∎

## 2. Parameters do not matter

**Theorem 3.** Let L be as in Theorem 1. Given a system Φ with coefficients in some M_s, one can compute a system Φ_K with coefficients in K such that Φ has a zero in L iff Φ_K has a zero in L. So H10 of L with parameters is many-one equivalent to H10_K(K_(p)), uniformly.

*Proof.* Let γ be the primitive element of M_s over K, with minimal polynomial m(T) ∈ K[T]. Write the coefficients of Φ as polynomials in γ with coefficients in K, and let Φ_K be the system in unknowns (T, x) consisting of m(T) = 0 together with Φ, where γ is replaced by T.

If x is a zero of Φ in L, then (γ, x) is a zero of Φ_K.

Conversely, let (τ, x) be a zero of Φ_K in L. Then σ: γ ↦ τ is a K-embedding σ: M_s → L, and x is a zero of Φ^σ. By Lemma 0.1, L is a Sylow p-field of σ(M_s), so by (TA) Φ^σ has a closed point over σ(M_s) of degree prime to p. Transport it by σ⁻¹: Φ has a closed point over M_s of degree prime to p. By Lemma 0.1 and (TA) over M_s, Φ has a zero in L. ∎

## 3. Descent to the rationals

**Theorem 4.** For every number field K and prime p, H10_K(K_(p)) ≤_m H10_ℚ(ℚ_(p)), uniformly in K. If p ∤ [K:ℚ], the two sets are many-one equivalent, and K_(p) ≅ ℚ_(p) as abstract fields.

*Proof.* Let p^a be the p-part of [K:ℚ], and let K = ℚ(θ), where θ has minimal polynomial g over ℚ. Let L_ℚ = ∪ M_s be the computable Sylow p-field of ℚ from Theorem 1, so G_{L_ℚ} = P_ℚ is a Sylow subgroup of G_ℚ.

*Step 1: g has an irreducible factor of degree p^a over L_ℚ. For any such factor h with root θ′, the field L_ℚ(θ′) is a Sylow p-field of the conjugate field ℚ(θ′).*

Existence. Let Q be a Sylow subgroup of G_K. It is a pro-p subgroup of G_ℚ, so there is τ ∈ G_ℚ with τQτ⁻¹ ⊆ P_ℚ. Then P_ℚ ∩ G_{τK} is a pro-p subgroup of G_{τK} containing the Sylow subgroup τQτ⁻¹, so it equals τQτ⁻¹. Comparing p-parts of supernatural indices in [G_ℚ : τQτ⁻¹] = [G_ℚ : G_{τK}]·[G_{τK} : τQτ⁻¹] = [G_ℚ : P_ℚ]·[P_ℚ : τQτ⁻¹] gives [P_ℚ : P_ℚ ∩ G_{τK}] = p^a. This index is the degree of τθ over L_ℚ.

Second claim. Let h be a factor of degree p^a and θ′ a root. Then G_{L_ℚ(θ′)} = P_ℚ ∩ G_{ℚ(θ′)} is pro-p. The same comparison of p-parts shows that its index in G_{ℚ(θ′)} has p-part p^a/p^a = 1. So it is a Sylow subgroup of G_{ℚ(θ′)}.

*Step 2: the reduction.* Using the splitting algorithm of Theorem 2(3), compute a factor h of g over L_ℚ of degree p^a, with coefficients in some M_s. Put F = L_ℚ[t]/(h) = L_ℚ(θ′), and let σ: K → F be the embedding θ ↦ t. By Step 1, F is a Sylow p-field of σK. Since Sylow fields are conjugate, σ extends to an isomorphism K_(p) → F. So a system Φ over K has a zero in K_(p) iff Φ^σ has a zero in F.

Now substitute x_j = ∑_{i < p^a} y_{ji} t^i, expand, and reduce modulo h(t). Setting the coefficient of each t^i to 0 gives a system Ψ over L_ℚ, with coefficients in M_s, in the unknowns y_{ji}. Since 1, t, …, t^{p^a − 1} is a basis of F over L_ℚ, Φ^σ has a zero in F iff Ψ has a zero in L_ℚ. Finally, Theorem 3 (for ℚ) replaces Ψ by a system with rational coefficients.

*The case p ∤ [K:ℚ].* Here a = 0, and Step 1 gives a K-embedding of K into L_ℚ such that L_ℚ is a Sylow p-field of K. So K_(p) ≅ ℚ_(p). A rational system has a zero in K_(p) iff it has one in ℚ_(p), which gives the reverse reduction. ∎

**Remark.** The reverse reduction H10_ℚ(ℚ_(p)) ≤_m H10_K(K_(p)) when p | [K:ℚ] is open. The obvious candidates fail. Base change only gives "X(ℚ_(p)) ≠ ∅ ⇒ X(K_(p)) ≠ ∅". Weil restriction from K to ℚ asks for points over every factor of ℚ_(p) ⊗ K, not over one.

## 4. Reduction to smooth projective varieties and birational invariance

**Theorem 5.** There is an algorithm which, given a system Φ over K, outputs finitely many smooth projective geometrically integral K-varieties W_1, …, W_r such that

  Φ has a zero in K_(p) ⟺ some W_i has a K_(p)-point.

So H10_K(K_(p)) is many-one equivalent to the K_(p)-point problem for disjoint unions of smooth projective geometrically integral K-varieties, and disjunctive-truth-table equivalent to the K_(p)-point problem for single ones. Moreover, for smooth projective X the condition X(K_(p)) ≠ ∅ depends only on the function field K(X).

*Proof.* Let X = V(Φ). Compute a finite stratification of X_red into smooth, irreducible (over K), locally closed subvarieties U. This is computable: iterate singular loci and primary decomposition over number fields. X has a K_(p)-point iff some U does.

Fix U, and let K′ be the algebraic closure of K in K(U); it is computable. Since U is normal, K′ ⊆ O(U), so every F-point of U gives a K-embedding K′ → F. If p | [K′:K] then by (L1) U(K_(p)) = ∅, and U is dropped. Otherwise U is a smooth geometrically integral K′-variety. As in the proof of Theorem 3, U has a K_(p)-point iff U, as a K′-variety, has a K′_(p)-point.

Compute a smooth projective K′-variety X̄ containing U as a dense open subset. This uses resolution of singularities, which is algorithmic in characteristic 0 (Villamayor; Bierstone–Milman). Then U(K′_(p)) ≠ ∅ ⟺ X̄(K′_(p)) ≠ ∅. The forward direction is trivial. For the converse, K′_(p) is large (LG), and on a smooth geometrically integral variety over a large field, one rational point makes the rational points Zariski dense (Pop, "Little survey on large fields", Prop. 2.6). So X̄(K′_(p)) meets U.

Put W = R_{K′/K} X̄ (Weil restriction). It is smooth, projective and geometrically integral over K. We claim W(K_(p)) ≠ ∅ ⟺ X̄ has a closed point over K′ of degree prime to p.

Write F = K_(p). Then F ⊗_K K′ ≅ ∏_j F_j, a product of fields, and W(F) = ∏_j X̄(F_j). Each F_j = F·σ_j(K′) for a K-embedding σ_j: K′ → K̄. The group G_{F_j} = P ∩ G_{σ_j K′} is pro-p, so it lies in a Sylow subgroup Q_j of G_{σ_j K′}. Hence F_j contains the Sylow p-field K̄^{Q_j} of σ_j K′.

(⇐) If X̄ has a closed point over K′ of degree prime to p, then X̄^{σ_j} has one over σ_j K′. By (TA), X̄^{σ_j} has a point over K̄^{Q_j} ⊆ F_j. This holds for every j, so W(F) ≠ ∅.

(⇒) Since p ∤ [K′:K], some factor F_j has degree 1 over F, by (L1). For that j, σ_j K′ ⊆ F and F is a Sylow p-field of σ_j K′ (Lemma 0.1). A point of W(F) gives a point of X̄^{σ_j}(F), and by (TA) a closed point of X̄ over K′ of degree prime to p.

The W's for the surviving strata are the output. Their disjoint union is a single smooth projective variety whose components are geometrically integral, which gives the many-one form.

Birational invariance: for smooth proper varieties over any field F, a rational map X ⇢ Y with X(F) ≠ ∅ forces Y(F) ≠ ∅ (Nishimura's lemma). ∎

**Corollary 5.1.** Deciding H10_K(K_(p)) is equivalent to deciding, for function fields K(X) of smooth projective geometrically integral K-varieties, whether K(X) has a K-place with residue field inside K_(p). Equivalently: whether p does not divide the index of X, which is itself a birational invariant of smooth projective varieties.

## 5. What is and is not settled

- Settled: K_(p) is a computable field with a splitting algorithm, uniformly in (K, p) (Theorems 1–2). Root(K_(p)) is decidable. Parameters can be removed (Theorem 3). H10_K(K_(p)) ≤_m H10_ℚ(ℚ_(p)), with equivalence when p ∤ [K:ℚ] (Theorem 4). The problem is birational on smooth projective geometrically integral varieties (Theorem 5).
- Consequence: the companion question "is H10(K_(p)) ≡ Root ⊕ local data?" has root data that are decidable and carry no information on geometrically integral varieties. The local-global failure is the content of the companion's Corollary D.1. Any decidability or hardness for odd-degree points is a statement about H10_ℚ(ℚ_(p)), restricted to smooth projective geometrically integral varieties over prime-to-p extensions.
- Open: decidability of H10_ℚ(ℚ_(p)) for any p; the reverse reduction in Theorem 4 when p | [K:ℚ]; any reduction of dimension.

## References

L. Alpöge et al. (Dec 2026, confirmed); M. Bhargava, A. Burungale, arXiv 2612.08971 (context; the proofs here do not use (★)). M. Fried, M. Jarden, Field Arithmetic (splitting algorithms, §19.1). F. Pop, Little survey on large fields (density of points). A. Fehm, Subfields of ample fields (J. Algebra 323, 2010). O. Villamayor; E. Bierstone, P. Milman (algorithmic resolution). L. Ribes, P. Zalesskii, Profinite Groups (Sylow theory). Companion packages: PointsOfDegreePrimeToPAreHilbertTenthOverALargeSylowFieldAndDetermineTheIndex; PointsOfPrimeDegreeAreUndecidableAndDivisibilityCofinalDegreeSetsAreDecidable.
