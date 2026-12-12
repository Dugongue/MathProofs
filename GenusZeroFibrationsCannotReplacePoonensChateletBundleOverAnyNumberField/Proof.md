# Genus-zero fibrations cannot replace Poonen's Châtelet bundle over any number field: proofs

Status: written proof, not independently audited. The case "E = all of 𝔸^1(K)" is close to folklore. The integral-value case (a) and the model lemma used in case (b) are written out here in full.

## 0. Setting

K is a number field. A *genus-zero fibration* is a dominant morphism π: W → ℙ^1_K from a nice (smooth, projective, geometrically integral) surface W whose generic fibre W_η is a smooth projective curve of genus 0, that is, a conic over K(s). Let β ∈ Br K(s)[2] be the class of W_η. Then β = 0 if and only if W_η(K(s)) ≠ ∅.

Let U ⊆ 𝔸^1 be a dense open subset over which π is smooth. For s ∈ U(K), the fibre W_s is a smooth conic of class β(s) ∈ Br K, so W_s(K) ≠ ∅ ⇔ β(s) = 0.

**Why this matters.** Poonen's method (JEMS 2009), and the dimension n_K + 2 encodings built on it, need a fibration μ: W → ℙ^1 with two properties:
- (P1) W_s(K) ≠ ∅ for every s in the set E of values that the pencil ψ = [N(t′) : t_0^m] takes at affine K-points;
- (P2) W_∞(K) = ∅.

Poonen used Châtelet surfaces, so the fibre dimension is 2. A one-dimensional fibre would lower every smooth projective dimension bound by one, to n_K + 1. The theorem below shows that genus-zero fibres can never do this.

## 1. Statement

**Theorem 1.1.** Let π: W → ℙ^1 be a genus-zero fibration over a number field K, and let E ⊆ 𝔸^1(K) be a set with W_s(K) ≠ ∅ for every s ∈ E.
(a) If E ⊇ O_{K,S} for some finite set S of places, then β = 0, π has a section, and in particular W_∞(K) ≠ ∅.
(b) Suppose E accumulates at ∞ at every finite set of places. That is, for every finite set T of places and all neighbourhoods N_v of ∞ in ℙ^1(K_v) (v ∈ T), the set E ∩ ⋂_{v∈T} N_v is infinite. Then W_∞(K) ≠ ∅.

**Corollary 1.2.** No genus-zero fibration has properties (P1) and (P2) for the norm pencil. The value set E = {N(t′) : t′ ∈ K^m ∖ 0} accumulates at ∞ at every finite set of places: for t′ fixed and c ∈ K^×, N(t′/c) = N(t′)/c^m, and c can be made small at all v ∈ T at once by weak approximation. The same holds for any pencil that is regular at the K-points of the hyperplane at infinity and sends them to ∞. So Poonen-type reductions with fibres of dimension one need fibres of genus ≥ 1.

**Corollary 1.3.** No genus-zero fibration has points over every S-integer (or, for K = ℚ, over every integer) and no K-point at infinity. So restricting the unknowns to integral values, for example through the sandwich form of (★) in package NumberFieldCoresCharacteriseDiophantineIntegersInCharacteristicZeroFields, does not revive genus zero.

## 2. Proof of (a): an integral form of Harari's formal lemma

**Step 1: β is unramified on 𝔸^1_K.** Suppose not, and let r be a closed point of 𝔸^1_K where β has nonzero residue χ ∈ H^1(κ(r), ℤ/2). Let L_χ/κ(r) be the corresponding quadratic extension and M/K a finite Galois extension containing L_χ. Fix the embedding κ(r) ⊆ M, and choose σ ∈ Gal(M/κ(r)) ∖ Gal(M/L_χ).

By Chebotarev there are infinitely many finite places v of K, unramified in M, with a place w | v of M whose Frobenius is σ. For such v, the place 𝔓 := w ∩ κ(r) has residue degree 1 over v, because σ fixes κ(r), and it is inert in L_χ, because σ is nontrivial on L_χ.

Spread out over O_{K,S_0}, where S_0 is a finite set containing S, the archimedean places and the places of bad reduction:
- r is defined by a monic m_r ∈ O_{K,S_0}[s];
- β is unramified on 𝔸^1_{O_{K,S_0}} away from the closures of its finitely many ramification points, which are pairwise disjoint over O_{K,S_0};
- the residues extend to unramified characters over O_{K,S_0}.

