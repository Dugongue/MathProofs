# A boundary term in Reimer's theorem, influential elements, and symmetric families: proofs

Families are finite. 𝓕 is a nonempty union-closed family of subsets of V, |V| = n, |𝓕| = m. Its density is d = m/2ⁿ, and k = log₂(1/d) = log₂(2ⁿ/m). For S ∈ 𝓕 put

* U(S) = {j ∈ V∖S : S∪j ∉ 𝓕} and D(S) = {i ∈ S : S∖i ∉ 𝓕},
* U = Σ_S |U(S)|, D = Σ_S |D(S)|, D̄ = D/m.

So D+U is the number of edges of the cube 2^V with exactly one end in 𝓕. With deg(i) the number of members containing i,

  Σ_i (2deg(i) − m) = Σ_{S∈𝓕} (2|S| − n) = D − U,  (1)

because the edges inside 𝓕 cancel. Reimer's theorem (average member size at least ½log₂ m) is the inequality U − D ≤ mk. The edge-isoperimetric inequality (Harper, Bernstein, Lindsey, Hart) gives D + U ≥ mk.

## 1. The inequality

**Theorem 1.** For every nonempty union-closed 𝓕,

  U − (1 − ½log₂3)·D ≤ m·log₂(2ⁿ/m),

where 1 − ½log₂3 = ½log₂(4/3) = 0.2075… . Equivalently,

  (1/m) Σ_{S∈𝓕} |S| ≥ ½log₂ m + ¼log₂3 · D̄.

*Proof.* For X ⊆ V let M(X) be the union of all members contained in X, if there are any. It is then the largest member inside X. For S ∈ 𝓕 let 𝓓_S be the family of all J ⊆ U(S) with M(S∪J) = S. The sets S∪J with J ∈ 𝓓_S, for different S, are different subsets of V. So

  Σ_{S∈𝓕} |𝓓_S| ≤ 2ⁿ.  (2)

*The hypergraph of S.* Let H_S be the family of the minimal nonempty sets e ⊆ U(S) with S∪e ∈ 𝓕. All e ∈ H_S have |e| ≥ 2, by the definition of U(S). A set J ⊆ U(S) is in 𝓓_S if and only if it contains no e ∈ H_S: a member contained in S∪J and not in S gives, after union with S, a member S∪J' with ∅ ≠ J' ⊆ J.

*Counting the hyperedges.* We claim

  Σ_{S∈𝓕} Σ_{e∈H_S} |e| ≤ D.  (3)

Fix T ∈ 𝓕 and consider all sets e with S = T∖e ∈ 𝓕 and e ∈ H_S (here e ⊆ T).

