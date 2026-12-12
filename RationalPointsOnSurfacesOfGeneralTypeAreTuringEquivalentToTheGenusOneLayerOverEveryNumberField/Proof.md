# Rational points on surfaces of general type are Turing equivalent to the genus-one layer over every number field

Status: written proof, not independently audited.

## 0. Problems

K is a number field. All varieties are projective and given by equations over K.

- **GO(K)**, the genus-one layer: given a smooth projective geometrically integral curve C/K of genus 1, decide whether C(K) ≠ ∅.
- **GT₂(K)**: given a projective surface X/K of general type (as a promise), decide whether X(K) ≠ ∅.
- **SGT₂(K)**: the same for smooth projective surfaces with ample canonical class. This is a decidable property of the input, so SGT₂ is a problem with no promise.

**Theorem.** For every number field K,

  GO(K) ≤_m SGT₂(K) ≤_m GT₂(K) ≤_T GO(K).

So all three are Turing equivalent, and each is decidable iff the genus-one layer is. If Ш(E/K) is finite for every elliptic curve E/K, all three are decidable. That finiteness is NOT among the confirmed statements, so it is not assumed.

The middle reduction is the identity. The other two are proved in §1 and §2.

## 1. GT₂(K) ≤_T GO(K)

This uses RationalPointsOnVarietiesOfGeneralTypeReduceToLowerDimensionOverEveryNumberField, Theorem 1.1, which rests on the confirmed effective Bombieri–Lang statement of Alpöge et al. It gives X(K) = Φ ∪ Z₁(K) ∪ … ∪ Z_s(K), where Φ is a finite computable set and the Z_j are computable closed subsets of dimension ≤ 1. Decompose each Z_j into K-irreducible components and decide each component Y as follows.

1. **dim Y = 0.** A finite computation.
2. **Y not geometrically irreducible.** Y(K) lies in the finite intersection of the conjugate geometric components. This is a finite computation.
3. **Y a geometrically integral curve.** Compute its normalisation ν: Ỹ → Y and the genus g of Ỹ. Since Y(K) = ν(Ỹ(K)) ∪ (Sing Y)(K), and Sing Y is finite and computable, it suffices to decide Ỹ(K) ≠ ∅.
   - g ≥ 2: Ỹ is of general type. The same Theorem 1.1, applied in dimension 1, computes Ỹ(K): a nonzero univariate H has finitely many roots, and points of bounded height form a finite set. (Alternatively, effective Mordell, Alpöge statements 14–16.)
   - g = 0: Ỹ is a conic after an anticanonical embedding (computable). Ỹ(K) ≠ ∅ iff Ỹ is locally soluble at the finitely many places dividing 2·disc and the real places (Hasse–Minkowski). This is decidable.
   - g = 1: query GO(K) on Ỹ.

X(K) ≠ ∅ iff Φ ≠ ∅ or some component returns "yes". ∎

## 2. GO(K) ≤_m SGT₂(K)

Let C/K be a genus-one curve. We compute a smooth projective surface S_C with ample K_{S_C} and a morphism p: S_C → C, such that p has a section over K. Then S_C(K) ≠ ∅ ⇔ C(K) ≠ ∅.

**Construction.**

1. Compute a K-rational effective divisor D on C of positive degree. A hyperplane section of any embedding of C over K will do. Fix 0 ≠ t ∈ H⁰(C, O(D)), which is computable.
2. On Y = C × ℙ¹ with fibre coordinates (u₀ : u₁), let L = O_C(D) ⊠ O_{ℙ¹}(m) with m ≥ 3. Consider sections of L^{⊗2} = O_C(2D) ⊠ O(2m) of the form

     F = t² · u₁^{2m} + Σ_{j<2m} s_j · u₁^j u₀^{2m−j},  with s_j ∈ H⁰(C, O(2D)).

3. Let S_F be the double cover of Y branched along B_F = {F = 0}. Inside the total space of L it is given by w² = F.

**Lemma 2.1.** For (s_j) outside a proper Zariski-closed subset of the affine parameter space, B_F is a smooth curve. Hence a suitable F with rational coefficients can be found by search, and smoothness is a decidable property.

