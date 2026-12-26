# Positive density and families containing a top subcube: proofs

Families are finite, on the ground set V with |V| = n, and m = |𝓕|. A family is *union-closed* if A∪B ∈ 𝓕 for A, B ∈ 𝓕. An element is *abundant* if it lies in at least m/2 members. A *counterexample* is a union-closed family with a nonempty member and no abundant element. Adjoining ∅ to a counterexample gives a counterexample, since degrees do not change and m does not decrease. The density of 𝓕 is m/2ⁿ. For A ⊆ V write ↑A for the family of all subsets of V containing A.

## 1. The dense regime is the whole conjecture

**Credit.** The family 𝓗 in Theorem 1 and its use to reduce the conjecture to families of density at least ε, for each ε > 0 and all n ≥ n₀(ε), are in Section 11.1 of X. Bai, *The union-closed sets conjecture for dense families* (preprint, 22 December 2026, DOI 10.5281/zenodo.25519906). Bai has priority for them. The remarks on supersets of V₀ and on separation, part (3) of Corollary 2 and Corollary 3 are not stated there.

**Theorem 1.** Let 𝓖 be a counterexample on a ground set V₀ of n₀ points, with ∅ ∈ 𝓖 and |𝓖| = M. For every N ≥ 0 and every set W of N new points, the family

  𝓗 = {∅} ∪ {S ∪ T : S ∈ 𝓖, S ≠ ∅, T ⊆ W}

is a counterexample on n₀ + N points. It satisfies (|𝓗| − 1)/2^(n₀+N) = (M − 1)/2^(n₀), and it contains every superset of V₀ in V₀ ∪ W. If 𝓖 is separating, so is 𝓗.

*Proof.* The union of two nonempty members S∪T and S'∪T' is (S∪S')∪(T∪T'), and S∪S' is a nonempty member of 𝓖. So 𝓗 is union-closed. Its size is (M−1)2^N + 1. We may take V₀ = ⋃𝓖, so V₀ ∈ 𝓖 and ↑V₀ ⊆ 𝓗.

A new point lies in (M−1)2^(N−1) members, and twice this is |𝓗| − 1. An old point of degree d in 𝓖 has degree d·2^N in 𝓗. Since 2d < M and these are integers, 2d ≤ M − 1, so 2d·2^N ≤ (M−1)2^N = |𝓗| − 1. No point is abundant.

Two old points are separated as in 𝓖. Two new points are separated by V₀∪T for suitable T. A new point t and an old point are separated by S and S∪{t}, for any S ≠ ∅ in 𝓖. ∎

**Corollary 2.** The following are equivalent.

1. Frankl's conjecture.
2. For one (equivalently, every) sequence ε_n > 0 with ε_n → 0, every union-closed family on n points with a nonempty member and at least ε_n 2ⁿ members has an abundant element, for all sufficiently large n.
3. For every s, every union-closed family which contains all supersets of some s-point set (s ≥ 1) has an abundant element.

*Proof.* (1) implies the others. If Frankl's conjecture fails, take 𝓖 as in Theorem 1. The families 𝓗 have density above (M−1)/2^(n₀), a positive constant, for every n ≥ n₀. This contradicts (2) for any sequence tending to zero. They contain all supersets of the n₀-point set V₀, which contradicts (3). ∎

**Corollary 3 (one ground size controls the smaller ones).** Fix s ≤ n. If every union-closed family on n points which contains ∅ and all supersets of some s-point set has an abundant element, then Frankl's conjecture holds for all families on at most s points.

*Proof.* A counterexample whose union has n₀ ≤ s points gives, with N = n − n₀, a counterexample on n points containing all supersets of an n₀-point set, hence all supersets of any s-point set containing it. ∎

So if there is any counterexample, then counterexamples of one fixed positive density exist on every sufficiently large ground set. Their density is not an effect of small n.