* Each i ∈ e lies in D(T). Indeed T∖i = S∪(e∖i), where e∖i is a nonempty proper subset of e. By minimality T∖i ∉ 𝓕.
* Two different such sets e, e' are disjoint. Suppose e∩e' ≠ ∅. By symmetry we may assume e ⊄ e'. Then e∖e' is a nonempty proper subset of e, so (T∖e)∪(e∖e') ∉ 𝓕 by minimality of e. But this set is T∖(e∩e') = (T∖e)∪(T∖e'), a union of two members. This is a contradiction.

So the sizes |e| for a fixed T add up to at most |D(T)|. Summing over T gives (3), since a pair (S,e) determines T = S∪e.

*Lower bound for |𝓓_S|.* Let J be a uniformly random subset of U(S). The events "e ⊄ J" are decreasing, so by Harris's inequality

  |𝓓_S| = 2^{|U(S)|}·P(no e ∈ H_S lies in J) ≥ 2^{|U(S)|} Π_{e∈H_S} (1 − 2^{−|e|}).

For a ≥ 2 we have −log₂(1−2^{−a}) ≤ log₂(4/3) ≤ (a/2)log₂(4/3). Hence, with λ = ½log₂(4/3),

  log₂|𝓓_S| ≥ |U(S)| − λ Σ_{e∈H_S}|e|.

*Conclusion.* Sum over S and use (3) on the left, and Jensen's inequality with (2) on the right:

  U − λD ≤ Σ_S log₂|𝓓_S| ≤ m·log₂(2ⁿ/m).

The second form follows from (1): Σ(2|S| − n) = D − U ≥ (1−λ)D − mk, and 1 − λ = ½log₂3. ∎

This contains a proof of Reimer's inequality, without rising operators.

**Corollary 2 (local form).** Let Y ⊆ V be nonempty. Let S be a uniformly random member, let H(S∩Y | S∖Y) be the conditional entropy in bits, and let D̄_Y be the mean of |D(S)∩Y|. Then

  Σ_{i∈Y} P(i∈S) ≥ ½H(S∩Y | S∖Y) + ¼log₂3 · D̄_Y.

*Proof.* For C ⊆ V∖Y let 𝓕_C = {A ⊆ Y : A∪C ∈ 𝓕} and m_C = |𝓕_C|. Each nonempty 𝓕_C is union-closed. Theorem 1 in 2^Y gives Σ_{A∈𝓕_C}|A| ≥ ½m_C log₂ m_C + ¼log₂3 · D(𝓕_C). Sum over C and divide by m. Here Σ_C (m_C/m)log₂ m_C is the conditional entropy, and D(𝓕_C) counts pairs (S,i) with S∖Y = C, i ∈ D(S)∩Y. ∎

**Relation to a conjecture of Karpas.** Karpas (arXiv:1708.01434, Conjecture 6.1) conjectured a bound for the positive influence of a simply rooted function with small mean. In the present notation it reads: if m ≤ 2^{n−κ} with κ ≥ 1 an integer, then U ≤ κ2^{n−κ}. This would follow, for κ ≥ 2, from

  U ≤ m·log₂(2ⁿ/m) for all union-closed 𝓕,  (4)

since d·log₂(1/d) increases for d ≤ 1/4; the case κ = 1 is Karpas's theorem U ≤ 2^{n−1}. Theorem 1 is (4) with the additional term 0.2075·D. Some facts about (4):

* It holds when m ≥ 2^{n−1}. A missing set X has at most one member S with X = S∪j (Karpas; two would have union X). So U ≤ 2ⁿ − m, and 1 − d ≤ d·log₂(1/d) for ½ ≤ d ≤ 1.
* There is equality for {A : A∩K = ∅} and for the family of all unions of the blocks of a partition into pairs. In the first case D = 0, in the second D = U.

We do not know whether (4) holds in general. If the average member size is below n/2, so that D < U, then Theorem 1 gives (4) with the factor 2/log₂3 = 1.262.

## 2. Families with average member size below n/2

By averaging, a counterexample to Frankl's conjecture satisfies Σ_S|S| < mn/2, that is, D < U. Let f be the indicator function of 𝓕 on 2^V, X a uniformly random subset of V, and

  I_j = P( f(X) ≠ f(X△j) ), I = Σ_j I_j = 2(D+U)/2ⁿ.

Here I_j is the influence of j.

**Theorem 3.** Let 𝓕 be union-closed with average member size less than n/2. Then 0 < d < 1 and:

(a) mk ≤ D + U < (4/log₂3)·mk = 2.5237…·mk. In particular I < (8/log₂3)·dk.

(b) Put κ = 2k/((log₂3)(1−d)). Some j has

  I_j > d^{8/(1−d)} / (4κ²).

(c) For every ε > 0 there is c_ε > 0, not depending on n or 𝓕, such that some j has I_j ≥ c_ε·d^{4/ln3 + ε}, provided d ≤ ½. Here 4/ln3 = 3.6409… .

*Proof.* If d = 1 the average is n/2. (a) From D < U and Theorem 1, ½log₂3·U < mk, so D+U < 2U < 4mk/log₂3. The lower bound is the edge-isoperimetric inequality.

(b), (c) Write f = Σ_A f̂(A)χ_A in the Walsh basis. For D_jf(x) = ½(f(x) − f(x△j)) = Σ_{A∋j} f̂(A)χ_A(x), the function |D_jf| is ½ with probability I_j and 0 otherwise. So Σ_A|A|f̂(A)² = I/4, and Σ_{A≠∅} f̂(A)² = d(1−d).

Let ℓ ≥ 1 be an integer. The terms with |A| > ℓ contribute at most I/(4(ℓ+1)). For 0 < ρ < 1 let T_ρ be the noise operator, T_ρχ_A = ρ^{|A|}χ_A. By the hypercontractive inequality of Bonami, ‖T_ρg‖₂ ≤ ‖g‖_{1+ρ²}. Put s = (1−ρ²)/(1+ρ²), so 2/(1+ρ²) = 1+s, and let δ = max_j I_j. Then

  Σ_{1≤|A|≤ℓ} f̂(A)² ≤ Σ_j Σ_{A∋j, |A|≤ℓ} f̂(A)² ≤ ρ^{−2ℓ} Σ_j ‖T_ρD_jf‖₂² ≤ ρ^{−2ℓ} Σ_j ¼I_j^{1+s} ≤ ¼ρ^{−2ℓ}δ^s I.

Now use I/4 < 2dk/log₂3 = κd(1−d) and divide by d(1−d):

  1 < κ·( 1/(ℓ+1) + ρ^{−2ℓ}δ^s ).  (5)

For (b) take ρ² = 1/3, s = ½, ℓ = ⌊2κ⌋. We have ℓ ≥ 1, since k ≥ (1−d)/ln2 gives κ ≥ 2/ln3 > 1. As ℓ+1 > 2κ, (5) gives κ3^{2κ}δ^{1/2} > ½, so δ > 3^{−4κ}/(4κ²). Finally 3^{−4κ} = 2^{−8k/(1−d)} = d^{8/(1−d)}.

For (c) fix ρ < 1 and η > 0 and take ℓ = ⌊(1+η)κ⌋ ≥ 1. Then (5) gives

  δ^s > η/((1+η)κ) · ρ^{2(1+η)κ}.

Let d → 0. Then κ = (1+o(1))·2k/log₂3, and the right side to the power 1/s is d to the exponent

  (1+o(1))(1+η)·(4/log₂3)·log₂(1/ρ)/s.

With ρ = e^{−t} we have s = tanh t, and log₂(1/ρ)/s = t/(ln2·tanh t) → 1/ln2 as t → 0. So for suitable t and η the exponent is at most 4/ln3 + ε for all small d. For d in a fixed interval [d₀, ½], (b) gives a positive lower bound. ∎

**Corollary 4 (approximation by juntas).** There is an absolute constant C such that the following holds. Let 𝓕 be as in Theorem 3 and 0 < η < 1. There is a family 𝓖 ⊆ 2^V, for which membership of X depends only on X∩J for a set J of at most d^{−C/η} points, with |𝓕△𝓖| ≤ η|𝓕|.

*Proof.* Friedgut's theorem gives 𝓖 with |𝓕△𝓖| ≤ ε2ⁿ and |J| ≤ 2^{C₀I/ε}. Take ε = ηd and use I < (8/log₂3)dk and 2^k = 1/d. ∎

So at a fixed density the number of points that matter is bounded independently of n, up to a small proportion of the members. The conjecture itself needs an exact inequality, so this does not make the fixed-density case a finite problem.

## 3. Symmetric families

**Theorem 5.** Let 𝓕 be union-closed and invariant under a group Γ of permutations of V all of whose orbits have at least N points. If d < 1 and

  N ≥ (32/log₂3)·κ²·k·d^{1 − 8/(1−d)}, κ = 2k/((log₂3)(1−d)),

then the average member size is at least n/2. In particular some element lies in at least half of the members.

*Proof.* Suppose the average is below n/2. The influence is constant on each orbit, so I_j ≤ I/N < (8/log₂3)dk/N for every j, by Theorem 3(a). Theorem 3(b) gives j with I_j > d^{8/(1−d)}/(4κ²). Together, N < (32/log₂3)κ²k·d^{1−8/(1−d)}. ∎

**Theorem 6.** Let 0 < γ < γ₀ = ln3/(4 − ln3) = 0.3786… . There is N₀(γ) such that the following holds for N ≥ N₀(γ). If 𝓕 is union-closed on n points, invariant under a permutation group all of whose orbits have at least N points, and m ≥ N^{−γ}2ⁿ, then the average member size is at least n/2, and some element lies in at least half of the members.

If the group is transitive (N = n), this applies for m ≥ n^{−γ}2ⁿ and n ≥ N₀(γ), and then **every** element lies in at least half of the members.

*Proof.* If d = 1 the average is n/2. Let d < 1 and suppose the average is below n/2. As before I_j < (8/log₂3)dk/N for all j.

If d ≥ ½, then k = log₂(1/d) ≤ 2(1−d), because log₂(1/d) is convex and equality holds at d = ½ and d = 1. So κ ≤ 4/log₂3 and d^{8/(1−d)} = 2^{−8k/(1−d)} ≥ 2^{−16}. Theorem 3(b) bounds max I_j below by a positive constant, while dk ≤ ½·2 bounds it above by a constant over N. So N is bounded.

If d ≤ ½, choose ε > 0 with γ(4/ln3 − 1 + ε) < 1, which is possible because 4/ln3 − 1 = 1/γ₀. By Theorem 3(c), c_ε d^{4/ln3+ε} < (8/log₂3)dk/N. With d ≥ N^{−γ} and k ≤ γlog₂N,

  N < (8/(c_ε log₂3))·k·d^{−(4/ln3 − 1 + ε)} ≤ C·log₂N·N^{γ(4/ln3−1+ε)}.

The exponent is below 1, so N is bounded. In a transitive family all frequencies are equal, which gives the last statement. ∎

**Remarks.**

1. *Contrast with the general case.* Without symmetry, Frankl's conjecture for all families of positive density, even with n large depending on the density, is the whole conjecture. Indeed a counterexample 𝓖 on V₀ gives {∅} ∪ {S∪T : ∅ ≠ S ∈ 𝓖, T ⊆ W} for every finite W (Bai, section 11.1). Theorem 3(b) is consistent with this: in these families it is the points of V₀ that keep an influence bounded away from 0.
2. *Exact equality.* For the unions of the blocks of a partition into pairs, D = U = mk and the average is exactly n/2. This family is invariant under a transitive group. So 4/log₂3 in Theorem 3(a) cannot be replaced by a number below 2, and the argument, which needs the boundary to exceed a multiple of mk, cannot by itself reach density 2^{−n/2}.
3. *If (4) holds*, the constants 4/log₂3 and 4/ln3 become 2 and 2/ln2, and γ₀ becomes ln2/(2−ln2) = 0.530… .
4. Theorem 6 is asymptotic and N₀(γ) is not computed. Theorem 5 is explicit but numerically weak: for d = ¼ it needs N of order 10⁸ or more.

## 4. Credits

The average size theorem is due to D. Reimer (2003). E. Rodaro (arXiv:1208.5371) refined it with the boundary of the up-set that Reimer's operators attach to 𝓕; the term here is the lower boundary of 𝓕 itself. Partitions of the cube by the largest member inside a set occur in Rodaro's paper and in the preprint of X. Bai cited in the README. That a missing set has at most one member directly below it is used by I. Karpas, who introduced influences into the subject. We use as black boxes the edge-isoperimetric inequality, Harris's inequality, Bonami's hypercontractive inequality and, in Corollary 4 only, Friedgut's junta theorem. Section 2 follows the standard proof of the theorem of Kahn, Kalai and Linial.
