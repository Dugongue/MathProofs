# Proof: the genus-one layer is one Turing degree per number field, and it grows with the field

All fields are number fields given by a minimal polynomial; all varieties are given by explicit equations. "≤_T" is Turing reduction, "≤_1q" is Turing reduction with a single oracle query. Every reduction below is uniform in the fields involved.

## 0. The problems

For a number field K:

- **RANK(K)**: the function E ↦ rank E(K) on elliptic curves E/K (Weierstrass equations).
- **MW(K)**: E ↦ a generating set of E(K).
- **GO(K)**: given a smooth projective geometrically integral genus-one curve C/K, is C(K) ≠ ∅?
- **GO^Z(K)**: given such C and a finite set Z of closed points of C, is C(K) ⊄ Z?
- **CUR(K)**: given a curve (any finite system whose zero set has dimension ≤ 1), does it have a K-point?
- **HTP_2(K)**: finite systems of polynomials with coefficients in K in two unknowns; is there a common zero in K²? **D_2(K)**: the one-equation case.
- **BLIN_3(K)**: Manin's bilinear problem with three left unknowns (FewLeftUnknownsOverEveryNumberField, §0).
- **GT_2(K)**: K-points on surfaces of general type (RationalPointsOnSurfacesOfGeneralTypeAreTuringEquivalentToTheGenusOneLayerOverEveryNumberField).
- **RANK_AV(K)**: A ↦ rank A(K) on abelian varieties over K (projective equations and group law).

## 1. Two effective lemmas on Mordell–Weil groups

**Lemma 1.1 (rank of given points).** Given a number field F, an abelian variety A/F and points Q_1, …, Q_m ∈ A(F), the rank of ⟨Q_1, …, Q_m⟩ is computable.

*Proof.* The torsion subgroup A(F)_tors is computable (reduce modulo two primes of good reduction with distinct residue characteristics to bound it, then search). The Néron–Tate pairing ⟨Q_i, Q_j⟩ is a computable real number uniformly in the data (it is the limit of h(2^n Q)/4^n with explicit error terms; Silverman, Zarhin–Manin). For a subset J ⊆ {1, …, m}, run two searches in parallel: (i) for a precision at which the Gram determinant det(⟨Q_i, Q_j⟩)_{i,j∈J} is certified positive; (ii) for a nonzero integer vector (n_j)_{j∈J} with Σ n_j Q_j ∈ A(F)_tors, checked exactly with the group law. Since the pairing is positive definite on A(F) ⊗ ℝ, exactly one of (i), (ii) succeeds, and each search halts when it should. The rank is the largest |J| with (i). ∎

**Lemma 1.2 (finite-index subgroup from the rank).** Given A/F and r = rank A(F), one can compute P_1, …, P_r ∈ A(F) generating a subgroup of finite index modulo torsion. Given moreover a prime p, one can compute a subgroup Γ ⊇ A(F)_tors with [A(F) : Γ] finite and prime to p.

*Proof.* Enumerate r-tuples of points of A(F) and test independence by Lemma 1.1; some tuple is independent, and any independent r-tuple has finite index modulo torsion because A(F) is finitely generated of rank r. Add the torsion points: Γ_0 = ⟨P_i⟩ + A(F)_tors has finite index.

p-saturation: Γ has index prime to p iff Γ/pΓ → A(F)/pA(F) is injective, i.e. iff no Q ∈ Γ \ pΓ lies in pA(F) (Γ contains the torsion, so pR ∈ Γ with R ∉ Γ would give a class of order p in A(F)/Γ; conversely a class of order p gives such R). Membership Q ∈ pA(F) is decidable: the points R with pR = Q form a finite étale scheme whose equations are computable from the multiplication-by-p map, and one tests it for F-rational points by factoring over F. The quotient Γ/pΓ is finite and explicit. If some Q = pR with R ∈ A(F), replace Γ by Γ + ⟨R⟩, whose index is smaller by the factor p. The index is finite, so the loop stops. ∎

No height lower bound is needed: the loop terminates because the index is finite, not because it is bounded in advance.

## 2. The hub over a fixed field

**Theorem 2.1.** For every number field K, uniformly in K,