**What happens at bounded codimension.** Put k = n − log₂ m. Reimer's theorem says the average member of a union-closed family has at least ½ log₂ m elements. Writing p_i for the frequency of i, this reads

  Σ_i (1/2 − p_i) ≤ k/2.  (1)

So the maximum frequency is at least 1/2 − k/(2n), and at most k/(2ζ) points have frequency below 1/2 − ζ if no point is abundant. In particular, for each fixed k and ζ > 0, the counterexamples of codimension at most k with all frequencies at most 1/2 − ζ live on at most k/(2ζ) points. The families of Theorem 1 have constant codimension, and their new points have frequency just below 1/2, by 1/(2|𝓗|). Thus at bounded codimension the conjecture always holds asymptotically, and all of its difficulty is in the strict inequality.

## 2. Families containing all supersets of three points

**Theorem 4.** Let 𝓕 be a union-closed family on V containing every superset of some nonempty set A with |A| ≤ 3. Then 𝓕 has an abundant element.

Such families can have density as small as about 1/8.

**Set-up.** We may assume ∅ ∈ 𝓕 and |A| = 3; the easy cases |A| ≤ 2 are at the end of this section. Write A = {x,y,z}, W = V∖A, w = |W|. For B ⊆ A let 𝓕_B = {T ⊆ W : B∪T ∈ 𝓕}, of density f_B = |𝓕_B|/2^w. Then

  𝓕_B ∨ 𝓕_C ⊆ 𝓕_{B∪C},  𝓕_A = 2^W,

where 𝓚 ∨ 𝓛 = {K∪L}. Put η = 1 − f_∅, a_x = f_{x} and u_xy = f_{xy}, and similarly for the other indices.

**Step 1: consequences of x, y, z being rare.** Suppose none of x, y, z is abundant. Rarity of x reads

  a_x + u_xy + u_xz + 1 < f_∅ + a_y + a_z + u_yz.

Adding the same inequality for y gives 2u_xy + 2 < 2f_∅ + 2a_z. So, with all permutations,

  a_z > η + u_xy.  (2)

By Daykin's inequality |𝓚∨𝓛|·|𝓚∧𝓛| ≥ |𝓚||𝓛|, where 𝓚∧𝓛 = {K∩L}, we have u_xy ≥ a_x a_y. By (2) all a's are positive, so all the u's are positive. Let p and q be the least and the greatest of the three a's, at different indices, and r the third. By (2), p > η + qr ≥ η + qp, so

  η < p(1−q).  (3)

Hence η < 1/4, every a satisfies η < a < 1 − η, and every pair a ≤ b of the three satisfies η < a(1−b). By (2), also u < 1 − η for each u.

If W = ∅, all densities are 0 or 1. Then η = 0, all a's equal 1, and u ≥ 1 contradicts (2). So assume W ≠ ∅.

**Step 2: a surplus bound for each fibre.** For 𝓚 ⊆ 2^W put σ(𝓚) = 2^(−w) Σ_{j∈W} (2 deg_𝓚(j) − |𝓚|). This is the number of pairs (S,j) with S ∈ 𝓚, j ∈ S, S∖j ∉ 𝓚, minus the number with S ∈ 𝓚, j ∉ S, S∪j ∉ 𝓚, all over 2^w, because the edges of the cube inside 𝓚 cancel.

