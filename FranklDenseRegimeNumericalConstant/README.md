# Strict majorities in dense union-closed families, by a short argument

**Status:** written proof by hand, not independently audited. Frankl's conjecture in general remains **open**.

**Correction to the first version of this page.** The first version presented Frankl's conjecture at density 1/2 − 1/13 ≈ 0.423 and said that no earlier numerical constant was found. That was wrong. C. D. Long, *Frankl's conjecture at cube density 17/48* (Hexagon 2612.01185, 10 December 2026), had already proved it at density 17/48 ≈ 0.354, and he cites two earlier explicit constants. Long's threshold is lower than any on this page, and a later preprint of X. Bai claims a lower one still, 83/384 ≈ 0.216 (see below). This version is reorganised around what his theorem does not state, namely strictness, and uses his idea of applying the Ellis–Leader inequality.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | **Strict majority.** Let u₀ = (5 − √(11/3))/8 < 0.3857. If U ⊆ 2^[n] is union-closed and u₀·2ⁿ ≤ \|U\| < 2ⁿ⁻¹, then some element lies in **strictly more** than half the members of U. | proved, from the theorems of Kotlov (via Karpas) and Ellis–Leader |
| Thm 2 | **Density exactly 1/2.** A union-closed family with 2ⁿ⁻¹ members in which no element lies in more than half is, up to relabelling, {A : 1 ∉ A} or {A : \|A∩{1,2}\| ≠ 1}. | proved, from Kotlov's theorem only |
| Thm 3 | **Explicit level-2 rounding.** A ±1-valued function whose Fourier weight outside level 2 is small in every coordinate direction is close to a half-integral quadratic form whose values are all congruent mod 2. | proved; not needed for Theorems 1 and 2 |

How this relates to Long's theorem: his covers densities down to 17/48 and gives an element in *at least* half the members. As stated, it does not exclude a tie at densities below 1/2. The same holds for Theorem 1.1 of X. Bai, *The union-closed sets conjecture for dense families* (preprint, 22 December 2026, doi:10.5281/zenodo.25519906), which claims an element in *at least* half the members for every union-closed family with a nonempty member and density at least 83/384. That is the lowest density threshold we found. We have not checked its proof. Theorem 1 here is not implied by either theorem as stated: it excludes ties for densities in [u₀, 1/2). Its proof is shorter than Long's because it needs no rounding step. The classification in Theorem 2 was already given in [FranklDenseRegimeExplicit](../FranklDenseRegimeExplicit/README.md) using the exact Kindler–Safra theorem; the proof here does not use that theorem. We have not found Theorem 1's strict form or Theorem 3 in the literature we checked (see the end), but we make no priority claim.

## 1. Setting and the identity

Identify A ⊆ [n] with x ∈ {±1}ⁿ, where xᵢ = +1 if i ∉ A and xᵢ = −1 if i ∈ A. All expectations are uniform. Let U be union-closed, |U| = (1/2 − δ)2ⁿ, and let f = +1 on U and −1 off U. Write f̂(S) = E f·∏_{i∈S}xᵢ, W_k = Σ_{|S|=k} f̂(S)², f̂ᵢ = f̂({i}), L = Σᵢf̂ᵢ. Then f̂(∅) = −2δ and

f̂ᵢ = 2¹⁻ⁿ(|U| − 2|Uᵢ|), where Uᵢ = {A ∈ U : i ∈ A}.

So "no element lies in more than half of U" means f̂ᵢ ≥ 0 for all i. Call this assumption (R).

Let a be the number of pairs (A, A∪{i}) with i ∉ A, A ∈ U, A∪{i} ∉ U, and b the number with A ∉ U, A∪{i} ∈ U. Put α = 2¹⁻ⁿa, β = 2¹⁻ⁿb. Then L = α − β, and the total influence is Σ_k kW_k = α + β = 2α − L.