RANK(K) ≡_T MW(K) ≡_T GO(K) ≡_T GO^Z(K) ≡_T CUR(K) ≡_T D_2(K) ≡_T HTP_2(K) ≡_T BLIN_3(K) ≡_T GT_2(K),

and all of them are c.e. (the sets) or limit-computable from below (RANK). Call this common degree **g_K**, the genus-one hub of K.

*Proof.* We give a cycle of reductions and quote the rest.

(a) **MW(K) ≤_T RANK(K)**: by Lemma 1.2 we get Γ of finite index. To saturate at every prime at once we need to know which primes can divide the index. The index [E(K) : Γ] is bounded by the height-gap statement of Alpöge et al. (LangSilvermanConjecture, clause HeightGap: ĥ(P) ≥ 1/B with B = (2[K:ℚ])^{Ack(32,1)} for non-torsion P), via Hermite's inequality: [E(K)/tors : Γ/tors]² ≤ R(Γ) (γ_r B)^r, where R(Γ) is the regulator of Γ (computable to any precision) and γ_r the Hermite constant. Saturate at every prime up to that bound (Lemma 1.2). Classical effective lower bounds for ĥ (Masser, David) give the same without the confirmed statement. RANK(K) ≤_T MW(K) is trivial.

(b) **GO^Z(K) ≤_T RANK(K)**. Let C/K be a genus-one curve. Compute a K-rational effective divisor D of some degree n ≥ 1 (a hyperplane section) and the Jacobian E = Pic⁰_C (computable model, e.g. via the invariants of a genus-one model of degree n; or Riemann–Roch on C). The map

φ : C → E,  Q ↦ [nQ − D]

is a K-morphism, computable by divisor-class arithmetic on C, and it satisfies φ(Q + T) = φ(Q) + nT for T ∈ E (the action of E = Pic⁰ on C = Pic¹ by translation). Hence:

- if Q ∈ C(K), every Q' ∈ C(K) is Q + T with T ∈ E(K), so φ(C(K)) is a single coset φ(Q) + nE(K);
- so C(K) ≠ ∅ iff there is P in a fixed set R of representatives of E(K)/nE(K) whose fibre φ^{-1}(P) has a K-rational point.

Each fibre is a finite scheme of degree n², computable from P, and testing it for K-points is factorisation over K. By Lemma 1.2 (with p running over the primes dividing n) we get Γ ⊇ E(K)_tors of index prime to n; then Γ/nΓ ≅ E(K)/nE(K), so R is computable from RANK(K). This decides GO(K). For GO^Z: if C(K) ≠ ∅, pick Q ∈ C(K) (search); C ≅ E with Q ↦ O; if rank E(K) > 0 then C(K) is infinite and C(K) ⊄ Z; if rank 0 then C(K) = Q + E(K)_tors is a finite computable set, compared with Z.

(c) **CUR(K) ≤_T GO^Z(K)**, uniformly in K: this is the curve-layer argument of FewLeftUnknownsOverEveryNumberField, Theorem 4.1(2), and TwoLeftUnknownBilinearSystemsAreNPCompleteAndTheCurveLayerIsDecidableOverEveryNumberField, Theorem 3.1: decompose into geometrically irreducible components; components that are not geometrically irreducible have finitely many K-points; normalise; genus 0 by Hasse–Minkowski; genus ≥ 2 by the confirmed effective Mordell for plane curves (statements 14–16); genus 1 by GO^Z with Z the points over singular points, removed points and points at infinity. **HTP_2(K) ≤_T CUR(K)**: a system in two unknowns either vanishes identically (answer yes) or cuts out a set of dimension ≤ 1. **D_2(K) ≤_m HTP_2(K)** trivially. **HTP_2(K) ≤_m BLIN_3(K)**: FewLeftUnknownsOverEveryNumberField, Theorem 1.1(2) with r = 3. **BLIN_3(K) ≤_T GO^Z(K)**: same package, Theorem 4.1(2).

