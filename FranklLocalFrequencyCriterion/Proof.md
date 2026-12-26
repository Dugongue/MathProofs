# The local frequency criterion for Frankl-complete families: proofs

## 0. Setting

All families are finite. Let Y be a finite nonempty set and K ⊆ 2^Y. For X ⊆ Y let M(X) be the union of all members of K contained in X. Thus i ∈ M(X) exactly when some S ∈ K satisfies i ∈ S ⊆ X. K is *Frankl-complete on Y* if every finite union-closed family 𝓕 ⊇ K (the ground set may be larger than Y) has an element of Y in at least half of its members.

Let X be a uniformly random subset of Y. The *local frequency* of i ∈ Y is

  c_i = P(i ∈ M(X) | i ∈ X).

Let L_i = {Z ⊆ Y∖{i} : i ∈ M(Z ∪ {i})}. It is an up-set in the cube 2^(Y∖i), and its density there is c_i.

Let θ be the infimum of all numbers t such that "c_i ≥ t for all i ∈ Y" implies that K is Frankl-complete on Y.

X. Bai (*The union-closed sets conjecture for dense families*, 22 December 2026, doi 10.5281/zenodo.25519906, cited as [B]) proved θ ≤ 1/3 (Theorem 3.3), using equal weights on Y, and showed that equal weights do not give less than 1/3 (Proposition 3.4). In Section 11.4 he says that a criterion with 1/4 in place of 1/3 would be interesting. We prove:

**Theorem A.** θ ≥ 0.303. In particular the criterion with 1/4 is false. For the 15 cells of a 3 × 5 grid, with K the three rows and the five columns, every c_i equals 19/64 > 1/4, and K is not Frankl-complete.

**Theorem B.** θ ≤ 1/3 − 1/40000. If c_i ≥ 1/3 − 1/40000 for all i ∈ Y, then K is Frankl-complete on Y. The proof uses weights with two values.

**Corollary C.** Let 𝓕 be a union-closed family on Y with a nonempty member, and let M(X) be the union of the members contained in X. If P(i ∈ M(X) | i ∈ X) ≥ 1/3 − 1/40000 for every i ∈ Y, then some element lies in at least half of the members of 𝓕. (Take K = 𝓕.)

These statements do not settle Question 11.3 of [B]. That question asks for more than a quarter of the sets X ∋ i to be *members* of a union-closed K, which is stronger than c_i > 1/4.

### Facts used

For a down-set Q in a cube 2^V let ∂_jQ = {Z ∈ Q : j ∉ Z, Z∪{j} ∉ Q}. Densities are relative to the cube: q = |Q|/2^|V|, t_j = |∂_jQ|/2^|V|, I = I(Q) = Σ_j t_j. Q has density q + t_j on {Z : j ∉ Z} and q − t_j on {Z : j ∈ Z}.

**(F1)** [B, Theorem 2.1(a)]. Suppose x ∈ [0,∞)^Y, x ≠ 0, and Σ_{j≠i} x_j|∂_jQ| ≥ x_i|Q| for every i ∈ Y and every down-set Q ⊆ 2^(Y∖i) with Q ∩ L_i = ∅. Then K is Frankl-complete on Y.

**(F2)** Edge isoperimetry (Harper) in Takagi form. Let ‖y‖ be the distance from y to the nearest integer and τ(y) = Σ_{k≥0} 2^(−k)‖2^k y‖. Then τ(y) = τ(1−y), I(Q) ≥ τ(q), and, applying this to both halves of the cube in direction j,

  I(Q) ≥ t_j + ½(τ(q+t_j) + τ(q−t_j)) for every j.

**(F3)** [B, Lemma 3.1]. The Takagi function satisfies

- τ(y) ≥ 2y on [0,1/3], τ(y) ≥ 3y on [0,1/6], τ(y) ≥ 4y on [0,1/12];
- τ(y) ≥ 1−y on [1/3,1/2], and τ(y) ≥ y on [0,2/3];
- τ(y) ≥ y+1/4 on [1/12,5/12], and τ(y) ≥ 5/8 on [7/24,11/24];
- τ(y) = 1/2 + ¼τ(4y−1) = 1/2 + ¼τ(2−4y) on [1/4,1/2].

**(F4)** [B, Lemma 4.2(c)]. If t is the largest t_j, then I ≥ 24q(1−q)/(5+16t).

