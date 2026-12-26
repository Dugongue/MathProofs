# Frankl's conjecture under biased weights: proofs

All families are finite families of finite sets. Fix p with 1/2 ≤ p < 1 and put q = 1 − p and θ = p/q ≥ 1. Logarithms are natural. A set A gets the weight θ^|A|, and W(𝓗) = Σ_{A∈𝓗} θ^|A|. For a family 𝓕 and an element i write 𝓕_i for the members containing i, and f_i = W(𝓕_i)/W(𝓕) for the weighted frequency of i.

In the full cube every element has f_i = p. The question is whether every union-closed family with a nonempty member has an element with f_i ≥ p. For p = 1/2 this is Frankl's conjecture. We call the statement **P(p)**.

For a finite set V let μ_V be the product measure on 2^V in which each element is present with probability p. So μ_V(Z) = q^|V| θ^|Z|. For 𝓠 ⊆ 2^V and j ∈ V put

  ∂_j𝓠 = {Z ∈ 𝓠 : j ∉ Z, Z∪j ∉ 𝓠}.

## 0. Two remarks on P(p)

**The range p ≥ 1/2 is the natural one.** For p < 1/2 (θ < 1) and s ≥ 2 the family {∅, S} with |S| = s has all frequencies θ^s/(1+θ^s) < θ/(1+θ) = p on S.

**For p = 1 − 2^(−t), P(p) is a part of Frankl's conjecture.** Replace each element i of the ground set Y by a block of t points. For 𝓕 ⊆ 2^Y let 𝓕^[t] be the family of all X ⊆ Y×[t] whose support {i : X meets block i} is in 𝓕. We call families of this form *t-saturated*. The support of a union is the union of the supports, so 𝓕^[t] is union-closed if 𝓕 is. A set A ∈ 𝓕 is the support of (2^t − 1)^|A| = θ^|A| members, with θ = 2^t − 1 and p = 1 − 2^(−t). A point of block i lies in a fraction 2^(t−1)/(2^t−1) = 1/(2p) of the members whose support contains i. So its frequency in 𝓕^[t] is f_i/(2p), and this is at least 1/2 if and only if f_i ≥ p. The uniform density of 𝓕^[t] in 2^(Y×[t]) is μ_Y(𝓕).

In the same way P(p) implies P(1 − (1−p)^t).

## 1. The edge-boundary criterion for biased weights

This section extends the criterion of X. Bai (Theorem 2.1 of the paper cited in the README) from p = 1/2 to all p ≥ 1/2. The structure of the proof is his. The new points are the weighting in Lemma 1 and the inequality r q^(r−1) ≤ 1 at the end, which is where p ≥ 1/2 is used.

Let 𝓚 ⊆ 2^Y, Y finite and nonempty. For i ∈ Y let L_i ⊆ 2^(Y−i) be the up-set of all Z for which Z∪i contains a member of 𝓚 through i. For x ∈ [0,∞)^Y consider the condition

  (1) Σ_{j∈Y−i} x_j μ(∂_j𝓠) ≥ (q/p) x_i μ(𝓠) for all i ∈ Y and all down-sets 𝓠 ⊆ 2^(Y−i) with 𝓠 ∩ L_i = ∅,

where μ = μ_{Y−i}. Say that 𝓚 is *p-complete on Y* if every finite union-closed 𝓕 ⊇ 𝓚 has an element i ∈ Y with f_i ≥ p. For p = 1/2 this is Frankl-completeness.

**Theorem 1.** (a) Let x satisfy (1), and let 𝓕 ⊇ 𝓚 be finite and union-closed. Give A ∈ 𝓕 the weight w(A) = λ(A∖Y) θ^|A∩Y| with any function λ ≥ 0. Then Σ_{i∈Y} x_i ( w(𝓕_i) − θ w(𝓕∖𝓕_i) ) ≥ 0. In particular, if x ≠ 0, some i ∈ Y has w(𝓕_i) ≥ p·w(𝓕).
(b) 𝓚 is p-complete on Y if and only if (1) has a solution x ≠ 0.

