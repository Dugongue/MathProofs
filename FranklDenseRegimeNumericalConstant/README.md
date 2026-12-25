# Frankl's conjecture holds for union-closed families of at least (1/2 − 1/13)·2ⁿ sets

**Status:** written proof by hand, not independently audited; novelty checked only by a short literature search. Frankl's conjecture in general remains **open**.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | **Explicit dense regime.** If U ⊆ 2^[n] is union-closed, U ≠ {∅}, and \|U\| ≥ (11/26)·2ⁿ, then some element lies in at least half the members of U. If moreover 0 < 2ⁿ⁻¹ − \|U\| ≤ 2ⁿ/13, some element lies in strictly more than half. | proved, from Kotlov's theorem (via Karpas) |
| Thm 2 | **Explicit level-2 rounding.** Let f be a ±1-valued function on the cube whose Fourier weight outside level 2 is small in every coordinate direction. Then f is close to a quadratic form with half-integer coefficients, whose values are all congruent mod 2, with explicit constants. | proved |
| Thm 3 | **Density exactly 1/2.** A union-closed family with 2ⁿ⁻¹ members in which no element lies in more than half is, up to relabelling, {A : 1 ∉ A} or {A : \|A∩{1,2}\| ≠ 1}. | proved without Kindler–Safra |

Karpas (arXiv:1708.01434, Theorem 1.4) proved that some absolute c > 0 works in place of 1/13. His c depends on the unspecified constants of the Friedgut–Kalai–Naor and Kindler–Safra theorems. Here both are replaced by a short direct argument, so the only outside input is Kotlov's theorem on subgraphs of the cube. We found no earlier numerical value of c in the literature we searched.

The argument uses the identity from [FranklDenseRegimeExplicit](../FranklDenseRegimeExplicit/README.md), re-derived in Section 1. It answers the first open question there in the form needed: an explicit constant without Kindler–Safra. It does not prove Conjecture 8 of that note.

## 1. Setting and the identity

Identify A ⊆ [n] with x ∈ {±1}ⁿ, where xᵢ = +1 if i ∉ A and xᵢ = −1 if i ∈ A. All expectations are uniform. Let U be union-closed, |U| = (1/2 − δ)2ⁿ, and let f = +1 on U and −1 off U. Write f̂(S) = E f·∏_{i∈S}xᵢ, W_k = Σ_{|S|=k} f̂(S)², f̂ᵢ = f̂({i}), L = Σᵢf̂ᵢ. Then f̂(∅) = −2δ and

f̂ᵢ = 2¹⁻ⁿ(|U| − 2|Uᵢ|), where Uᵢ = {A ∈ U : i ∈ A}.

So "no element lies in more than half of U" means f̂ᵢ ≥ 0 for all i. Call this assumption (R).

Let a be the number of pairs (A, A∪{i}) with i ∉ A, A ∈ U, A∪{i} ∉ U, and b the number with A ∉ U, A∪{i} ∈ U. Put α = 2¹⁻ⁿa, β = 2¹⁻ⁿb. Then L = α − β, and the total influence is Σ_k kW_k = α + β = 2α − L.