*Proof of (F4), for completeness.* Let f = 1_Q with Walsh coefficients f̂(S), so |f̂({j})| = t_j. The function D_jf(Z) = f(Z∖j) − f(Z∪j) is 0/1-valued with mean 2t_j, so 4Σ_{S∋j} f̂(S)² = 2t_j. The part with |S| = 1 is 4t_j². The part with |S| = 2 is the level-one weight of D_jf. For a 0/1-valued g with mean u, let ℓ be the level-one part of g and σ = E ℓ². Then σ = E[gℓ] ≤ E[gℓ⁺] ≤ u^{1/2}(σ/2)^{1/2}, because ℓ is odd under complementation. So σ ≤ u/2, and the part with |S| = 2 is at most t_j. Summing over j, 4Σ_{|S|≥3}|S| f̂(S)² ≥ I − 4W with W = Σt_j². Also 4Σ_{|S|≥3}(|S|−2) f̂(S)² = 2I + 4W − 8q(1−q). Since |S| ≤ 3(|S|−2) for |S| ≥ 3, we get 3(2I + 4W − 8q(1−q)) ≥ I − 4W, that is 5I + 16W ≥ 24q(1−q). Finally W ≤ tI. ∎

## 1. Proof of Theorem A

Let k_1,…,k_r ≥ 3 and Y = [k_1] × … × [k_r]. Let K consist of all axis-parallel lines of Y; a line in direction s has k_s points. Put a_s = k_s − 1 and

  ρ = Σ_s a_s/(2^(a_s) − 1).

**Proposition 1.** Every point has c_i = 1 − Π_s(1 − 2^(−a_s)). If ρ < 1, then K is not Frankl-complete on Y.

*Proof.* The r lines through i meet pairwise only in i. So Z ∈ L_i exactly when Z contains one of the r disjoint sets e∖{i}, where e runs over the lines through i. This gives the formula for c_i.

Let Q_i be the complement of L_i in 2^(Y∖i), and let

  𝓗_i = 2^(Y∖i) ∪ {A ∪ {i} : A ∈ L_i}.

𝓗_i is union-closed because L_i is an up-set. Moreover A ∪ S ∈ 𝓗_i for A ∈ 𝓗_i and S ∈ K: if i ∉ A ∪ S this is clear, if i ∈ A then (A∪S)∖i ⊇ A∖i ∈ L_i, and if i ∈ S then (A∪S)∖i ⊇ S∖i ∈ L_i.

Write β_y(𝓗) = 2|{A ∈ 𝓗 : y ∈ A}| − |𝓗|. Then β_i(𝓗_i) = |L_i| − 2^(|Y|−1) = −|Q_i|. For y ≠ i, the sets missing from 𝓗_i are Z ∪ {i} with Z ∈ Q_i, so β_y(𝓗_i) = |{Z ∈ Q_i : y ∉ Z}| − |{Z ∈ Q_i : y ∈ Z}| = |∂_yQ_i|. If y is on no line through i, this is 0. If y lies on the line e ∋ i with |e∖i| = a, compare traces on e∖i. Q_i allows every trace on e∖i except the full one, independently of the other lines. One of the 2^a − 1 allowed traces misses y and becomes full when y is added. So β_y(𝓗_i) = |Q_i|/(2^a − 1).

By symmetry all |Q_i| equal one number N ≥ 1. A fixed point y lies on one line in each direction, so

  Σ_{i∈Y} β_y(𝓗_i) = −N + Σ_s a_s·N/(2^(a_s) − 1) = −N(1−ρ) < 0 for every y ∈ Y.

Take the list of all 𝓗_i, i ∈ Y, and repeat it so often that the sum over the list is less than −2^|Y| for every y. Call the resulting list 𝓑_1,…,𝓑_m, with m ≥ 2. Let 𝓐 consist of ∅ and all unions of members of K, and let T = {τ_1,…,τ_m} be new elements. Put

  𝓕 = 𝓐 ∪ {A ∪ (T∖{τ_s}) : A ∈ 𝓑_s, 1 ≤ s ≤ m} ∪ {A ∪ T : A ⊆ Y}.

The three groups have different traces on T. 𝓕 is union-closed. Two sets with the same trace are covered by closure of 𝓐, 𝓑_s and 2^Y. A set of 𝓐 joined to a set with trace T∖{τ_s} stays in 𝓑_s, by the module property above. All other unions have trace T. For y ∈ Y the last group contributes 0 to β_y(𝓕), the first at most 2^|Y|, and the middle group less than −2^|Y|. So every y ∈ Y lies in fewer than half of the members of 𝓕 ⊇ K. ∎

*Examples.*