The last sentence of (a) holds since w(𝓕_i) ≥ θ w(𝓕∖𝓕_i) is the same as w(𝓕_i) ≥ p w(𝓕). The weight θ^|A| is the case λ(B) = θ^|B|.

**Lemma 1.** Let V be finite, 𝓓 ⊆ 2^V a down-set, x ∈ [0,∞)^V, c ≥ 0. If Σ_j x_j μ(∂_j𝓠) ≥ c μ(𝓠) for every down-set 𝓠 ⊆ 𝓓, then the same holds for every subfamily 𝓠 ⊆ 𝓓.

*Proof.* Use the unnormalised measure m(Z) = θ^|Z|. Put x(𝓠) = Σ_j x_j m(∂_j𝓠) and G(𝓠) = c m(𝓠) − x(𝓠). Among the subfamilies of 𝓓 maximising G take one, 𝓠, with the most members. Fix k ∈ V and write 𝓠 = [𝓠₀, 𝓠₁], where 𝓠₀ = {Z ∈ 𝓠 : k ∉ Z} and 𝓠₁ = {Z−k : k ∈ Z ∈ 𝓠}. Then

  m(𝓠) = m(𝓠₀) + θ m(𝓠₁), x(𝓠) = x(𝓠₀) + θ x(𝓠₁) + x_k m(𝓠₀∖𝓠₁).