*Proof.* On u₀ ≠ 0 the family contains F₀ + s₀u₀^{2m} with s₀ ranging over H⁰(O(2D)). Since deg 2D ≥ 2, O(2D) is basepoint free on the genus-one curve C. So the linear system is basepoint free there, and Bertini (characteristic 0) gives smoothness of the generic member on u₀ ≠ 0.

On u₀ = 0 we have F = t² u₁^{2m}. The base points of the family there are {t = 0} × {∞}, finitely many points. At such a point (c₀, ∞), in the local coordinate u₀ (with u₁ = 1), F = t(c)² + s_{2m−1}(c)·u₀ + O(u₀²). We have ∂F/∂u₀ = s_{2m−1}(c₀), which is nonzero for s_{2m−1} outside the hyperplane of sections vanishing at c₀. So B_F is smooth there for generic (s_j).

Smoothness of the curve B_F is decidable by a Jacobian computation. ∎

**Lemma 2.2.** For smooth B_F, S = S_F is a smooth projective geometrically integral surface with K_S = π*(K_Y + L) = π*(O_C(D) ⊠ O_{ℙ¹}(m − 2)), which is ample. In particular S is of general type.

*Proof.* A double cover branched along a smooth divisor in |L^{⊗2}| is smooth, and K_S = π*(K_Y + L) (standard double-cover formula). K_Y = O_C ⊠ O(−2), since K_C is trivial. So K_Y + L = O(D) ⊠ O(m − 2). This is ample on C × ℙ¹ because deg D > 0 and m ≥ 3, and the pullback of an ample bundle under a finite map is ample. S is geometrically integral because B_F ≠ ∅ and F is not a square: its restriction to a general fibre is a binary form of degree 2m with distinct roots. ∎

**Lemma 2.3.** S(K) ≠ ∅ ⇔ C(K) ≠ ∅.

*Proof.* (⇒) The composite p: S → Y → C is a morphism defined over K.

(⇐) The rational section σ: C → S, c ↦ (c, (0:1), w = t(c)), satisfies w² = t² = F on u₀ = 0. It is a morphism into the total space of L (w = t is a global section of O(D) = L|_{C×{∞}}), defined over K. So σ(C(K)) ⊆ S(K). ∎

The map C ↦ S_C is computable: compute D and t, then search for (s_j) with B_F smooth, which terminates by Lemma 2.1. Its outputs lie in SGT₂, and ampleness of K_S is decided from the formula. This proves GO(K) ≤_m SGT₂(K). ∎

## 3. Consequences

**Corollary 3.1 (smooth surfaces in ℙ³).** For smooth surfaces X ⊆ ℙ³_K of degree ≥ 5, and for smooth complete-intersection surfaces with Σd_i ≥ N + 2, the K-point problem and the Hasse principle problem are Turing reducible to GO(K). Local solubility is decidable, so the Hasse principle reduces to K-points plus a finite local computation.

**Corollary 3.2 (no Poonen-type hardness for general-type surfaces without genus one).** Any proof that K-points on (smooth) surfaces of general type are undecidable yields an undecidability proof for GO(K). Conversely, any Σ⁰₁-hard family inside GO(K) transfers to smooth surfaces with ample canonical class. In the dimension frontier of RationalPointsOnVarietiesOfGeneralTypeReduceToLowerDimensionOverEveryNumberField: d_gt(K) = 2 iff d_min(K) = 1 iff GO(K) is undecidable.

**Remark 3.3.** The surfaces S_C are double covers of C × ℙ¹ and are not hypersurfaces in ℙ³. Whether GO(K) many-one reduces to smooth quintic surfaces in ℙ³ is open. A genus-one curve lies on many smooth quintics, but no construction controls their other K-points.

## References

Alpöge et al. (Dec 2026, confirmed), effective Bombieri–Lang (GeneralOver) and effective Mordell (statements 14–16). Hasse–Minkowski. Bertini. Barth–Hulek–Peters–Van de Ven (double covers, canonical class). Repository packages named above.