**Input (Karpas, Theorem 1.3; from Kotlov's theorem): α ≤ 1.** If A∪{i} = B∪{j} ∉ U with A, B ∈ U and i ≠ j, then A∪B = A∪{i} ∈ U, a contradiction. So each set outside U is counted at most once in a, and a counts the set S′ of non-members having exactly one lower neighbour in U; label such a set by the element d whose removal lands in U. If C and C∪{x} are both in S′ with labels d and d′, then d = d′. Indeed d′ ≠ x because C ∉ U, and if d′ ≠ d then (C∖d) ∪ ((C∪x)∖d′) = C∪x would lie in U. So labels are constant on connected components of S′, every member of a component contains its label, and no component has an edge in the direction of its label. Kotlov: an induced subgraph on more than 2ⁿ⁻¹ vertices of the cube has a component with edges in all n directions. Hence a = |S′| ≤ 2ⁿ⁻¹.

Put w = Σ_{k≥3}(k−2)W_k. Since Σ_k W_k = 1, we have Σ_k kW_k = 2 − 2W₀ − W₁ + w. With W₀ = 4δ² this gives

  2(1−α) + (L − W₁) + w = 8δ².  (1)

**Lemma 1.** Assume (R), put m = 2δ = 1 − 2|U|/2ⁿ, and let η = Pr[f(x) ≠ f(−x)].

- (a) If 0 < m ≤ 1/4, then η ≤ 2m² < m.
- (b) If m = 0, then either f = xᵢ for some i, or η = 0 and every f̂ᵢ = 0.

*Proof.* By (1) and α ≤ 1, (L − W₁) + w ≤ 2m², where L − W₁ = Σᵢf̂ᵢ(1−f̂ᵢ). Also η = Σ_{|S| odd}f̂(S)² ≤ W₁ + w.

(a) f̂ᵢ ≤ 2¹⁻ⁿ|U| = 1 − m, so mL ≤ L − W₁ ≤ 2m² and f̂ᵢ ≤ L ≤ 2m ≤ 1/2. Hence W₁ ≤ L/2, i.e. W₁ ≤ L − W₁, and η ≤ 2m². Finally 2m² < m because m < 1/2.

(b) Here w = 0 and every f̂ᵢ(1−f̂ᵢ) = 0, so each f̂ᵢ is 0 or 1. If some f̂ᵢ = 1 then f = xᵢ. Otherwise W₁ = 0 and η = 0. ∎

## 2. Proof of Theorem 1

**The antipodal inequality.** For a set A in the cube let I(A) be the number of edges leaving A divided by 2ⁿ⁻¹. For dyadic x ∈ [0,1] let F(x) be this quantity for an initial segment of density x in the binary order. Then F(x) = F(1−x), and F(x) = 2x + ½F(2x) for x ≤ 1/2. Ellis and Leader (arXiv:1609.04270, Theorem 2): an antipodal set (A = −A) of density x ≤ 1/2 has I(A) ≥ g(x) := 2x + F(x).

**Lemma 2.** If x is dyadic and 1/3 < x ≤ 1/2, then g(x) ≥ 2. Equality holds only for x = 1/2 or x ≤ 3/8.

*Proof.* Use 2y + F(y) to define g on [0,1]. For y ∈ [1/2, 1], F(y) = F(1−y) = 2(1−y) + ½F(2−2y), so g(y) − 2 = ½F(2−2y) ≥ 0, with equality only for y ∈ {1/2, 1}, since F vanishes only at 0 and 1. For x ∈ [1/4, 1/2], applying the recursion twice gives F(x) = 1 + ¼F(4x−1), which is the same as g(x) − 2 = ¼(g(4x−1) − 2). The map x ↦ 4x − 1 multiplies the distance from 1/3 by 4. So iterating it from x ∈ (1/3, 1/2) reaches [1/2, 1] after finitely many steps, and g(x) ≥ 2. If 3/8 < x < 1/2, one step lands in (1/2, 1), where the inequality is strict. ∎

**The argument.** Suppose u = |U|/2ⁿ ∈ [u₀, 1/2) and no element lies in more than half of U, i.e. (R). Then 0 < m = 1 − 2u < 1/4. Regard U as a subset A of {±1}ⁿ. The sets C = A ∩ (−A) and D = A ∪ (−A) are antipodal, with densities

  c = u − η/2 and d = u + η/2.

- By Lemma 1(a), d = (1 − m + η)/2 < 1/2.
- Also c ≥ u − m² = u − (1−2u)² ≥ 1/3. Indeed 4u² − 5u + 4/3 ≤ 0 between its roots (5 ± √(11/3))/8, and u lies between them. As c is dyadic, c > 1/3.

The edge boundary is submodular, and I(f) := I(A) = I(−A). With Ellis–Leader and Lemma 2,

  2I(f) = I(A) + I(−A) ≥ I(C) + I(D) ≥ g(c) + g(d) ≥ 4.

On the other hand I(f) = 2α − L ≤ 2, because α ≤ 1 and L ≥ 0. So equality holds throughout and g(c) = g(d) = 2. As c ≤ d < 1/2, Lemma 2 gives c, d ≤ 3/8, so 2u = c + d ≤ 3/4. But 2u ≥ 2u₀ > 0.77, a contradiction. ∎

## 3. Proof of Theorem 2

Let |U| = 2ⁿ⁻¹ and assume (R). Apply Lemma 1(b).

- If f = xᵢ, then U = {A : i ∉ A}.
- Otherwise η = 0, so U is closed under complementation, and hence under intersection, since A∩B = (Aᶜ∪Bᶜ)ᶜ. So U is a Boolean subalgebra of 2^[n]. Its atoms partition [n] into b blocks and |U| = 2^b. From b = n − 1, exactly one block has two elements i, j and the others are singletons. Thus U = {A : |A∩{i,j}| ≠ 1}.

Both families are union-closed, and no element lies in more than half of their members. ∎

## 4. Rounding a nearly quadratic ±1 function

This section is independent of the rest. It was used in the first version of this page to prove Frankl's conjecture at density 1/2 − 1/13 without Ellis–Leader; Theorem 1 supersedes that. It is kept as an explicit, elementary stability statement of Kindler–Safra type at level 2.

For 0 ≤ ε < 1/(2π²) put φ(ε) = −ln(1 − 2π²ε)/(2π²). It is convex, increasing, and φ(0) = 0.

**Theorem 3.** Let f : {±1}ⁿ → {±1}, let q_{ij} = f̂({i,j}), and let εᵢ = f̂ᵢ² + Σ_{S∋i, |S|≥3}f̂(S)². Suppose every εᵢ < 1/(2π²). Let p_{ij} be the element of ½ℤ nearest to q_{ij} and p(x) = Σ_{i<j}p_{ij}xᵢxⱼ. Then

1. Σⱼ (q_{ij} − p_{ij})² ≤ φ(εᵢ) for every i;
2. each row contains an even number of p_{ij} that are not integers, and all values of p are congruent to each other mod 2;
3. E(f − p)² ≤ (1 − W₂) + ½Σᵢφ(εᵢ).

*Proof.* Fix i. The derivative Dᵢf = ½(f|_{xᵢ=1} − f|_{xᵢ=−1}) = Σ_{S∋i}f̂(S)∏_{j∈S∖i}xⱼ takes values in {−1, 0, 1}. Write Dᵢf = ℓ + e with ℓ = Σⱼq_{ij}xⱼ. Then E e² = εᵢ. Since Dᵢf is an integer, cos(2πℓ) = cos(2πe) ≥ 1 − 2π²e². Taking expectations over independent signs,

  ∏_{j≠i} cos(2πq_{ij}) = E cos(2πℓ) ≥ 1 − 2π²εᵢ > 0.  (2)

(1) If t is the distance from θ to πℤ, then |cos θ| = cos t ≤ e^{−t²/2}, because (ln cos t)′ = −tan t ≤ −t on [0, π/2). For θ = 2πq_{ij} we have t = 2π|q_{ij} − p_{ij}|. Taking logarithms in (2) gives 2π²Σⱼ(q_{ij} − p_{ij})² ≤ −ln(1 − 2π²εᵢ).

(2) No factor in (2) vanishes, so p_{ij} is well defined and cos(2πq_{ij}) has sign (−1)^{2p_{ij}}. The product is positive, so Σⱼ2p_{ij} is even: an even number of the p_{ij} in row i are half-odd, and Σⱼp_{ij}xⱼ is an integer at x = (1,…,1). Flipping one xⱼ changes this sum by the integer ±2p_{ij}, so it is an integer everywhere. Flipping xᵢ changes p(x) by 2·(±Σⱼp_{ij}xⱼ) ∈ 2ℤ. As i was arbitrary, p is constant mod 2.

(3) Let g be the level-2 part of f. Then f − g is orthogonal to g − p, so E(f−p)² = (1 − W₂) + Σ_{i<j}(q_{ij} − p_{ij})², and Σ_{i<j}(q_{ij} − p_{ij})² = ½ΣᵢΣⱼ(q_{ij} − p_{ij})² ≤ ½Σᵢφ(εᵢ). ∎

## Open questions

- Does strictness hold on (1/4, u₀) as well? In this range Bai's theorem, if correct, gives an element in at least half the members but does not exclude ties. The range cannot include density 1/4: for n ≥ 4 the unions of the blocks {1,2}, {3,4}, {5}, …, {n} form a family of density exactly 1/4 in which every element lies in exactly half the members (Bai, Section 11.2, notes such families at every density 2⁻ᵐ). If Frankl's conjecture holds, then by Long's 2612.06645 a tie forces the density to be a power of 1/2, so the answer would be yes. For the part [17/48, u₀), Long's bound η ≤ 1/8 leaves several pairs (c, d) with g(c) + g(d) = 4 there, for example (11/32, 3/8). Excluding them needs the structure of the extremal sets in the Ellis–Leader inequality, or a further use of union-closedness.
- Below density 1/3 this comparison breaks down for general Boolean functions: g(x) < 2 is possible for x < 1/3. Any extension must use more about union-closed families than the bound α ≤ 1.

## Literature checked

- arXiv and Hexagon search results for "union-closed", by title and abstract, and Hexagon search results for "Frankl", as of 25 December 2026. Read in full: Long's 2612.01185. Read in part: Karpas, Ellis–Leader, Long's 2612.06645, and Bai's preprint (doi:10.5281/zenodo.25519906; statements, introduction and closing sections, not the main proofs). Bai's preprint did not appear in the Hexagon listing.
- Long's 2612.06645 shows that Frankl's conjecture implies that every separating union-closed family with largest frequency exactly 1/2 is a power set. Theorem 1 gives the absence of ties unconditionally, but only for densities in [u₀, 1/2).

## Credits

- C. D. Long, *Frankl's conjecture at cube density 17/48*, Hexagon 2612.01185: a lower threshold than the one here, the passage to A ∩ (−A) and A ∪ (−A), and the use of the Ellis–Leader inequality with this recursion.
- X. Bai, *The union-closed sets conjecture for dense families*, preprint, 22 December 2026, doi:10.5281/zenodo.25519906: the lowest claimed threshold, 83/384, and the tie examples at densities 2⁻ᵐ.
- I. Karpas, *Two results on union-closed families*, arXiv:1708.01434: the upper-shadow bound and the Boolean-analysis approach.
- A. Kotlov, *Bulky subgraphs of the hypercube*, European J. Combin. 21 (2000).
- D. Ellis and I. Leader, *An isoperimetric inequality for antipodal subsets of the discrete cube*, European J. Combin. 70 (2018).
- G. Kindler and S. Safra: the stability theorem that Theorem 3 parallels.