(d) **RANK(K) ≤_T D_2(K)**: TwoUnknownEquationsAndMordellWeilRanks, Theorem 2 (2-descent). Sketch: write E: y² = f(x) with f ∈ O_K[x] monic. The 2-Selmer group Sel²(E/K) is computable (the x − T map into the étale algebra A = K[x]/(f), with S-units and class groups of the factors of A computable), and every ξ ∈ Sel²(E/K) is realised by an explicit 2-covering curve C_ξ : y² = g_ξ(x) with g_ξ a binary quartic, dehomogenised. The image of E(K)/2E(K) is {ξ : C_ξ(K) ≠ ∅}. Points at infinity of C_ξ are K-rational iff the leading coefficient of g_ξ is a square (decidable; then the answer is yes), and otherwise C_ξ(K) is the set of affine solutions of the two-unknown equation y² = g_ξ(x). So dim_{𝔽₂} E(K)/2E(K) is computed with finitely many D_2(K)-queries, and rank E(K) = dim E(K)/2E(K) − dim E(K)[2].

(e) **GT_2(K) ≡_T GO(K)**: RationalPointsOnSurfacesOfGeneralTypeAreTuringEquivalentToTheGenusOneLayerOverEveryNumberField. **GO(K) ≤_m GO^Z(K)** with Z = ∅, and GO^Z ≤_T RANK by (b).

Assembling: RANK ≤_T D_2 ≤_m HTP_2 ≤_T CUR ≤_T GO^Z ≤_T RANK is a cycle; HTP_2 ≤_m BLIN_3 ≤_T GO^Z puts BLIN_3 on it; MW ≡_T RANK by (a); GT_2 ≡_T GO by (e). For GO itself: GO ≤_m GO^Z, and conversely each query in (d) asks whether the 2-covering C_ξ has a K-point, which is a GO-query on its smooth projective model, so RANK ≤_T GO, whence GO^Z ≤_T RANK ≤_T GO. c.e.-ness: each set is Σ⁰₁ (search for a point or a solution); {(E, k) : rank E(K) ≥ k} is Σ⁰₁ by Lemma 1.1, and RANK is Turing-equivalent to it. ∎

## 3. Monotonicity in the field

**Theorem 3.1.** Let K ⊆ L be number fields. Then RANK(K) ≤_1q RANK(L), uniformly in (K, L): for E/K, rank E(K) is computable from E and the single value rank E_L(L).

*Proof.* Let r_L = rank E(L) (one query, on the base change E_L). By Lemma 1.2 compute P_1, …, P_{r_L} ∈ E(L) generating a subgroup Γ of finite index m in E(L) modulo torsion; add E(L)_tors so that [E(L) : Γ] = m is finite.

Let τ_1, …, τ_k (k = [L:K]) be the K-embeddings of L into a Galois closure M of L/K, computable. The trace

Tr_{L/K} : E(L) → E(K),  P ↦ Σ_i τ_i(P)

is a homomorphism (the sum is taken in E(M); it is fixed by Gal(M/K), so lies in E(K)), and it is computable on explicit points. For Q ∈ E(K) ⊆ E(L), Tr(Q) = kQ. Hence

kE(K) ⊆ Tr(E(L)) ⊆ E(K)  and  m·Tr(E(L)) ⊆ Tr(Γ) ⊆ Tr(E(L)),

so Tr(Γ) has finite index in E(K) and rank E(K) = rank ⟨Tr P_1, …, Tr P_{r_L}, Tr(E(L)_tors)⟩, which Lemma 1.1 computes. ∎

The same proof works verbatim for abelian varieties: **RANK_AV(K) ≤_1q RANK_AV(L)**.

**Corollary 3.2 (the hub grows with the field).** For number fields K ⊆ L, g_K ≤_T g_L, uniformly. In particular g_ℚ ≤_T g_K for every K, and g_K depends only on the isomorphism class of K. Explicitly, each of GO, GO^Z, CUR, D_2, HTP_2, BLIN_3, GT_2 over K Turing-reduces to the same problem over L.

*Proof.* Theorem 2.1 over K and over L, and Theorem 3.1. ∎

This answers open question 4 of FieldUniformTwoUnknownEquationsAndRankDegrees ("for K ⊂ L, is D_2(K) ≤_T D_2(L)?") positively.

**Corollary 3.3 (decidability descends, undecidability ascends).** The class of number fields K with g_K = 0 is closed under subfields. If GO(ℚ) is undecidable, then GO(K), BLIN_3(K), D_2(K), HTP_2(K), GT_2(K) are undecidable for every number field K, and the least undecidable dimension satisfies d(K) = 1 for every K. Conversely, if d(L) ≥ 2 for one L, then d(K) ≥ 2 for every subfield K of L, in particular d(ℚ) ≥ 2.

