# Exact analytic rank over F_2 is #P-complete, and partition rank is NP-hard in every order

## Headline

**Over every fixed finite field F_q, including F_2, computing the analytic rank of a 3-tensor exactly is #P-complete. Here this means computing the bias, or equivalently the number of F_q-points of its bilinear kernel variety. Deciding AR_{F_q}(T) ≤ t is NP-hard, and AR_{F_q} is NP-hard to approximate within additive error Θ(√(n₁+n₂)).** A two-spin partition-function identity for subdivided graph tensors gives this. Together with a "restriction of scalars" step, it answers open question 2 of the repository note GeometricRankIsNPHard, which proved hardness only over the growing fields F_{2^m}.

**Second theorem.** For every order k ≥ 3 and every field, partition rank, slice rank and k-geometric rank of 0/1 k-tensors are NP-hard and APX-hard to compute. On a diagonal lift of the graph tensor all three equal the vertex cover number. This answers open question 4 of the same note.

Status: informal write-up for review, not independently audited. Both theorems settle open questions stated in the repository note GeometricRankIsNPHard; each combines one new identity with a standard tool (the Dyer–Goldberg–Jerrum weighted Boolean #CSP dichotomy, cited, or Krull's theorem). Border subrank remains open.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For the subdivided graph tensor T_{G''} of any multigraph G (loops allowed) and every q: #Z(T_{G''})(F_q) = q^{2|E|−|V|} Σ_{A⊆V} (q−1)^{|A|} Π_{uv∈E} M_q(u∈A, v∈A), with M_q = [[1,q],[q,2q−1]] | PROVED |
| 2 | For every fixed prime power q, computing #Z(T)(F_q) (equivalently bias_{F_q}(T), equivalently q^{−AR_{F_q}(T)}) for 0/1 3-tensors is #P-complete under polynomial-time Turing reductions. For q = 2 a single oracle call suffices | PROVED (uses the Dyer–Goldberg–Jerrum weighted Boolean #CSP dichotomy) |
| 3 | Restriction of scalars: AR_{F_q}(Res_{F_{q^m}/F_q} T) = m · AR_{F_{q^m}}(T) | PROVED |
| 4 | For every fixed q, deciding AR_{F_q}(T) ≤ t is NP-hard for tensors with entries in F_q (0/1 when q = 2). Additive approximation within c·√(n₁+n₂) is NP-hard, and so is approximation within some constant factor 1+ε | PROVED |
| 5 | For every k ≥ 3, the diagonal lift T_G^{(k)} has GR_k = PR = SR_k = τ(G) over every field | PROVED |
| 6 | For every k ≥ 3 and every field, deciding PR(T) ≤ r (likewise SR_k, GR_k, any invariant between GR_k and SR_k) for 0/1 k-tensors is NP-hard; constant-factor approximation is NP-hard | PROVED |
| 7 | Border subrank / subrank: NP-hard? Is Q̲(T_G) = ν(G)? | OPEN |

---

## 0. Definitions and inputs

A k-tensor T ∈ F^{n₁}⊗⋯⊗F^{n_k} is identified with the multilinear form T(x₁,…,x_k). Write T(x₁,…,x_{k−1},·) ∈ F^{n_k} for the vector of its partial contractions.

* **Kernel variety and geometric rank.** Z(T) = {(x₁,…,x_{k−1}) : T(x₁,…,x_{k−1},·) = 0} over F̄. GR_k(T) = Σ_{i<k} n_i − dim Z(T); this is the definition of Kopparty, Moshkovitz and Zuiddam, arXiv 2002.09472, with the last mode distinguished.
* **Analytic rank** over a finite field E with |E| = Q: AR_E(T) = Σ_{i<k} n_i − log_Q #Z(T)(E). This equals −log_Q of the bias E χ(T(x₁,…,x_k)) for a nontrivial additive character χ.
* **Partition rank** (Naslund): the least r such that T = Σ_{j≤r} P_j ⊗ Q_j. Here P_j is a tensor in the modes I_j and Q_j a tensor in the modes [k]∖I_j, with ∅ ≠ I_j ⊊ [k]. **Slice rank** SR_k is the same with |I_j| = 1. So PR ≤ SR_k.
* τ(G) is the vertex cover number and ν(G) the matching number.
* **Graph tensor T_G** of a properly 3-coloured graph (V ⊔ H ⊔ D): as in the repository note GeometricRankIsNPHard, Section 1. Each edge has one entry 1 at its two endpoint indices and at a fresh private index in the third mode. Inputs from that note:
  * Theorem 1: GR(T_G) = SR(T_G) = τ(G).
  * Theorem 4: #Z(T_G)(F_q) = Σ_S (q−1)^{n₀−|S|} q^{P−c(S)}. The sum runs over S ⊆ V⊔H meeting every edge of E(V,H). Here n₀ = |V|+|H|, P = |E(V,D)|+|E(H,D)| and c(S) = #{w∈D : N(w) ⊄ S}.
  * The Poljak subdivision G'': each edge uv becomes the path u–a–b–v, with colouring old ↦ D, a ↦ V, b ↦ H. Then τ(G'') = τ(G) + |E(G)|.
* **Weighted Boolean #CSP** (Dyer, Goldberg, Jerrum, *The complexity of weighted Boolean #CSP*, SIAM J. Comput. 38 (2009), Theorem 4). Let F be a finite set of functions {0,1}^r → Q_{≥0}. Then #CSP(F) is in FP if every function in F is of product type, or if every function in F is pure affine. Otherwise it is #P-hard under polynomial-time Turing reductions. A function with no zero values is of product type only if it is a product of unary functions; for a binary function this means its 2×2 matrix has rank 1. A pure affine function takes at most one nonzero value.

I checked all three inputs from GeometricRankIsNPHard and found no error. Theorem 4 there holds verbatim at q = 2: the factor (q−1)^{n₀−|S|} is then 1.

## 1. Theorem 1: a two-spin formula for subdivided graph tensors

Let G be a multigraph on n vertices with m edges, loops allowed. Orient each edge as e = (u_e → v_e). Form G'' by replacing e with the path u_e – a_e – b_e – v_e on fresh vertices a_e, b_e; a loop becomes a triangle. With colours old ↦ D, a ↦ V, b ↦ H this is proper: the three path edges have colour pairs D–V, V–H, H–D. So T_{G''} is defined. Here n₀ = 2m, P = 2m and E(V,H) = {a_e b_e}.

**Theorem 1 (PROVED).** For every prime power q,

  #Z(T_{G''})(F_q) = q^{2m−n} · Σ_{A ⊆ V(G)} (q−1)^{|A|} Π_{e} M_q(σ(u_e), σ(v_e)).

Here σ(u) = 0 if u ∈ A and 1 otherwise, and M_q = [[1, q],[q, 2q−1]] (rows and columns indexed 0, 1).

*Proof.* Start from Theorem 4 of GeometricRankIsNPHard. An admissible S meets every pair {a_e, b_e}, so S is a choice, for each e, of one of {a_e}, {b_e}, {a_e,b_e}. The factor (q−1)^{n₀−|S|} is Π_e (q−1)^{[a_e∉S]+[b_e∉S]}.

The D-vertices are the old vertices u. N(u) consists of a_e for the edges leaving u and b_e for the edges entering u. Call u *covered* by S if N(u) ⊆ S. Then q^{−c(S)} = Π_u q^{−[u not covered]}. Expand each factor as q^{−1} + (1−q^{−1})[u covered] and multiply out:

  q^{−c(S)} = q^{−n} Σ_{A⊆V(G)} (q−1)^{|A|} [every u ∈ A is covered by S].

Exchange the sums over S and A. For fixed A, the condition "A covered" says, edge by edge, that the path vertex adjacent to an endpoint in A lies in S. The constraints for different edges involve disjoint path vertices. So the sum over S factorises over edges, and each factor is the following edge weight.

* Both endpoints in A (including a loop at u ∈ A): S ∋ a_e, b_e. Weight 1.
* Exactly one endpoint in A: the path vertex next to it is forced, the other is free. Weight (q−1) + 1 = q.
* Neither endpoint in A (including a loop at u ∉ A): any of the three choices. Weight (q−1) + (q−1) + 1 = 2q−1.

Multiplying by q^{P} = q^{2m} gives the formula. ∎

## 2. Theorem 2: exact analytic rank over a fixed field is #P-complete

**Theorem 2 (PROVED).** Fix a prime power q. Given a 0/1 3-tensor T, the problem of computing #Z(T)(F_q) is #P-complete under polynomial-time Turing reductions. The same holds for bias_{F_q}(T) = q^{−(n₁+n₂)}#Z(T)(F_q), and for the exact value of q^{−AR_{F_q}(T)}. For q = 2 the reduction makes one oracle call.

*Proof.* **Membership.** #Z(T)(F_q) counts pairs (x,y) ∈ F_q^{n₁}×F_q^{n₂} satisfying polynomial-time checkable equations, so it is a #P function.

**Hardness for q = 2.** Here (q−1)^{|A|} = 1. Theorem 1 says that 2^{n−2m} #Z(T_{G''})(F_2) equals the partition function Z_{M_2}(G) = Σ_{σ:V→{0,1}} Π_e M_2(σ(u_e), σ(v_e)), with M_2 = [[1,2],[2,3]].

This is exactly #CSP({M_2}). M_2 is symmetric, and a constraint on a repeated variable is a loop, which Theorem 1 allows. M_2 has positive entries and determinant −1, so it has rank 2 and is not of product type. It takes three distinct nonzero values, so it is not pure affine. By the Dyer–Goldberg–Jerrum theorem, #CSP({M_2}) is #P-hard. The map G ↦ T_{G''} runs in linear time, so one oracle call followed by a scaling solves it.

**Hardness for q ≥ 3.** Write λ = q−1 and Z_λ(G) = Σ_A λ^{|A|} W_G(A), where W_G(A) = Π_e M_q(σ(u_e),σ(v_e)). Theorem 1 gives Z_λ(G) = q^{n−2m} #Z(T_{G''})(F_q).

Let G_k be G with k pendant vertices attached to each vertex. Summing out a pendant vertex attached to u contributes the factor f₀ = λ·1 + q if u ∈ A and f₁ = λq + (2q−1) if u ∉ A. Hence

  Z_λ(G_k) = f₁^{kn} · Σ_j c_j (λ r^k)^j,  with c_j = Σ_{|A|=j} W_G(A) and r = f₀/f₁ = (2q−1)/(q²+q−1).

Since 0 < r < 1, the n+1 points λr^k for k = 0,…,n are distinct. The values Z_λ(G_k) therefore determine the polynomial p(x) = Σ_j c_j x^j by Vandermonde inversion. All numbers involved have polynomially many bits. Then p(1) = Z_{M_q}(G) is the #CSP({M_q}) value. M_q has positive entries and determinant 2q−1−q² = −(q−1)² ≠ 0, and its three values 1 < q < 2q−1 are distinct. So M_q is neither of product type nor pure affine, and #CSP({M_q}) is #P-hard by Dyer–Goldberg–Jerrum. This gives n+1 oracle calls on T_{(G_k)''}, followed by interpolation. ∎

Remark. Points on degree-3 hypersurfaces over F_2 are #P-hard to count (Ehrenfeucht–Karpinski 1990). That result concerns general cubic polynomials. Theorem 2 concerns the set-multilinear (trilinear) case, which is the case analytic rank is about. It also identifies the hard instances as graph tensors, on which the geometric rank is known exactly.

## 3. Theorem 3: restriction of scalars

Let T be a 3-tensor over F_{q^m}. Fix an F_q-basis of F_{q^m}. The bilinear map β_T : F_{q^m}^{n₁} × F_{q^m}^{n₂} → F_{q^m}^{n₃}, (x,y) ↦ T(x,y,·), is F_q-bilinear. Its coordinate tensor Res T ∈ F_q^{mn₁}⊗F_q^{mn₂}⊗F_q^{mn₃} is the restriction of scalars.

**Theorem 3 (PROVED).** AR_{F_q}(Res T) = m · AR_{F_{q^m}}(T).

*Proof.* The F_q-points of Z(Res T) are exactly the pairs (x,y) ∈ F_{q^m}^{n₁}×F_{q^m}^{n₂} with β_T(x,y) = 0. So #Z(Res T)(F_q) = #Z(T)(F_{q^m}). Hence

  AR_{F_q}(Res T) = m(n₁+n₂) − log_q #Z(T)(F_{q^m}) = m(n₁+n₂ − log_{q^m} #Z(T)(F_{q^m})) = m·AR_{F_{q^m}}(T). ∎

If T is a 0/1 tensor, then Res T has entries in F_q: they are the structure constants of multiplication in F_{q^m}. Given an irreducible polynomial of degree m over F_q, Res T is computable in time poly(m, size of T). Shoup (Math. Comp. 54, 1990) finds such a polynomial deterministically in time poly(m) for fixed q.

For q = 2 an explicit choice exists for m = 2·3^l: the polynomial x^{2·3^l} + x^{3^l} + 1 = Φ_{3^{l+1}}(x) is irreducible over F_2, because 2 is a primitive root modulo every power of 3 (Lidl–Niederreiter, *Finite Fields*, Theorem 2.47: Φ_n is irreducible over F_q iff q has order φ(n) modulo n). It is enough to take m to be the least such value at or above a given bound, which costs at most a factor 3.

## 4. Theorem 4: NP-hardness of analytic rank over a fixed field

**Theorem 4 (PROVED).** Fix a prime power q. The following problem is NP-hard: given a tensor T with entries in F_q (0/1 when q = 2) and a rational t, decide whether AR_{F_q}(T) ≤ t. Moreover:

* (additive) there is c > 0 such that approximating AR_{F_q}(T) within additive error c·√(n₁+n₂) is NP-hard;
* (multiplicative) there is ε > 0 such that approximating AR_{F_q}(T) within factor 1+ε is NP-hard.

*Proof.* Let (G, k) be a vertex cover instance. Put G' = G'' (Poljak subdivision) and k' = k + |E(G)|, so τ(G') ≤ k' if and only if τ(G) ≤ k. Let n₀ = 2|E(G)| be the number of vertex variables of T_{G'}. Choose m ≥ 2n₀ + 4 (for q = 2, of the form 2·3^l) and put Q = q^m. Let T = Res_{F_Q/F_q} T_{G'}.

By Theorem 4 of GeometricRankIsNPHard, applied over F_Q, and Theorem 3 here,

  m·τ − n₀ log_q 2 ≤ AR_{F_q}(T) ≤ m·τ − n₀ log_q(1 − 1/Q),

where τ = τ(G'). We have n₀ log_q 2 ≤ n₀. Also −n₀ log_q(1−1/Q) ≤ 3n₀/Q ≤ 1, since Q ≥ 2^{2n₀+4}. So

  AR_{F_q}(T) ∈ [mτ − n₀, mτ + 1].

If τ ≤ k', then AR ≤ mk' + 1. If τ ≥ k'+1, then AR ≥ mk' + m − n₀ ≥ mk' + n₀ + 4. The threshold t = mk' + 2 decides the instance. This proves NP-hardness.

**Additive gap.** The two cases are separated by more than n₀ + 2. Hence additive approximation within n₀/2 is NP-hard. The format satisfies n₁ + n₂ = m(n₀ + P) = 2mn₀ = Θ(n₀²), using P = n₀ and m = Θ(n₀). So n₀/2 ≥ c√(n₁+n₂).

**Multiplicative.** Start from APX-hard cubic vertex cover (Alimonti–Kann, TCS 237, 2000), as in Theorem 3 of GeometricRankIsNPHard. There is ε₁ > 0 such that, on cubic G with |E| ≤ 3(1+ε₁)k, it is NP-hard to separate τ(G) ≤ k from τ(G) > (1+ε₁)k. Then τ(G') = τ(G) + |E|, and n₀ = 2|E| ≤ 6(1+ε₁)k.

* Yes case: AR ≤ m(k + |E|) + 1.
* No case: AR ≥ m((1+ε₁)k + |E|) − n₀.

Take m ≥ 2n₀ + 4 as before, so n₀ ≤ m/2 and 1/m ≤ 1/2. The no-bound is at least m((1+ε₁)k + |E| − 1/2) and the yes-bound at most m(k + |E| + 1/2). Their ratio is at least 1 + (ε₁k − 1)/(k + |E| + 1/2) ≥ 1 + (ε₁k − 1)/((4+3ε₁)k + 1). For k ≥ 2/ε₁ this is at least 1 + ε with ε = ε₁/(2(5+3ε₁)). Instances with k < 2/ε₁ have bounded cover size and are solved by brute force in polynomial time. ∎

Note on the question as posed. GeometricRankIsNPHard, open question 2, asked whether computing AR_{F_q} exactly, or within additive 1/2, is NP-hard for fixed q. The exact version is now #P-complete (Theorem 2), and the decision version is NP-hard (Theorem 4). The additive-1/2 version in the strong sense is also NP-hard: the gap in Theorem 4 is far larger than 1/2.

## 5. Theorem 5: the diagonal lift to order k

Let T ∈ F^{n₁}⊗F^{n₂}⊗F^{n₃} and k ≥ 3. Define the k-tensor

  T^{(k)} = Σ_{i,j,l} T_{ijl} e_i ⊗ e_j ⊗ e_l ⊗ e_l ⊗ ⋯ ⊗ e_l  (k−2 copies of e_l, in modes 3,…,k).

Write B_l(x,y) = Σ_{ij} T_{ijl} x_i y_j. For K ⊆ [n₃], let Z_K ⊆ F̄^{n₁+n₂} be the common zero set of {B_l : l ∈ K}.

**Lemma 5.1 (PROVED).** GR_k(T^{(k)}) = min_{K ⊆ [n₃]} (codim Z_K + n₃ − |K|).

*Proof.* For k = 3 the right side is at most codim Z_{[n₃]} = GR(T). It is also at least GR(T), because dropping one equation lowers the codimension by at most 1. So assume k ≥ 4.

The variables are x, y and z^{(1)},…,z^{(k−3)} ∈ F̄^{n₃}. The kernel equations are, for each l,

  z^{(1)}_l ⋯ z^{(k−3)}_l · B_l(x,y) = 0.

For K ⊆ [n₃], let W_K be the set of tuples z with z^{(1)}_l ⋯ z^{(k−3)}_l = 0 for every l ∉ K. Then Z(T^{(k)}) = ∪_K Z_K × W_K.

* ⊆: given a point, let K = {l : B_l(x,y) = 0}. For l ∉ K the product of the z's must vanish.
* ⊇: clear.

W_K is a product over l ∉ K of hypersurfaces {z^{(1)}_l⋯z^{(k−3)}_l = 0} in disjoint sets of k−3 coordinates. Each has dimension k−4, so dim W_K = (k−3)n₃ − (n₃ − |K|). A finite union has the dimension of its largest piece, so

  dim Z(T^{(k)}) = max_K (dim Z_K + (k−3)n₃ − n₃ + |K|).

Subtracting from n₁ + n₂ + (k−3)n₃ gives the formula. ∎

**Lemma 5.2 (PROVED).** GR_k ≤ PR for every k-tensor, over every field.

*Proof.* Write T = Σ_{j≤r} P_j ⊗ Q_j with modes I_j | J_j, where k ∈ J_j. Then I_j ⊆ [k−1] is nonempty, so contracting P_j with x_i (i ∈ I_j) gives a scalar multilinear polynomial p_j. Moreover T(x₁,…,x_{k−1},·) = Σ_j p_j · Q_j(x_{J_j∖{k}},·). Hence Z(T) contains V(p₁,…,p_r), which is nonempty (it contains 0). By Krull's principal ideal theorem, codim V(p₁,…,p_r) ≤ r. So GR_k(T) ≤ r. Decompositions over F are decompositions over F̄. ∎

**Theorem 5 (PROVED).** Let G be properly 3-coloured. Over every field and for every k ≥ 3,

  GR_k(T_G^{(k)}) = PR(T_G^{(k)}) = SR_k(T_G^{(k)}) = τ(G).

*Proof.* **Upper bound.** Let C be a minimum vertex cover and assign each edge to one endpoint in C.

* For c ∈ C in V (mode 1) or H (mode 2), the entries of the edges assigned to c all have index c in that mode. They sum to e_c ⊗ (a tensor in the other k−1 modes).
* For w ∈ C ∩ D, each assigned entry is e_i ⊗ e_j ⊗ e_w^{⊗(k−2)}. They sum to e_w (mode 3) ⊗ (a tensor in modes 1, 2, 4, …, k).

This gives a slice decomposition, so SR_k ≤ τ, and PR ≤ SR_k.

**Lower bound.** By Lemma 5.2 it suffices to show GR_k ≥ τ. The equations B_l of T_G are of two kinds:

* x_u y_v = 0 for uv ∈ E(V,H);
* L_w = 0 for w ∈ D.

A subset K of them is a pair F ⊆ E(V,H), D' ⊆ D. The stratification proof of Theorem 1 in GeometricRankIsNPHard applies verbatim to any subset of the equations. The private variables of the dropped L_w are simply free. It gives

  codim Z_K = min_{S covers F} (|S| + c_{D'}(S)),  with c_{D'}(S) = #{w ∈ D' : N(w) ⊄ S}.

By Lemma 5.1,

  GR_k = min_{F, D', S covers F} ( |E(V,H)∖F| + |D∖D'| + |S| + c_{D'}(S) ).

Fix S, let U be the set of edges of E(V,H) not met by S (these must be dropped), and note that each w ∈ D costs 1 whether it is dropped or kept with N(w) ⊄ S. The bracket is therefore at least |S| + |U| + c(S). The set

  S ∪ {one endpoint of each edge in U} ∪ {w ∈ D : N(w) ⊄ S}

is a vertex cover of G. Edges inside V⊔H are met by S or by the added endpoints. An edge wu with w ∈ D is met by w if N(w) ⊄ S, and by u ∈ S otherwise. Its size is at most |S| + |U| + c(S). So GR_k ≥ τ(G). ∎

## 6. Theorem 6: hardness of partition rank in every order

**Theorem 6 (PROVED).** Fix a field F and k ≥ 3. Deciding PR(T) ≤ r for 0/1 k-tensors T is NP-hard. The same holds for SR_k, for GR_k, and for every invariant f with GR_k ≤ f ≤ SR_k. There is ε₀ > 0 such that approximating any of them within factor 1+ε₀ is NP-hard.

*Proof.* Map (G, r) ↦ (T_{G''}^{(k)}, r + |E(G)|). By Theorem 5 and Poljak's lemma, every such invariant equals τ(G) + |E(G)|. The tensor T_{G''}^{(k)} has 0/1 entries and format polynomial in |G| for fixed k; it is even polynomial when k is part of the input. The approximation statement is word for word the argument of Theorem 3 of GeometricRankIsNPHard, since the value is again τ(G) + |E(G)|. ∎

Remarks.

* For k = 3 this recovers GeometricRankIsNPHard, Theorem 2 (and the slice-rank hardness of Bläser–Ikenmeyer–Lysikov–Pandey–Schreyer, SODA 2021).
* For k ≥ 4 neither partition rank nor slice rank was covered by those arguments. Padding a 3-tensor with a trivial fourth mode does not work: T ⊗ e₁ has partition rank 1 via the cut {4} | {1,2,3}. The diagonal lift avoids this. Lemma 5.1 shows the lift loses nothing when every subset of equations behaves like the whole system, which is exactly what the graph-tensor stratification gives.
* As in GeometricRankIsNPHard, the upper bound in Theorem 5 is a vertex cover and the lower bound is a geometric (Krull) argument, not a packing. So the NP ∩ coNP obstruction noted there for combinatorial sandwiches does not arise.

## 7. Item 7: border subrank (OPEN)

Nothing beyond GeometricRankIsNPHard, item 6, was proved. That item gives ν(G) ≤ Q(T_G) ≤ Q̲(T_G) ≤ τ(G), and its triangle example has Q̲ = ν < τ. The obstruction recorded there still applies. A hardness proof for Q̲ cannot pin it between a packing number and a covering number.

The diagonal lift gives one more family to test: Q̲(T_G^{(k)}) for k ≥ 4, where the analogous sandwich ν ≤ Q̲ ≤ τ holds by the same restriction argument. No method here decides whether either end is attained in general.

## What is new relative to the sources

1. The two-spin identity of Theorem 1 for subdivided graph tensors, at every q. New; GeometricRankIsNPHard has only the stratum sum.
2. #P-completeness of the exact analytic rank (bias of a trilinear form) over every fixed F_q, including F_2. New; this answers GeometricRankIsNPHard, open question 2, for the exact version.
3. The restriction-of-scalars identity AR_{F_q}(Res T) = m·AR_{F_{q^m}}(T). Elementary, but not stated in the sources. It is what moves hardness from growing fields to a fixed field.
4. NP-hardness of AR_{F_q} ≤ t, √-additive and constant-factor inapproximability over a fixed field. New; this answers question 2 in the decision form.
5. The diagonal-lift formula for GR_k, and GR_k = PR = SR_k = τ on lifted graph tensors. New.
6. NP-hardness and APX-hardness of partition rank, k-slice rank and k-geometric rank for every k ≥ 4 over every field. New as far as the sources show; this answers GeometricRankIsNPHard, open question 4.

## Enumeration-only data

`checks.cpp` (C++17, g++ -O2, about 3 s). It takes 300 random multigraphs with loops and parallel edges (n ≤ 4 vertices, m ≤ 4 edges), half at q = 2 and half at q = 3. For each it brute-forces #Z(T_{G''})(F_q) over all 4m variables and compares with the two-spin formula of Theorem 1. There were 0 mismatches. This supports Theorem 1; it is not part of its proof.

## Open questions

1. **Border subrank.** Is deciding Q̲(T) ≥ r, or Q(T) ≥ r, NP-hard for 0/1 3-tensors? Is Q̲(T_G) = ν(G) for every properly 3-coloured G? (The triangle shows Q̲ can equal ν while τ > ν.)
2. **Approximate counting.** Theorem 2 is about exact counting. The two-spin system M_q is antiferromagnetic: M_q(0,0)M_q(1,1) = 2q−1 < q² = M_q(0,1)². Is approximating bias_{F_q}(T) within a factor 1 ± 1/poly NP-hard for fixed q, or is there an FPRAS for 0/1 tensors? Here the antiferromagnetic two-spin approximation dichotomy (Sly–Sun; Galanis–Štefankovič–Vigoda) is the relevant tool, applied to the bounded-degree graphs that M_q produces.
3. **Fixed q, small additive error.** Is computing AR_{F_q}(T) within additive 1/2 NP-hard for fixed q without changing the format? Theorem 4 gives a much larger gap, but only after the format is multiplied by m.
4. **Upper bound for partition rank.** Is PR(T) ≤ r in NP for fixed k? Partition rank decompositions over F̄ may need large-degree algebraic numbers. (Over a finite field F, PR_F(T) ≤ r is in NP by guessing the decomposition, so Theorem 6 makes it NP-complete there.) What is its exact complexity over Q, R and C?
5. **Analytic rank of k-tensors at fixed q.** Theorem 4 is for 3-tensors. Does a count of #Z(T_G^{(k)})(F_q) through Lemma 5.1's decomposition give #P-hardness of the bias of k-linear forms with the k-geometric rank of the same instance known exactly?