Let 𝓠' = [𝓠₀∪𝓠₁, 𝓠₁] and 𝓠'' = [𝓠₀, 𝓠₀∩𝓠₁]. Both lie in 𝓓. Their last terms equal that of 𝓠, since (𝓠₀∪𝓠₁)∖𝓠₁ = 𝓠₀∖𝓠₁ = 𝓠₀∖(𝓠₀∩𝓠₁). Also

  θ m(𝓠') + m(𝓠'') − (1+θ) m(𝓠) = θ m(𝓠₁∖𝓠₀) − θ m(𝓠₁∖𝓠₀) = 0,
  θ x(𝓠') + x(𝓠'') − (1+θ) x(𝓠) = θ[ x(𝓠₀∪𝓠₁) + x(𝓠₀∩𝓠₁) − x(𝓠₀) − x(𝓠₁) ] ≤ 0.

The last step is submodularity: x is a nonnegative combination of the functions 𝓡 ↦ 1[Z ∈ 𝓡, Z∪l ∉ 𝓡], each of which is submodular. So θG(𝓠') + G(𝓠'') ≥ (1+θ)G(𝓠), and by maximality G(𝓠') = G(𝓠). By the choice of 𝓠, |𝓠'| ≤ |𝓠|, that is, 𝓠₁ ⊆ 𝓠₀. This holds for all k, so 𝓠 is a down-set and max G = G(𝓠) ≤ 0. ∎

**Corollary 2.** Let C ⊆ 2^V be an up-set and suppose that Σ_j x_j μ(∂_j𝓠) ≥ c μ(𝓠) for all down-sets 𝓠 disjoint from C. Then for every increasing v : 2^V → [0,∞)

  c Σ_{Z∉C} θ^|Z| v(Z) ≤ Σ_{Z∉C} Σ_{j∉Z, Z∪j∈C} x_j θ^|Z| v(Z).

*Proof.* v is a nonnegative combination of indicators of up-sets P. For v = 1_P put 𝓠 = P∖C. If Z ∈ 𝓠 and j ∉ Z then Z∪j ∈ P, so Z∪j ∉ 𝓠 if and only if Z∪j ∈ C. Hence the claim for 1_P is the inequality of Lemma 1 for 𝓠, with 𝓓 = 2^V∖C. ∎

**Modules.** Call 𝓗 ⊆ 2^Y a module over 𝓚 if A∪S ∈ 𝓗 for A ∈ 𝓗, S ∈ 𝓚. For 𝓗 ⊆ 2^Y put

  U_i(𝓗) = Σ { θ^|A| : i ∉ A ∈ 𝓗, A∪i ∉ 𝓗 }, D_i(𝓗) = Σ { θ^(|C|−1) : i ∈ C ∈ 𝓗, C−i ∉ 𝓗 }.

Pairs A, A∪i both in 𝓗 contribute θ^(|A|+1) − θ·θ^|A| = 0, so

  (2) W(𝓗_i) − θ W(𝓗∖𝓗_i) = θ ( D_i(𝓗) − U_i(𝓗) ).

A *D-edge* is a pair e = (C, j) with j ∈ C ∈ 𝓗 and C−j ∉ 𝓗. Its weight is θ^|T|, where T = C−j. For union-closed 𝓗, if T contains a member of 𝓗, let M(T) be the largest one and R(e) = T∖M(T), which is nonempty. Otherwise put R(e) = ∅.

**Proposition 3.** Let 𝓗 ⊆ 2^Y be a union-closed module over 𝓚, i ∈ Y, and let (1) hold for this i. Then

  (x_i/θ) U_i(𝓗) ≤ Σ { x_j θ^|T| θ^(−r) p^(r−1) : e = (C,j) a D-edge, i ∈ R(e), r = |R(e)| }.

*Proof.* Here Z denotes a subset of Y−i. Let 𝓗⁰ = {A ∈ 𝓗 : i ∉ A} and 𝓗¹ = {A−i : i ∈ A ∈ 𝓗}. Both are union-closed. For A ∈ 𝓗⁰ we have A∪B ∈ 𝓗¹ for B ∈ 𝓗¹, and A∪(S−i) ∈ 𝓗¹ for i ∈ S ∈ 𝓚. If 𝓗⁰ is empty, U_i = 0. Otherwise let P be the up-set of all Z containing a member of 𝓗⁰, let C* be the union of L_i and the up-set generated by 𝓗¹, and B* = P∖C*. A set Z ∈ P lies in C* if and only if it contains a member of 𝓗¹: if Z ⊇ A ∈ 𝓗⁰ and Z ⊇ S−i with i ∈ S ∈ 𝓚, then Z ⊇ A∪(S−i) ∈ 𝓗¹.

*Partition of B\*.* For Z ∈ P let M₀(Z) be the largest member of 𝓗⁰ inside Z. Let 𝓔 = 𝓗⁰ ∩ B*. For A ∈ 𝓔 let 𝓢_A be the family of all S disjoint from A with A∪S ∈ B* and M₀(A∪S) = A, and n_A = Σ_{S∈𝓢_A} θ^|S|.

- Every Z ∈ B* is A∪S for exactly one A ∈ 𝓔 and S ∈ 𝓢_A, with A = M₀(Z). (A = M₀(Z) contains no member of 𝓗¹ because Z does not.)
- 𝓢_A is a down-set containing ∅. If S' ⊆ S ∈ 𝓢_A then A∪S' ∈ P contains no member of 𝓗¹, and A ⊆ M₀(A∪S') ⊆ M₀(A∪S) = A.
- 𝓔 = {A ∈ 𝓗⁰ : A∪i ∉ 𝓗}, so U_i(𝓗) = Σ_{A∈𝓔} θ^|A|. If A ∈ 𝓗⁰ contains B ∈ 𝓗¹, then A = A∪B ∈ 𝓗¹. The converse is clear.
- If A ⊆ A' are in 𝓔 then 𝓢_{A'} ⊆ 𝓢_A, so n_{A'} ≤ n_A. Let S ∈ 𝓢_{A'}. Then A∪S ⊆ A'∪S contains no member of 𝓗¹, so it is in B*. And M₀(A∪S) ⊆ (A∪S) ∩ M₀(A'∪S) = (A∪S)∩A' = A.

*The weight.* Let v(Z) = 0 for Z ∉ P, v(Z) = 1/n_{M₀(Z)} for Z ∈ B*, and v(Z) = 1 for Z ∈ P∩C*. By the last item and n_A ≥ 1, v is increasing. By the first item Σ_{Z∉C*} θ^|Z| v(Z) = Σ_{A∈𝓔} θ^|A| n_A/n_A = U_i(𝓗). A down-set disjoint from C* is disjoint from L_i. So (1) and Corollary 2, with V = Y−i and c = x_i q/p = x_i/θ, give

  (x_i/θ) U_i(𝓗) ≤ Σ { x_j θ^|Z| v(Z) : Z ∈ B*, j ∈ (Y−i)∖Z, Z∪j ∈ C* }.

*From boundary edges to D-edges.* Let (Z,j) be as in this sum, A = M₀(Z), S = Z∖A. Z∪j contains members of 𝓗¹; let C' be their union. Then A∪C' ∈ 𝓗¹ lies in Z∪j, so A ⊆ C'. Since Z contains no member of 𝓗¹, j ∈ C'. So C' = A ∪ S₀ ∪ {j} with S₀ ⊆ S. Put C = C'∪i ∈ 𝓗 and T = C−j = A∪S₀∪i. No member of 𝓗 inside T contains i, since otherwise Z would contain a member of 𝓗¹. So T ∉ 𝓗, e = (C,j) is a D-edge, and M(T) = M₀(A∪S₀) = A. Hence R(e) = S₀∪i, |S₀| = r−1 and |T| = |A| + r.

*The weight received by e.* The sets A and S₀ are determined by e and i. The Z sent to e have the form A∪S with S₀ ⊆ S ∈ 𝓢_A and v(Z) = 1/n_A. The map (S,S') ↦ S∖S' from {S ∈ 𝓢_A : S ⊇ S₀} × 2^(S₀) to 𝓢_A is well defined and injective. So

  n_A ≥ Σ_{S⊇S₀} θ^|S| Σ_{S'⊆S₀} θ^(−|S'|) = p^(−(r−1)) Σ_{S⊇S₀} θ^|S|, because 1 + 1/θ = 1/p.

So e receives at most x_j θ^|A| p^(r−1) = x_j θ^|T| θ^(−r) p^(r−1). ∎

*Proof of Theorem 1(a).* For a set B disjoint from Y let 𝓕^B = {A ⊆ Y : A∪B ∈ 𝓕}. This is a union-closed module over 𝓚, and w(𝓕_i) − θw(𝓕∖𝓕_i) is the sum over B of λ(B) times the same expression for 𝓕^B with weights θ^|A|. By (2) it suffices to show Σ_i x_i U_i(𝓗) ≤ Σ_j x_j D_j(𝓗) for each union-closed module 𝓗. Add Proposition 3 over i ∈ Y and multiply by θ. A D-edge e = (C,j) with r = |R(e)| ≥ 1 occurs for r values of i, so it contributes at most

  x_j θ^|T| · r θ^(1−r) p^(r−1) = x_j θ^|T| · r q^(r−1),

because θ^(−1) p = q. Since q ≤ 1/2, r q^(r−1) ≤ r 2^(1−r) ≤ 1. The D-edges with second entry j have total weight D_j(𝓗). ∎

*Proof of (b).* If x ≠ 0 satisfies (1), 𝓚 is p-complete by (a). For the converse, let i ∈ Y and let 𝓠 ⊆ 2^(Y−i) be a down-set disjoint from L_i, and let

  𝓗_{i,𝓠} = 2^(Y−i) ∪ {A∪i : A ∈ 2^(Y−i)∖𝓠}.

As 2^(Y−i)∖𝓠 is an up-set containing L_i, this is a union-closed module over 𝓚. We have D_i = 0 and U_i = m(𝓠). For j ≠ i we have U_j = 0, and the D-edges (C,j) are those with C = Z∪j∪i, Z ∈ ∂_j𝓠. Their weight is θ^(|Z|+1), so D_j = θ m(∂_j𝓠). So (1) says exactly that Σ_y x_y Δ_y(𝓗) ≥ 0 for all these 𝓗, where Δ_y(𝓗) = W(𝓗_y) − θW(𝓗∖𝓗_y).

Suppose that (1) has no solution x ≠ 0. By the theorem of the alternative there are nonnegative coefficients, which may be taken to be integers, such that the corresponding combination of the vectors (Δ_y(𝓗))_y is negative in every coordinate. Repeating it often enough we get a list 𝓗₁,…,𝓗_N, N ≥ 2, with Σ_t Δ_y(𝓗_t) < −M for all y ∈ Y, where M = (2θ)^|Y|. Let 𝓚̄ consist of ∅ and all unions of members of 𝓚. Take N new points T = {v₁,…,v_N} and

  𝓕 = 𝓚̄ ∪ ⋃_t { A∪(T−v_t) : A ∈ 𝓗_t } ∪ { A∪T : A ⊆ Y }.

It is union-closed: two members with the same trace on T cause no problem, joining a member of 𝓚̄ keeps the 𝓗_t because they are modules, and any other union has trace T. The members with trace T contribute 0 to W(𝓕_y) − θW(𝓕∖𝓕_y), those of 𝓚̄ at most M, and the others θ^(N−1) Σ_t Δ_y(𝓗_t) < −M. So f_y < p for every y ∈ Y. ∎

*Remark.* The same proof works for different activities θ_i = p_i/(1−p_i) ≥ 1 of the elements of Y. In the last step the factor r q^(r−1) becomes Σ_{i∈R} Π_{k∈R−i} q_k, which is at most r2^(1−r) ≤ 1. The factor q/p in (1) becomes q_i/p_i.

## 2. An isoperimetric inequality

**Lemma 4** (known). Let 𝓖 ⊆ 2^V be an up-set with g = μ_V(𝓖) > 0, and 𝓠 = 2^V∖𝓖. Then

  Σ_j μ(∂_j𝓠) ≥ (q/p) · g ln(1/g)/ln(1/p).

*Proof.* Let I_j be the probability that exactly one of Z−j, Z∪j is in 𝓖. Then μ(∂_j𝓠) = q I_j. So we must show p Σ_j I_j ≥ ψ(g), where ψ(g) = g ln(1/g)/ln(1/p) and ψ(0) = 0. We use induction on |V|. For V = ∅ both sides are 0. Let j ∈ V and let g₀ ≤ g₁ be the measures of 𝓖 in the two halves j ∉ Z and j ∈ Z, so g = qg₀ + pg₁ and g₁ > 0. By induction it suffices to show

  p(g₁ − g₀) + qψ(g₀) + pψ(g₁) ≥ ψ(qg₀ + pg₁).

Since ψ(ab) = aψ(b) + bψ(a), dividing by g₁ reduces this to the case g₁ = 1, g₀ = t ∈ [0,1], that is, to k(t) := p(1−t) + qψ(t) − ψ(p+qt) ≥ 0. We have k(0) = p − ψ(p) = 0 and k(1) = 0. And ln(1/p)·k''(t) = −q/t + q²/(p+qt) < 0, since p + qt > qt. So k is concave with zeros at 0 and 1, and k ≥ 0 on [0,1]. ∎

**Lemma 5.** φ(g) = g ln(1/g)/(1−g) is strictly increasing on (0,1), with limits 0 at 0 and 1 at 1.

*Proof.* The derivative has the sign of (ln(1/g) − 1)(1−g) + g ln(1/g) = ln(1/g) − (1−g) > 0. The limits are clear. ∎

So for given i, Lemma 4 yields: if 𝓠 ⊆ 2^(Y−i) is a down-set whose complement has measure g ∈ (0,1), then

  (3) Σ_j μ(∂_j𝓠) ≥ (q/p) μ(𝓠) whenever φ(g) ≥ ln(1/p).

This is (1) with all x_j = 1.

## 3. One member of size s

**Theorem 2.** Let s ≥ 1 and 1/2 ≤ p < 1. The following are equivalent.

1. Whenever a union-closed 𝓕 has a member S of size s, some i ∈ S has f_i ≥ p.
2. s p^(s−1) ≥ 1, that is, s = 1 or p ≥ s^(−1/(s−1)).

*Proof.* Take 𝓚 = {S}, Y = S. Then L_i = {S−i}. For s = 1 there is no nonempty 𝓠 disjoint from L_i, so x = 1 satisfies (1). Let s ≥ 2 and m = s−1.

(2 ⇒ 1) Let 𝓠 be a nonempty down-set not containing S−i. Its complement has measure g ≥ p^m, and

  φ(g) ≥ φ(p^m) = p^m · m ln(1/p)/(1 − p^m) ≥ ln(1/p),

because m p^m ≥ 1 − p^m is the condition (m+1)p^m ≥ 1. By (3), x = (1,…,1) satisfies (1), and Theorem 1 applies.

(1 ⇒ 2) By Theorem 1(b) there is x ≠ 0 with (1). The condition is linear in x and invariant under permutations of S, so averaging gives a constant solution, x = (1,…,1). Take 𝓠 = 2^(S−i)∖{S−i}. Here μ(∂_j𝓠) = q p^(m−1) for each j ∈ S−i, and μ(𝓠) = 1 − p^m. So (1) reads m q p^(m−1) ≥ (q/p)(1−p^m), that is, (m+1)p^m ≥ 1. ∎

For p = 1/2 the sizes are s ≤ 2, as is well known. The function s ↦ s p^(s−1) equals 1 at s = 1, first increases and then decreases, so the good sizes form an interval 1 ≤ s < s₀(p). For p = 3/4 they are s ≤ 8 (8·(3/4)^7 = 1.067…, 9·(3/4)^8 = 0.901…). For p = 7/8 they are s ≤ 25.

**Corollary 6.** Frankl's conjecture holds for every union-closed t-saturated family 𝓕^[t] for which 𝓕 has a nonempty member of size s with s(1−2^(−t))^(s−1) ≥ 1. For t = 2 this is s ≤ 8, and for t = 3 it is s ≤ 25.

## 4. The local density theorem

For 1/2 ≤ p < 1 let g(p) ∈ (0,1) be the solution of

  g ln(1/g)/(1−g) = ln(1/p).

It exists and is unique by Lemma 5, as ln(1/p) ≤ ln 2 < 1. For p = 1/2 it is 1/2.

**Theorem 3.** Let 𝓕 be a finite union-closed family, Y a finite set, and suppose that the nonempty members of 𝓕 inside Y have measure μ_Y ≥ g(p). Then some i ∈ Y has f_i ≥ p. The same holds for all weights λ(A∖Y)θ^|A∩Y| with λ ≥ 0.

*Proof.* For Y' ⊆ Y let 𝓚(Y') be the family of nonempty members of 𝓕 contained in Y'. Choose Y' ⊆ Y minimal with μ_{Y'}(𝓚(Y')) ≥ g(p). Then Y' ≠ ∅, since 𝓚(∅) = ∅. Let i ∈ Y' and 𝓚_i = {A−i : i ∈ A ∈ 𝓚(Y')}. Then

  g(p) ≤ μ_{Y'}(𝓚(Y')) = q μ_{Y'−i}(𝓚(Y'−i)) + p μ_{Y'−i}(𝓚_i),

and by minimality the first measure on the right is less than g(p). So μ_{Y'−i}(𝓚_i) > g(p). Now apply Theorem 1(a) to 𝓚(Y') and Y' with x = (1,…,1). Since 𝓚_i ⊆ L_i, a nonempty down-set 𝓠 disjoint from L_i has a complement of measure g with g(p) < g < 1. So φ(g) > ln(1/p) and (3) gives (1). The weight λ(A∖Y)θ^|A∩Y| has the form λ'(A∖Y')θ^|A∩Y'|. ∎

In particular (take Y to be the ground set): if μ_Y(𝓕∖{∅}) ≥ g(p), then some element has f_i ≥ p.

**Comparison with density 1−p.** For p > 1/2 we have g(p) < 1−p. By Lemma 5 this says φ(q) > ln(1/p), or q ln(1/q) − p ln(1/p) > 0 for 0 < q < 1/2. As a function of q the left side vanishes at q = 0 and q = 1/2 and has second derivative −1/q + 1/p < 0, so it is positive in between.

**Theorem 4 (asymptotic sharpness).** Let τ(p) be the supremum of the numbers μ_Y(𝓚) over all finite Y and all families 𝓚 of nonempty subsets of Y that are not p-complete on Y. Then p^(s₀(p)) ≤ τ(p) ≤ g(p), where s₀(p) is the least s with s p^(s−1) < 1. As p → 1, both bounds are (1+o(1)) (1−p)/ln(1/(1−p)). Hence

  τ(p) ~ (1−p)/ln(1/(1−p)).

*Proof.* The upper bound is Theorem 3. The lower bound is Theorem 2 with 𝓚 = {S}, Y = S, |S| = s₀. Let L = ln(1/p), so L ~ 1−p.

Upper bound: g = g(p) → 0 and g ln(1/g) ~ L. Taking logarithms, ln(1/g) − ln ln(1/g) = ln(1/L) + o(1), so ln(1/g) ~ ln(1/L) and g ~ L/ln(1/L).

Lower bound: for fixed s ≥ 2, s p^(s−1) → s > 1, so s₀ → ∞. By the choice of s₀ we have ln s₀ < (s₀−1)L and ln(s₀−1) ≥ (s₀−2)L. So s₀L ~ ln s₀, which gives s₀ ~ (1/L) ln(1/L). From (s₀−1)p^(s₀−2) ≥ 1 we get p^(s₀) ≥ p²/(s₀−1) ~ L/ln(1/L). ∎

**Corollary 7 (Frankl's conjecture for saturated families).** Let t ≥ 1 and p = 1 − 2^(−t). A union-closed t-saturated family whose nonempty members have density at least g(p) in the cube on its ground set has an element in at least half of its members. Here g(3/4) < 0.12 and g(7/8) < 0.04, and in general g(1−2^(−t)) ~ 2^(−t)/(t ln 2) as t → ∞.

*Proof.* Section 0 and Theorem 3 for 𝓕, whose nonempty members have the same measure. For the numbers: φ(0.12) = 0.2891… > ln(4/3) = 0.2876… and φ(0.04) = 0.1341… > ln(8/7) = 0.1335…. ∎

The family need not be saturated on its whole ground set. If the ground set is (Y×[t]) ∪ Z and membership of A depends only on A∩Z and on the support of A∩(Y×[t]), then Theorem 3 with λ = 1 gives the conclusion from the members inside Y×[t] alone.

## 5. A bound for every family

**Theorem 5.** Let 1/2 < p < 1, let 𝓕 be union-closed and S ∈ 𝓕 nonempty. Then some i ∈ S has a weighted absence probability a_i = 1 − f_i with h(a_i) ≥ a_i ln θ, where h is the binary entropy in nats. In particular

  f_i ≥ 1 − e(1−p)/p.

*Proof.* Let A be a random member with law proportional to θ^|A|. This law maximises H(X) + (ln θ)·E|X| over all random members X of 𝓕, by nonnegativity of relative entropy. A∪S is a member of 𝓕, and A is determined by A∪S and A∩S. So

  H(A) ≤ H(A∪S) + H(A∩S), (ln θ)( E|A∪S| − E|A| ) ≤ H(A) − H(A∪S) ≤ H(A∩S).

The left side is (ln θ)Σ_{i∈S} a_i, and H(A∩S) ≤ Σ_{i∈S} h(a_i). So a_i ln θ ≤ h(a_i) for some i ∈ S. Since h(a) ≤ a ln(e/a), either a_i = 0 or θ ≤ e/a_i. ∎

P(p) asks for a_i ≤ 1−p for some element i. Theorem 5 gives a_i ≤ e(1−p)/p, inside every nonempty member. For t-saturated families it gives a point of frequency at least 1/2 − O(2^(−t)) in every nonempty member: with p = 1−2^(−t) the frequency is f_i/(2p) ≥ (1 − e/(2^t−1))/2.

## 6. Families containing all supersets of four points (conditional on Bai's local theorem)

This section is about p = 1/2. It uses the following theorem from the preprint of X. Bai. We have checked the proof of his criterion (Theorem 1 above for p = 1/2 is that criterion), but we have not checked the longer part of his proof that leads to this statement.

**Bai's local theorem.** If every element of a union-closed family 𝓕 is in fewer than half of the members and |Y| ≥ 2, then at most ¼·2^|Y| members of 𝓕 are subsets of Y.

**Proposition 8.** Let 𝓕 be a union-closed family on V with a nonempty member and no element in half of the members. Let A ⊆ V, |A| = s and |V∖A| ≥ 2. Let d_A be the proportion of the supersets of A in V that belong to 𝓕. Then

  d_A < 1/4 for s ≤ 2, d_A < 7/16 for s = 3, d_A < 1/2 + √6/9 < 0.773 for s = 4.

*Consequence.* A union-closed family containing all supersets of some four-point set, or 78% of them, satisfies Frankl's conjecture if its ground set has at least 6 points. Smaller ground sets are covered by known results. So the question left open for four points in the package FranklPositiveDensity has a positive answer, conditional on Bai's theorem.

*Proof.* We may add ∅ to 𝓕: this creates no abundant element, and d_A does not change. For B ⊆ A let u_B = 2^(−|V∖A|)·#{T ⊆ V∖A : B∪T ∈ 𝓕}. So u_A = d_A. Write z = u_∅ and u_x = u_{x}. Bai's theorem with Y = V∖A and Y = (V∖A)∪x gives

  (4) z ≤ 1/4, u_x ≤ 1/2 − z.

That each x ∈ A is in fewer than half of the members, summed over x ∈ A, reads Σ_{B⊆A} (2|B| − s) u_B < 0.

s = 1: u_A < z ≤ 1/4. s = 2: 2u_A < 2z ≤ 1/2.

*Products.* The families {T : B∪T ∈ 𝓕} and {T : B'∪T ∈ 𝓕} have all their pairwise unions in the family of B∪B'. By Daykin's inequality |𝓧∨𝓨||𝓧∧𝓨| ≥ |𝓧||𝓨|, so u_{B∪B'} ≥ u_B u_{B'}.

s = 3: 3u_A < Σ_x u_x + 3z − Σ_{x<y} u_{xy} ≤ Σ_x u_x + 3z − Σ_{x<y} u_x u_y. The right side has derivative 1 − u_y − u_{y'} ≥ 0 in u_x, as all u ≤ 1/2. So we may put u_x = b := 1/2 − z for all x, and get 3u_A < 3/2 − 3b² ≤ 3/2 − 3/16, since b ≥ 1/4.

s = 4: 4u_A < 2Σ_x u_x + 4z − 2Σ_{|B|=3} u_B ≤ 2Σ_x u_x + 4z − 2Σ_{x<y<w} u_x u_y u_w. The derivative in u_x is 2 − 2(a sum of three products of two numbers ≤ 1/2) ≥ 1/2. So again put u_x = b = 1/2 − z: 4u_A < 8b + 4(1/2 − b) − 8b³, that is, u_A < 1/2 + b − 2b³ ≤ 1/2 + √6/9, the maximum being at b = 1/√6. ∎

Without products the case s = 4 is even shorter: 4u_A < 2Σ_x (u_x + z) − 4z ≤ 4.

For five points this argument fails. The numbers u_B = b^|B| for B ≠ A, with b = √2 − 1, together with z = 0 and u_A = 1, satisfy (4), the bound from Bai's theorem for every set (V∖A)∪B, the product inequalities, and the summed rarity condition. A proof for s = 5 must also use the points outside A.

*Check of the last statement.* With b = 0.4142…, b² = 0.1715…, b³ = 0.0710…, b⁴ = 0.0294… we have, for |B| = 1, 2, 3, 4, 5, the sums Σ_{C⊆B} u_C = 0.414, 1.000, 1.828, 3.00, 5.65 (the second is 2b + b² = 1 exactly, as (1+b)² = 2), and the bounds are 0.5, 1, 2, 4, 8. The rarity sum is 5 + 15b⁴ + 10b³ − 10b² − 15b = −1.78 (rounded) < 0, and by symmetry each single rarity condition holds as well.