Take v ∉ S_0 as above, and let r_v ∈ O_v be the root of m_r corresponding to 𝔓. In the henselisation at (s = r_v, 𝔭_v) we have β = β_0 + (χ_v, s − r_v), where β_0 is unramified there and χ_v is the unramified quadratic character of K_v (nontrivial, since 𝔓 is inert in L_χ). This is the standard residue decomposition: Harari, Duke Math. J. 75 (1994), §2; Colliot-Thélène–Skorobogatov, *The Brauer–Grothendieck group* (2021), §10.

Hence for s_v ∈ O_v with v(s_v − r_v) = 1,

  inv_v β(s_v) = inv_v β_0(s_v) + inv_v (χ_v, s_v − r_v) = 0 + 1/2.

The term β_0(s_v) lies in Br O_v = 0.

By the Chinese remainder theorem, O_{K,S} is dense in O_v for v ∉ S. So there are infinitely many s ∈ O_{K,S} with s ≡ s_v (mod 𝔭_v²), and we can take such an s in U(K). Then inv_v β(s) = 1/2, so W_s(K_v) = ∅ and W_s(K) = ∅, although s ∈ E. This is a contradiction.

**Step 2: conclusion.** By Step 1, β ∈ Br(𝔸^1_K) = Br K (K perfect). So β = β_0 is constant. For any s ∈ E ∩ U(K) we get β_0 = β(s) = 0. Thus W_η has a K(s)-point, which extends to a section ℙ^1 → W because ℙ^1 is a regular curve and W is proper. Its value at ∞ lies in W_∞(K). ∎

**Remark 2.1.** The same proof works verbatim for Severi–Brauer fibrations of any relative dimension, with a residue of any order n and σ chosen outside the kernel of χ. The fibre over r_v-adjacent integral points then has invariant χ(σ)·1 ≠ 0.

## 3. Proof of (b)

Let R be the local ring of ℙ^1 at ∞, R̂ ≅ K[[1/s]] its completion, F̂ := Frac R̂, and 𝒲 := W ×_{ℙ^1} Spec R̂. 𝒲 is regular, because R → R̂ is regular. It is proper and flat over R̂, with generic fibre the conic W_η ⊗ F̂ and special fibre W_∞. Write ∂_∞β for the residue of β at ∞.

**Case 1: ∂_∞β = 0.** Then β extends over a neighbourhood O of ∞, and β(∞) ∈ Br K is defined. For each place v, the function s ↦ inv_v β(s) is locally constant on O(K_v) (Brauer evaluation is continuous). So inv_v β(s) = inv_v β(∞) on a v-adic neighbourhood N_v of ∞.

Let T := {v : inv_v β(∞) ≠ 0}, a finite set. By hypothesis there is s ∈ E ∩ U(K) ∩ ⋂_{v∈T} N_v. Then β(s) = 0, because W_s(K) ≠ ∅, while inv_v β(s) = inv_v β(∞) for v ∈ T. Hence T = ∅ and β(∞) = 0.

Then β ⊗ F̂ lies in the image of Br R̂ ≅ Br K, which is β(∞) = 0. So W_η has an F̂-point. By the valuative criterion it extends to an R̂-point of 𝒲, whose reduction lies in W_∞(K).

**Case 2: ∂_∞β ≠ 0.** We show that every regular proper flat R̂-model of a conic with ramified class has a K-point on its special fibre. We use the theory of regular fibred surfaces over a DVR (Liu, *Algebraic Geometry and Arithmetic Curves*, Ch. 9): Castelnuovo's criterion, Thm 9.3.8; factorisation of birational morphisms into blow-ups of closed points, Thm 9.2.2; Zariski's lemma, Thm 9.1.23.

*(i) Reduction to a relatively minimal model.* Contracting exceptional vertical divisors (E ≅ ℙ^1_{k′} with E² = −[k′ : K]) gives a relatively minimal regular model 𝒲_1 with a birational morphism 𝒲 → 𝒲_1. This morphism is a composite of blow-ups of closed points of special fibres. The blow-up of a K-point of a regular surface has exceptional divisor ℙ^1_K. So if 𝒲_1 has a K-point on its special fibre, so does 𝒲, by induction on the number of blow-ups.