*Proof.* By TwoLeftUnknownBilinearSystemsAreNPCompleteAndTheCurveLayerIsDecidableOverEveryNumberField, d(K) = 1 iff GO(K) is undecidable. Apply Corollary 3.2. ∎

## 4. A field-independent ceiling

**Theorem 4.1.** For all number fields K, K': RANK_AV(K) ≡_1q RANK_AV(K'), uniformly. Hence g_K ≤_T RANK_AV(ℚ) for every K, and the uniform hub ⊕_K g_K ≤_T RANK_AV(ℚ).

*Proof.* RANK_AV(K) ≤_1q RANK_AV(ℚ) by Weil restriction: Res_{K/ℚ} A is an abelian variety over ℚ of dimension [K:ℚ]·dim A with (Res A)(ℚ) = A(K), and its equations and group law are computable (Weil; this is result 3 of FieldUniformTwoUnknownEquationsAndRankDegrees). RANK_AV(ℚ) ≤_1q RANK_AV(K) by Theorem 3.1 for ℚ ⊆ K (abelian-variety version). Compose. Then g_K ≡_T RANK(K) ≤_T RANK_AV(K) ≡ RANK_AV(ℚ). ∎

So the picture over all number fields is a directed system of c.e. degrees

g_ℚ ≤ g_K ≤ g_L ≤ RANK_AV(ℚ)  (ℚ ⊆ K ⊆ L),

with a single ceiling that does not depend on the field.

## 5. Partial converse on base-changed curves

**Proposition 5.1.** Let L/K be multiquadratic, L = K(√a_1, …, √a_t). On curves defined over K, rank E(L) = Σ_χ rank E^χ(K), the sum over the 2^t quadratic (or trivial) characters χ of Gal(L/K), E^χ the quadratic twist. Hence RANK(L) restricted to base changes from K is ≤_tt RANK(K) with 2^t queries.

*Proof.* E(L) ⊗ ℚ is a ℚ[G]-module, G = Gal(L/K) ≅ (ℤ/2)^t; it splits into χ-isotypic parts, and the χ-part is E^χ(K) ⊗ ℚ (for χ = 1, E(K) ⊗ ℚ). ∎

For non-abelian L/K, or for curves over L not coming from K, the reverse reduction g_L ≤_T g_K is open: rank E(L) is the rank of Res_{L/K} E, an abelian variety, not an elliptic curve.

## 6. Atlas rows

- V12 (rational points on curves): ≡_T g_K, monotone in K.
- V13 (least undecidable dimension): d(ℚ) = 1 ⇒ d(K) = 1 for all K; d(L) ≥ 2 ⇒ d(K) ≥ 2 for K ⊆ L.
- M6 (BLIN_3(K)): was "≤_T genus-one layer, OPEN"; now **≡_T g_K exactly** (HTP_2 ≤_m BLIN_3 closes the loop through RANK ≤_T D_2). Decidability itself is open.
- New row "genus-one hub g_K": c.e. degree, monotone under inclusion, ceiling RANK_AV(ℚ) for every K.

## References

- A. Weil (restriction of scalars); J. H. Silverman, Yu. Zarhin and Yu. Manin (computable heights); D. Masser, S. David (height lower bounds); C. Hermite (Hermite constant).
- L. Alpöge et al. (Dec 2026, confirmed): effective Mordell for plane curves (statements 14–16), HeightGap (statement 31), effective Bombieri–Lang (statement 25, through the general-type package).
- M. Bhargava, A. Burungale, arXiv:2612.08971 (surrounding programme).
- Repository packages: FewLeftUnknownsOverEveryNumberField; TwoLeftUnknownBilinearSystemsAreNPCompleteAndTheCurveLayerIsDecidableOverEveryNumberField; TwoUnknownEquationsAndMordellWeilRanks; FieldUniformTwoUnknownEquationsAndRankDegrees; RationalPointsOnSurfacesOfGeneralTypeAreTuringEquivalentToTheGenusOneLayerOverEveryNumberField; GenusOneLayerTuringEquivalencesAndHypothesisLadder (the ℚ case of Theorem 2.1).