Let 𝓚 = 𝓕_B be nonempty. If Q = S∪j ∉ 𝓚 with S ∈ 𝓚, then j is determined by Q: from Q = S∪j = S'∪j' with j ≠ j' we would get Q = S∪S' ∈ 𝓚. Also Q ∉ 𝓕_∅, since otherwise Q = S∪Q ∈ 𝓕_B ∨ 𝓕_∅ ⊆ 𝓕_B. So there are at most η2^w missing upward edges. (That each missing set has at most one such predecessor is the starting point of Karpas's work on upper shadows.) Let τ(t)2^w be a lower bound for the number of edges leaving a set of t2^w points of the cube 2^W. Then

  σ(𝓕_B) ≥ τ(f_B) − 2η.  (4)

**Step 3: the isoperimetric function.** By the edge-isoperimetric theorem (Harper, Lindsey, Bernstein, Hart) initial segments of the binary order are optimal, and we may take τ = Φ/2 with

  Φ(t) = 2Σ_{j≥0} 2^(−j) dist(2^j t, ℤ).

It satisfies Φ(t) = Φ(1−t) and Φ(t) = 2t + ½Φ(2t) for t ≤ 1/2. We use:

* (a) τ(t) ≥ t log₂(1/t).
* (b) τ(t) ≥ 1 − t on [1/3, 1/2].
* (c) τ(t) ≥ 2t on [0, 1/3].
* (d) τ(t) ≥ 3t on [0, 1/6], and τ(t) ≥ 1/2 on [1/6, 5/6].
* (e) τ(t) ≥ 4t on [0, 1/12], and τ(t) ≥ t + 1/4 on [1/12, 1/6].

(a) is the usual form of the edge-isoperimetric inequality. For (b) let G(t) = 2t + Φ(t). For t ≥ 1/2 the first term of the series gives G(t) ≥ 2. For 1/3 ≤ t ≤ 1/2 two uses of the recursion give G(t) − 2 = (G(4t−1) − 2)/4, and 4t−1 ∈ [1/3, 1]. Iterating, either the argument reaches [1/2, 1] or G(t) − 2 is zero, by boundedness. So Φ(t) ≥ 2 − 2t. For (c), when t ≤ 1/4 use the first two terms of the series; when 1/4 ≤ t ≤ 1/3 we have Φ(2t) = Φ(1−2t) ≥ 4t by (b), so Φ(t) ≥ 4t. For (d), t ≤ 1/6 gives Φ(t) ≥ 2t + ½·8t = 6t; on [1/6,1/4], Φ(t) ≥ 2t + ½(2−4t) = 1; on [1/4,1/3] and [1/3,1/2] use (c) and (b); then symmetry. For (e) apply the recursion to (d). (Facts (b)–(d) are in Long's paper on density 17/48.)

From (c), (d) and symmetry, τ(t) ≥ 2 min(t, 1−t, 1/4). Hence, since η < 1/4,

  τ(t) ≥ 2η whenever η ≤ t ≤ 1 − η.  (5)

**Step 4: summation.** The full fibre 𝓕_A has σ = 0. By symmetry of τ and (5) at t = η, σ(𝓕_∅) ≥ τ(η) − 2η ≥ 0. For the other six fibres, distributing each singleton term over its two pairs,

  Σ_B σ(𝓕_B) ≥ Σ_{pairs} [ ½τ(a) + ½τ(b) + τ(u) − 4η ],  (6)

where a ≤ b are the two singleton densities of the pair and u ≥ ab is its pair density. We show each bracket is nonnegative.

If u ≥ η, then each of a, b, u lies in [η, 1−η] and (5) suffices. So let u < η < 1/4. If u ≥ 1/6, then τ(u) ≥ 1/2 ≥ 2η by (d), and (5) handles a, b. So let u < 1/6; in particular ab < 1/6. By (3) it is enough to prove

  E := ½τ(a) + ½τ(b) + τ(u) ≥ 4a(1−b).  (7)

By (d), τ(u) ≥ 3u ≥ 3ab. If ab ≤ 1/12 then τ(u) ≥ 4ab by (e) (for u > 1/12, τ(u) ≥ 1/3 ≥ 4ab). If ab ≥ 1/12 then τ(u) ≥ ab + 1/4.

*Case b > 1/2.* Here a < 1/3, so τ(a) ≥ 2a and E − 4a(1−b) ≥ a + 3ab − 4a + 4ab = a(7b − 3) > 0.

*Case 1/4 ≤ b ≤ 1/2, a ≤ 1/6.* Here τ(a) ≥ 3a and τ(b) ≥ 1/2, so E − 4a(1−b) ≥ 1/4 − (5/2)a + 7ab ≥ 1/4 − (3/4)a > 0.

*Case 1/4 ≤ b ≤ 1/2, a ≥ 1/6, ab ≤ 1/12.* Here τ(a), τ(b) ≥ 1/2, so E − 4a(1−b) ≥ 1/2 − 4a(1−2b) ≥ 1/2 − 4b(1−2b) ≥ 0, since b(1−2b) ≤ 1/8.

*Case 1/4 ≤ b ≤ 1/2, a ≥ 1/6, ab ≥ 1/12.* Let λ(t) = max(1/2, min(2t, 1−t)), a lower bound for τ on [1/6, 1/2] by (b)–(d). Then E − 4a(1−b) ≥ ½λ(a) + ½λ(b) + 1/4 + 5ab − 4a. The slope of λ is at most 2, so the right side has slope at most 1 + 5b − 4 < 0 in a, and it is at least its value at a = b, namely λ(b) + 1/4 + 5b² − 4b. For b ≤ 1/3 this is 1/4 − 2b + 5b², which has negative discriminant and is positive. For b ≥ 1/3 it is 5/4 − 5b + 5b² = 5(b − 1/2)² ≥ 0. (Lowering a to b's value is only a comparison for the displayed polynomial expression, so the constraint ab ≥ 1/12 is not needed there.)

*Case b < 1/4.* Use (a), with α = log₂(1/a) ≥ β = log₂(1/b). The function t log₂(1/t) increases on [0, 1/e] and ab ≤ u < 1/4, so τ(u) ≥ ab(α+β). With bβ ≥ aβ,

  E ≥ ½aα + ½bβ + ab(α+β) ≥ a(½ + b)(α + β) ≥ aβ(1 + 2b).

So (7) follows from ψ(b) := (1+2b) log₂(1/b) − 4 + 4b ≥ 0 on (0, 1/4]. Now ψ''(b) = (1−2b)/(b² ln 2) > 0, ψ(1/4) = 0 and ψ'(1/4) = 8 − 6/ln 2 < 0. A convex function with negative derivative at the right endpoint decreases up to it, so ψ ≥ 0.

**Conclusion.** By (6), Σ_{j∈W} (2 deg_𝓕(j) − m) = 2^w Σ_B σ(𝓕_B) ≥ 0. Since W ≠ ∅, some j ∈ W is abundant. So one of x, y, z or a point of W is abundant. ∎

**The case |A| ≤ 2 directly.** For A = {x}, x lies in at least 2^(n−1) members, and T ↦ T∪x injects the others into them. For A = {x,y}, if x and y are both rare, adding the two inequalities gives 2f_{xy} < 2f_∅ with f_{xy} = 1, which is impossible.

**A shorter route through a recent preprint.** Bai's local theorem (Theorem 1.3 of the preprint cited in Section 1) says: if a union-closed family contains more than ¼·2^|Y| subsets of Y, one of them nonempty, then some element of Y is abundant. In Step 1 we get f_∅ > 3/4, so the local theorem with Y = W finishes the proof at once. We have not checked the proof of that theorem; the proof above does not use it. The constants differ in kind: we need the conclusion only when three quarters of the subsets of W are present, and we use the relations (2) between the fibres.

## 3. Remarks

* By Corollary 2, Theorem 4 for all sizes |A| = s is Frankl's conjecture. By Corollary 3, a proof for a given s includes Frankl's conjecture for all ground sets of at most s points. So the value of s for which this can be done by a uniform argument is a measure of progress, starting from s = 3 here.
* The first open case of this kind is s = 4 (as far as we know). If Frankl's conjecture is false, then for large s the points of W can all be rare, by Theorem 1. So for large s an argument must use the points of A in more than the pairwise way of (2).
* Theorem 1 does not address thresholds below 1/2. By (1), families of bounded codimension have maximum frequency at least 1/2 − O(1/n), whatever the true constant is.