*(ii) The special fibre Φ of 𝒲_1.* Here K_{𝒲_1}·Φ = −2 and Φ² = 0.
- If the geometric fibre Φ_K̄ is reducible, it contains a (−1)-curve. Two distinct (−1)-curves E_1, E_2 in it with E_1·E_2 ≥ 1 satisfy (E_1 + E_2)² ≥ 0. By Zariski's lemma, E_1 + E_2 is then a rational multiple of the whole fibre, and comparing −K-degrees forces Φ_K̄ = E_1 + E_2 with E_1·E_2 = 1.
- Otherwise the (−1)-curves of Φ_K̄ are pairwise disjoint. Then a Galois orbit of them forms an exceptional divisor over K, which contradicts relative minimality.

So either Φ_K̄ = E_1 + E_2, or Φ is irreducible over K.

*(iii) Φ_K̄ = E_1 + E_2.* If Galois swaps E_1 and E_2, their unique intersection point is Galois-fixed, hence a K-point. If each E_i is defined over K, then E_i is a smooth genus-zero curve with −K·E_i = 1. It carries a line bundle of odd degree, so it is ℙ^1_K, which has K-points.

*(iv) Φ irreducible over K.* Geometrically, Φ_K̄ cannot be a union of k ≥ 2 conjugate components. By the previous step they would be pairwise disjoint (−1)-curves, and a connected fibre cannot be a disjoint union. So Φ = mΓ with Γ geometrically integral, Γ² = 0 and K·Γ = −2/m. Adjunction gives 2p_a(Γ) − 2 = Γ·(Γ + K) = −2/m. This is an even integer, so m = 1 and p_a(Γ) = 0. Hence Φ = Γ is an integral curve of arithmetic genus 0, that is, a smooth conic. Then 𝒲_1 is smooth over R̂, the conic class extends to Br R̂, and ∂_∞β = 0. This contradicts Case 2.

So in Case 2 the special fibre of 𝒲_1, and hence W_∞, has a K-point. Case 2 needs no hypothesis on E. ∎

## 4. Consequences for the dimension problem

**Corollary 4.1.** Let μ: W → ℙ^1 be any fibration used in a Poonen-type reduction: pull back along a pencil sending the K-points of the hyperplane at infinity to ∞, and require (P1) and (P2). Then the generic fibre of μ is not of genus 0. If the fibres are curves, they have genus ≥ 1.

*Proof.* Theorem 1.1(b) with Corollary 1.2. ∎

**Remark 4.2 (genus ≥ 1).**
- *Genus one.* Property (P1) asks for points on infinitely many genus-one fibres over a set accumulating at ∞, with none at ∞. This is a question about Tate–Shafarevich groups and ranks in families. None of Alpöge's 41 confirmed statements concerns ranks or Ш, so it is not settled here.
- *Genus ≥ 2.* Suppose W is of general type and Bombieri–Lang holds for W (a conjecture, not assumed here). Then W(K) lies in finitely many curves plus a finite set. Each such curve either is a section, which gives a K-point on W_∞, or has a thin image. So (P1) would force E to be thin. Whether the norm-value set is thin is not decided here, so this remains a heuristic obstruction only.

**Remark 4.3 (where the line falls).**
- Surfaces with Brauer–Manin-type Hasse failures (Châtelet) work, and give dimension n_K + 2.
- Conics, and Severi–Brauer fibrations for integral value sets, cannot work.
- Genus-one fibres are the only remaining route to n_K + 1 through a fibration with one-dimensional fibres.

## References

B. Poonen, JEMS 11 (2009). D. Harari, Méthode des fibrations et obstruction de Manin, Duke Math. J. 75 (1994). J.-L. Colliot-Thélène, A. N. Skorobogatov, *The Brauer–Grothendieck group*, Springer (2021). Q. Liu, *Algebraic Geometry and Arithmetic Curves*, Oxford (2002), Ch. 9. Companion packages: SmoothProjectiveHassePrincipleIsManyOneCompleteInDimensionTwoAboveTheUnknownCount, BrauerManinSufficiencyIsManyOneCompleteInDimensionTwoAboveTheUnknownCount, NumberFieldCoresCharacteriseDiophantineIntegersInCharacteristicZeroFields.