- (k_1,k_2) = (3,5): ρ = 2/3 + 4/15 = 14/15 < 1 and c_i = 1 − (3/4)(15/16) = 19/64 = 0.296875.
- (k_1,…,k_4) = (3,5,8,11): ρ = 2/3 + 4/15 + 7/127 + 10/1023 < 0.9983 and c_i = 1 − (3/4)(15/16)(127/128)(1023/1024) > 0.303.

The second example proves Theorem A. ∎

*Remark.* The lines form a linear set system, so Proposition 1 is also a case of Long's characterisation of Frankl-complete linear systems (Hexagon 2612.01186, Theorem 1). With equal weights his theorem also gives the converse: the grid is Frankl-complete if ρ ≥ 1. What is new here is the use as a counterexample to the criterion with 1/4.

## 2. Two stability lemmas

**Lemma 2.** Let 0 < η ≤ 1/2000 and let Q be a down-set with |q − 2/3| ≤ η and I(Q) ≤ 2/3 + 2η. Then some direction j satisfies 1 − q − t_j ≤ 14η.

*Proof.* Let t = t_j be the largest boundary, p = 1−q−t ≥ 0 and h = q−t = 2q−1+p. So h = 1/3 + p + e with |e| ≤ 2η.

By (F4), 5 + 16t ≥ 24q(1−q)/(2/3+2η). Here 24q(1−q) ≥ 16/3 − 8.1η, so 5 + 16t ≥ (8 − 12.2η)/(1+3η) ≥ 8 − 36.2η. Hence t ≥ 3/16 − 2.3η and p ≤ 7/48 + 3.3η.

By (F2) and τ(1−p) = τ(p),

  τ(p) + τ(h) ≤ 2(I − t) ≤ 2/3 + 6η + 2p.  (1)

*Case p ≤ 1/12.* Then τ(p) ≥ 4p. Also τ(h) ≥ 1 − h − 6η. For h ≥ 1/3 this is (F3). For 1/3 − 2η ≤ h < 1/3 we have τ(h) ≥ 2h ≥ 2/3 − 4η and 1 − h ≤ 2/3 + 2η. So τ(h) ≥ 2/3 − p − 8η, and (1) gives p ≤ 14η.

*Case 1/12 < p ≤ 1/8 − 2η.* Then 7/24 ≤ h ≤ 11/24, so τ(p) + τ(h) ≥ p + 1/4 + 5/8, and (1) gives p ≥ 5/24 − 6η > 1/8, a contradiction.

*Case p > 1/8 − 2η.* Then 1/4 < h < 1/2 and τ(h) = 1/2 + ¼τ(z) with z = 2 − 4h = 2/3 − 4p − 4e. Here 0 < z < 5/12, so τ(z) ≥ min(4z, z+1/4) by (F3), and τ(p) ≥ p + 1/4.

- If the minimum is z + 1/4, the left side of (1) is at least 3/4 + 11/48 − 2η = 47/48 − 2η. The right side is at most 2/3 + 7/24 + 12.6η = 46/48 + 12.6η. This is impossible for η ≤ 1/2000.
- If it is 4z, the left side is at least p + 3/4 + 2/3 − 4p − 8η. So (1) gives 5p ≥ 3/4 − 14η. But 5p ≤ 35/48 + 16.5η, so 30.5η ≥ 1/48, which is false. ∎

From now on ε = 1/40000 and λ = 1/1000.

**Lemma 3.** Let R be a nonempty down-set of density r ≤ 2/3 + ε with I(R) < (1+λ)r. Then some direction j satisfies 1 − r − t_j < 0.052.

*Proof.* Let t be the largest boundary, p = 1−r−t and h = r−t = 2r−1+p. Suppose p ≥ 0.052. By (F4), 5 + 16t ≥ 24(1−r)/(1+λ) ≥ 24(1−r)(1−λ), so

  p ≤ 5/16 − (1−r)/2 + 1.5λ(1−r).  (2)

By (F2), τ(p) + τ(h) < 2(1+λ)r − 2t = 2h + 2λr. So g := τ(p) + τ(h) − 2h < 2λr < 0.0014. We show g > 0.0014 in all cases. By (2), 0.052 ≤ p < 0.15.

*Case h ≤ 1/3.* Then τ(h) ≥ 2h and g ≥ τ(p) ≥ 2p > 0.1.

*Case h > 1/3.* Then 2r − 1 > 1/3 − 0.15, so 1 − r < 0.41 and (2) gives p ≤ 7/48 + 0.00064. Also h ≤ 1/3 + 2ε + p < 1/2.