**Input (Karpas, Theorem 1.3; from Kotlov's theorem): α ≤ 1.** If A∪{i} = B∪{j} ∉ U with A, B ∈ U and i ≠ j, then A∪B = A∪{i} ∈ U, a contradiction. So each set outside U is counted at most once in a, and a counts the set S′ of non-members having exactly one lower neighbour in U; label such a set by the element d whose removal lands in U. If C and C∪{x} are both in S′ with labels d and d′, then d = d′. Indeed d′ ≠ x because C ∉ U, and if d′ ≠ d then (C∖d) ∪ ((C∪x)∖d′) = C∪x would lie in U. So labels are constant on connected components of S′, every member of a component contains its label, and no component has an edge in the direction of its label. Kotlov: an induced subgraph on more than 2ⁿ⁻¹ vertices of the cube has a component with edges in all n directions. Hence a = |S′| ≤ 2ⁿ⁻¹.

Put w = Σ_{k≥3}(k−2)W_k. Since Σ_k W_k = 1, we have Σ_k kW_k = 2 − 2W₀ − W₁ + w. With W₀ = 4δ² this gives

  2(1−α) + (L − W₁) + w = 8δ².  (1)

**Lemma 1.** Assume (R) and 0 ≤ δ ≤ 1/8; if δ = 0, assume also f̂ᵢ ≤ 1/2 for all i. For each i put εᵢ = f̂ᵢ² + Σ_{S∋i, |S|≥3} f̂(S)². Then

- (a) 1 − W₂ ≤ 12δ²;
- (b) εᵢ ≤ 8δ² for every i;
- (c) Σᵢ εᵢ ≤ 24δ².

*Proof.* First, f̂ᵢ ≤ 1/2. For δ > 0: f̂ᵢ ≤ 2¹⁻ⁿ|U| = 1 − 2δ, so 2δL ≤ Σf̂ᵢ(1−f̂ᵢ) = L − W₁ ≤ 8δ² by (1) and α ≤ 1. Hence f̂ᵢ ≤ L ≤ 4δ ≤ 1/2. Therefore W₁ ≤ L/2, i.e. W₁ ≤ L − W₁. By (1), w ≤ 8δ² − (L − W₁). Now:

- (a) 1 − W₂ = 4δ² + W₁ + W_{≥3} ≤ 4δ² + W₁ + w ≤ 12δ² + W₁ − (L − W₁) ≤ 12δ².
- (b) εᵢ ≤ W₁ + W_{≥3} ≤ W₁ + w ≤ 8δ².
- (c) Σᵢεᵢ = W₁ + Σ_{k≥3}kW_k ≤ W₁ + 3w ≤ 24δ² + W₁ − 3(L − W₁) ≤ 24δ². ∎

## 2. Rounding a nearly quadratic ±1 function

For 0 ≤ ε < 1/(2π²) put φ(ε) = −ln(1 − 2π²ε)/(2π²). It is convex, increasing, and φ(0) = 0.

**Theorem 2.** Let f : {±1}ⁿ → {±1}, let q_{ij} = f̂({i,j}), and let εᵢ = f̂ᵢ² + Σ_{S∋i, |S|≥3}f̂(S)². Suppose every εᵢ < 1/(2π²). Let p_{ij} be the element of ½ℤ nearest to q_{ij} and p(x) = Σ_{i<j}p_{ij}xᵢxⱼ. Then

1. Σⱼ (q_{ij} − p_{ij})² ≤ φ(εᵢ) for every i;
2. each row contains an even number of p_{ij} that are not integers, and all values of p are congruent to each other mod 2;
3. E(f − p)² ≤ (1 − W₂) + ½Σᵢφ(εᵢ).

*Proof.* Fix i. The derivative Dᵢf = ½(f|_{xᵢ=1} − f|_{xᵢ=−1}) = Σ_{S∋i}f̂(S)∏_{j∈S∖i}xⱼ takes values in {−1, 0, 1}. Write Dᵢf = ℓ + e with ℓ = Σⱼq_{ij}xⱼ. Then E e² = εᵢ. Since Dᵢf is an integer, cos(2πℓ) = cos(2πe) ≥ 1 − 2π²e². Taking expectations over independent signs,

  ∏_{j≠i} cos(2πq_{ij}) = E cos(2πℓ) ≥ 1 − 2π²εᵢ > 0.  (2)

(1) If t is the distance from θ to πℤ, then |cos θ| = cos t ≤ e^{−t²/2}, because (ln cos t)′ = −tan t ≤ −t on [0, π/2). For θ = 2πq_{ij} we have t = 2π|q_{ij} − p_{ij}|. Taking logarithms in (2) gives 2π²Σⱼ(q_{ij} − p_{ij})² ≤ −ln(1 − 2π²εᵢ).

(2) No factor in (2) vanishes, so p_{ij} is well defined and cos(2πq_{ij}) has sign (−1)^{2p_{ij}}. The product is positive, so Σⱼ2p_{ij} is even: an even number of the p_{ij} in row i are half-odd, and Σⱼp_{ij}xⱼ is an integer at x = (1,…,1). Flipping one xⱼ changes this sum by the integer ±2p_{ij}, so it is an integer everywhere. Flipping xᵢ changes p(x) by 2·(±Σⱼp_{ij}xⱼ) ∈ 2ℤ. As i was arbitrary, p is constant mod 2.

(3) Let g be the level-2 part of f. Then f − g is orthogonal to g − p, so E(f−p)² = (1 − W₂) + Σ_{i<j}(q_{ij} − p_{ij})², and Σ_{i<j}(q_{ij} − p_{ij})² = ½ΣᵢΣⱼ(q_{ij} − p_{ij})² ≤ ½Σᵢφ(εᵢ). ∎

## 3. Proof of Theorem 1

Assume U ≠ {∅}. For |U| ≥ 2ⁿ⁻¹ this is Karpas's Theorem 1.2. Now suppose 0 < δ ≤ 1/13 and, for contradiction, that no element lies in more than half of U, i.e. (R).

**Upper bound.** Put z = 16π²δ². Then z ≤ 16π²/169 < 0.9345, so by Lemma 1(b) εᵢ ≤ 8δ² < 1/(2π²) and Theorem 2 applies. Convexity and φ(0) = 0 give φ(εᵢ) ≤ (εᵢ/8δ²)φ(8δ²), so Σᵢφ(εᵢ) ≤ 3φ(8δ²) by Lemma 1(c). With Lemma 1(a), Δ := E(f − p)² satisfies

  Δ ≤ 12δ² + (3/2)φ(8δ²) = 12δ² + (3/(4π²))·ln(1/(1 − z)).  (3)

**Lower bound.** Let e = f − p. Since p has no constant term, E e = E f = −2δ. Since f is odd-valued and p is constant mod 2 with values in ½ℤ, all values of e lie in one class c + 2ℤ with c ∈ {0, ½, 1, 3/2}.

- c = 0: e² ≥ 2|e| pointwise, so Δ ≥ 2|E e| = 4δ.
- c = 1: e² ≥ 1, so Δ ≥ 1.
- c = ½: e ∈ {…, −3/2, 1/2, 5/2, …}, so (e − ½)(e + 3/2) ≥ 0, i.e. e² ≥ ¾ − e, and Δ ≥ ¾ + 2δ.
- c = 3/2: e ∈ {…, −1/2, 3/2, …}, so (e + ½)(e − 3/2) ≥ 0, i.e. e² ≥ ¾ + e, and Δ ≥ ¾ − 2δ.

For δ ≤ 1/8 all four bounds are at least 4δ. So Δ ≥ 4δ.

**Comparison.** With (3), 4 − 12δ ≤ (3/(4π²))·(1/δ)·ln(1/(1 − 16π²δ²)). The left side decreases in δ. The right side increases, as its power series in δ has positive coefficients. So it is enough to contradict this at δ = 1/13, that is, to check 4/13 − 12/169 > (3/(4π²))·ln(1/(1 − 16π²/169)). The left side is 40/169 > 0.236. On the right, 1 − 16π²/169 > 0.0655, so the logarithm is below 2.73, and 3/(4π²) < 0.0761, giving a right side below 0.208. This contradiction proves the theorem. ∎

**Why it works.** The error terms are quadratic in δ, because of (1). A union-closed family with density off by δ has a mean off by 2δ, while every admissible quadratic template has mean 0. A quadratic error cannot absorb a linear discrepancy.

## 4. Proof of Theorem 3

Let δ = 0 and assume (R). By (1), α = 1, w = 0 and Σf̂ᵢ(1−f̂ᵢ) = 0. As f̂ᵢ ∈ [0,1], each f̂ᵢ is 0 or 1.

*Some f̂ᵢ = 1.* Then f = xᵢ and U = {A : i ∉ A}.

*All f̂ᵢ = 0.* Then W₂ = 1, every εᵢ = 0, and Theorem 2 gives f = p, with Σ_{i<j}p_{ij}² = 1 and evenly many half-odd entries in each row. So either a single p_{ij} = ±1, or four entries ±½ whose graph has 4 edges and all degrees even. Such a simple graph is a 4-cycle. Every element lies in exactly half of U, hence in some member, so the union of all members gives [n] ∈ U, i.e. f(−1,…,−1) = 1. As f = p is an even function, f(1,…,1) = 1 too.

- Single entry: f(1,…,1) = 1 forces f = xᵢxⱼ, so U = {A : |A∩{i,j}| ≠ 1}.
- 4-cycle: the four signs have sum 2, so exactly one is negative. After relabelling, f = ½(x₁x₂ + x₂x₃ + x₃x₄ − x₄x₁). Then f({4}) = ½(1+1−1+1) = 1 and f({1}) = ½(−1+1+1+1) = 1, but f({1,4}) = ½(−1+1−1−1) = −1. So {1}, {4} ∈ U and {1,4} ∉ U, a contradiction.

Both listed families are union-closed with the stated properties. ∎

## Limits and open questions

- The method needs 2π²εᵢ < 1, which from Lemma 1(b) means δ < 1/(4π) ≈ 0.0796. So 1/13 ≈ 0.0769 is close to the most this version gives. A sharper use of Dᵢf ∈ ℤ than the bound cos(2πe) ≥ 1 − 2π²e², or a bound on εᵢ better than 8δ², would be needed to go further.
- An upper-shadow bound α < 1 for families of density below 1/2 cannot hold for all densities: {A : A∩{1,2} = ∅} has α = 1 at density 1/4. Any extension to that density must use more than α ≤ 1.
- Is there a version for product measures, in the setting of Gendler (arXiv:2504.13347)?

## Credits

- I. Karpas, *Two results on union-closed families*, arXiv:1708.01434: the upper-shadow bound, the density-1/2 theorem, and the strategy of comparing with quadratic templates.
- A. Kotlov, *Bulky subgraphs of the hypercube*, European J. Combin. 21 (2000).
- G. Kindler and S. Safra, and E. Friedgut, G. Kalai and A. Naor: the stability theorems replaced here.
- I. Balla, B. Bollobás, T. Eccles; T. Eccles; G. Czédli: earlier dense-regime thresholds.