- If p ≤ 1/12, then g ≥ 4p + 1 − 3h ≥ p − 6ε > 0.05.
- If p > 1/12 and h ≤ 11/24, then g ≥ p + 1/4 + 5/8 − 2h. For p ≤ 1/8 this is at least 5/24 − p − 4ε > 0.08. For p > 1/8 it is at least 1/8 + 7/8 − 11/12 = 1/12.
- If h > 11/24, then p > 1/8 − 2ε. Put z = 2 − 4h. Then z < 1/6 and z ≥ 2/3 − 4p − 8ε ≥ 1/12 − 0.0028. By (F3), τ(z) ≥ min(4z, z+1/4) ≥ z + 1/4 − 0.0084. So τ(h) ≥ 1/2 + ¼(z + 1/4) − 0.0021 = 17/16 − h − 0.0021, and

  g ≥ p + 1/4 + 17/16 − 0.0021 − 3h ≥ 5/16 − 2p − 6ε − 0.0021 > 0.016. ∎

## 3. Proof of Theorem B

Assume c_i ≥ 1/3 − ε for all i ∈ Y. Call b ∈ Y *slack* if I(R) ≥ (1+λ)r for every down-set R ⊆ 2^(Y∖b) with R ∩ L_b = ∅, where r is the density of R. Let G be the set of slack elements, and put x_i = 1+λ for i ∈ G and x_i = 1 otherwise. We verify the condition in (F1).

If i ∈ G, then Σ_j x_j|∂_jQ| ≥ Σ_j|∂_jQ| ≥ (1+λ)|Q|, as required. Let i ∉ G, let Q ⊆ 2^(Y∖i) be a nonempty down-set disjoint from L_i, and use q, t_j, I for Q. If I ≥ q there is nothing to prove. So let

  I < q.

Since τ(y) ≥ y on [0,2/3], we have q > 2/3. Since Q ∩ L_i = ∅, q ≤ 1 − c_i ≤ 2/3 + ε. And 1 − q ∈ [1/3 − ε, 1/3), so I ≥ τ(1−q) ≥ 2(1−q), which gives

  q − I ≤ 3q − 2 ≤ 3ε.  (3)

**Step 1: two directions a and b.** Lemma 2 with η = ε gives a ∈ Y∖i with p := 1 − q − t_a ≤ 14ε. Let Q₁ be the down-set {Z ⊆ Y∖{i,a} : Z ∪ a ∈ Q}. Its density is h = q − t_a = 2q − 1 + p, so 1/3 < h ≤ 1/3 + 16ε. If I₀, I₁ are the total boundaries of the two halves of Q in direction a, then t_a + ½(I₀+I₁) = I < q, so I₁ < 2h ≤ 2/3 + 32ε.

The dual Q₁* = {(Y∖{i,a})∖Z : Z ∉ Q₁} is a down-set of density 1 − h with the same boundary numbers t_j as Q₁. Lemma 2 with η = 16ε = 1/2500 (at most 1/2000, as required) gives b ∈ Y∖{i,a} such that, with t'_b the boundary number of Q₁ in direction b, h − t'_b ≤ 224ε. Consequently t_b ≥ ½t'_b ≥ 1/6 − 112ε, and t_a = 1 − q − p ≥ 1/3 − 15ε.

**Step 2: what this says about K.** All probabilities below refer to the random set X. The complement of Q ∪ L_i has density 1 − q − c_i ≤ ε.

(α) P(i ∈ M(X), a ∉ X | i ∈ X) ≤ 7ε, because Q has density 1 − p in the half {a ∉ Z} and is disjoint from L_i.

(β) P(i ∉ M(X) | i,a,b ∈ X) ≤ 224ε + 4ε = 228ε, because Q₁ has density h − t'_b on {b ∈ Z}.

(γ) P(i ∈ M(X) | i,a ∈ X, b ∉ X) ≤ 1/3 + 224ε, because Q₁ has density h + t'_b ≥ 2h − 224ε on {b ∉ Z}.

**Step 3: a or b is slack.** Suppose neither is.

*The element a.* Since a is not slack, there is a down-set R ⊆ 2^(Y∖a) disjoint from L_a with I(R) < (1+λ)r, and r ≤ 1 − c_a ≤ 2/3 + ε. By Lemma 3 there is a' ∈ Y∖a such that R has density more than 1 − 0.052 in {a' ∉ Z}. Hence

  P(a ∈ M(X), a' ∉ X | a ∈ X) ≤ 0.026.  (4)

We claim a' = i. If i ∈ M(X), a ∈ X and a ∉ M(X), then no member of K inside X contains a, so i ∈ M(X∖a). The map X ↦ X∖a preserves measure between the two halves, so by (α)

  P(i ∈ M(X), a ∈ X, a ∉ M(X) | i ∈ X) ≤ 7ε.  (5)

By (α), P(i ∈ M(X), a ∈ X | i ∈ X) ≥ 1/3 − 8ε, so P(i ∈ M(X) | i,a ∈ X) ≥ 2/3 − 16ε. If a' ≠ i, then the conditional probability of i ∈ M(X) given i,a ∈ X and a' ∉ X is at least 2(2/3 − 16ε) − 1 = 1/3 − 32ε. With (5) we get P(a ∈ M(X), a' ∉ X) ≥ (1/8)(1/3 − 32ε) − 3.5ε > 0.04. By (4) it is at most 0.013. So a' = i.

*The element b.* In the same way there is b' ∈ Y∖b with

  P(b ∈ M(X), b' ∉ X | b ∈ X) ≤ 0.026.  (6)

We claim b' ∈ {i,a}. Suppose i,a,b ∈ X, i ∈ M(X) and i ∉ M(X∖b). Then a member of K inside X that contains i must contain b, so b ∈ M(X). By (β) and (γ),

  P(b ∈ M(X) | i,a,b ∈ X) ≥ 1 − 228ε − (1/3 + 224ε) = 2/3 − 452ε > 0.655.

If b' ∉ {i,a}, then P(b ∈ M(X), b' ∉ X | i,a,b ∈ X) > 0.655 − 1/2 = 0.155, hence P(b ∈ M(X), b' ∉ X | b ∈ X) > 0.038, contrary to (6).

*Contradiction.* Let {b',b''} = {i,a}. If b ∈ M(X), b' ∈ X and b' ∉ M(X), then b ∈ M(X∖b'). As in (5), the conditional probability of this event given b ∈ X is at most P(b ∈ M(X), b' ∉ X | b ∈ X). So by (6)

  P(b ∈ M(X), b' ∉ M(X) | b ∈ X) ≤ 0.052.

Next, P(b' ∈ M(X), b'' ∉ X | b ∈ X) ≤ 2P(b' ∈ M(X), b'' ∉ X). For b' = a, b'' = i this is at most 0.026 by (4). For b' = i, b'' = a it is at most 7ε by (α). In the remaining case i, a ∈ X, which has probability 1/4 given b ∈ X. Altogether

  c_b ≤ 0.052 + 0.026 + 0.25 = 0.328 < 1/3 − ε,

a contradiction. So a ∈ G or b ∈ G.

**Step 4: the inequality.** By Step 3 and the bounds for t_a and t_b in Step 1,

  Σ_j x_jt_j ≥ I + λ(1/6 − 112ε) ≥ q − 3ε + λ(1/6 − 112ε) > q,

since 3ε = 0.000075 and λ(1/6 − 112ε) > 0.00016. As x_i = 1, this is the condition in (F1). So K is Frankl-complete on Y. ∎

*Remark.* The constant 1/40000 is not optimised. Step 3 is where unequal weights are needed. A tight element i forces a near-twin a and a third element b, and the third element, or the twin, can carry more weight.

## 4. Open questions

1. Determine θ. We know 0.303 ≤ θ ≤ 1/3 − 1/40000.
2. Question 11.3 of [B]: if K is union-closed and every element of Y lies in more than ¼·2^(|Y|−1) members of K, is K Frankl-complete on Y? Theorem A does not answer this, since in the grids few sets are members of K.
3. Is the lower bound for θ improved by systems that are not linear?

## 5. Sources, credits and what was checked

- X. Bai, *The union-closed sets conjecture for dense families*, preprint, 22 December 2026, doi 10.5281/zenodo.25519906: (F1), (F2) in this form, (F3), (F4), the 1/3 criterion and the remark that prompted this note. (F1) is used from there without reproducing its proof. The edge-isoperimetric theorem is Harper's.
- C. D. Long, *Frankl-completeness of linear set systems*, Hexagon 2612.01186.
- B. Poonen, *Union-closed families*, J. Combin. Theory Ser. A 59 (1992): the module criterion and the construction of 𝓕 in Proposition 1.
- Literature check on 25 December 2026: Hexagon searches for "union-closed", "Frankl" and "Frankl-complete", a web search, and the Frankl packages in this repository. No earlier version of Theorem A or B was found. The search was not exhaustive.
- All arguments are by hand. No computation or proof assistant was used. The proofs have not been independently audited.
