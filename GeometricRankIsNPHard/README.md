# Geometric rank is NP-hard, and the analytic-rank gap over the primes is linear

## Headline

**Computing the geometric rank of a 3-tensor is NP-hard, over every field and already for 0/1 tensors. It is also hard to approximate within some constant factor 1 + ε₀.** This answers the first open problem in Section 9 of Kopparty, Moshkovitz and Zuiddam, *Geometric rank of tensors and subrank of matrix multiplication* (arXiv 2002.09472, Discrete Analysis 2023). In other words, computing the dimension of a bilinear variety is NP-hard. Chen and Ye (arXiv 2510.27387, Remark 6.18) still list this question as open in 2025. On the same instances the geometric rank equals the slice rank and the vertex cover number of a graph, and the analytic rank over F_{2^m} rounds to it. The same reduction therefore gives a three-line proof that slice rank is NP-hard, and shows that the analytic rank is NP-hard to compute to within additive error 1/2.

A second theorem answers the fourth open problem in the same Section 9. For integer tensors the gap between lim sup_p AR(T_p) and lim inf_p AR(T_p) = GR(T) can be as large as GR(T)/3, and it is never more than GR(T).

Status: informal write-up for review, not independently audited. The NP-hardness proof is short once the instance is chosen: an exact stratification of the kernel variety of a graph tensor. Point counts behind Theorems 4 and 5 were also checked by enumeration.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For the graph tensor T_G of a properly 3-coloured graph G, GR(T_G) = SR(T_G) = τ(G) (vertex cover number) over every algebraically closed field | PROVED |
| 2 | Deciding GR(T) ≤ k for 0/1 tensors T is NP-hard (any field). The same holds for slice rank, and for every tensor invariant f with GR ≤ f ≤ SR | PROVED |
| 3 | There is ε₀ > 0 such that approximating GR (or SR) within factor 1 + ε₀ is NP-hard | PROVED (uses APX-hardness of cubic vertex cover) |
| 4 | Exact point count of the kernel variety of T_G over every F_q. Given a 0/1 tensor T and m in unary, computing AR_{F_{2^m}}(T) to within additive error < 1/2 is NP-hard | PROVED |
| 5 | An integer 8×8×8 tensor B with GR = 3, AR(B_p) → 3 along p ≡ 1 (mod 4) and AR(B_p) → 4 along p ≡ 3 (mod 4). For B^{⊕k}, lim sup_p − lim inf_p = k = GR/3. Always gap ≤ GR | PROVED |
| 6 | For graph tensors, ν(G) ≤ Q(T_G) ≤ Q̲(T_G) ≤ τ(G), and the left inequality is not always strict | PROVED |
| 7 | Is Q̲(T_G) = ν(G)? Is border subrank NP-hard? Is exact AR over a fixed F_q NP-hard? | OPEN |

---

## 1. Definitions

F is a field and F̄ its algebraic closure. A tensor T ∈ F^{n₁}⊗F^{n₂}⊗F^{n₃} is a trilinear form T(x,y,z) = Σ T_{ijk} x_i y_j z_k. Write T(x,y,·) ∈ F^{n₃} for the vector of the n₃ bilinear forms Σ_{ij} T_{ijk} x_i y_j.

* **Geometric rank** (Kopparty–Moshkovitz–Zuiddam, Definition 2.1): GR(T) = codim of Z(T) = {(x,y) ∈ F̄^{n₁+n₂} : T(x,y,·) = 0}. This is n₁ + n₂ − dim Z(T).
* **Slice rank** (Tao): the least r such that T is a sum of r tensors each of the form a ⊗ M, with a a vector in one mode and M a matrix in the other two.
* **Analytic rank** over a finite field E with |E| = q: AR_E(T) = −log_q bias(T), with bias(T) = E_{x,y,z} χ(T(x,y,z)) = q^{−(n₁+n₂)} #Z(T)(E) for a nontrivial additive character χ.
* Subrank Q and border subrank Q̲ are as usual. KMZ Theorem 4.1 gives Q ≤ Q̲ ≤ GR ≤ SR, and Lovett proves AR ≤ SR.
* For a graph G, τ(G) is the vertex cover number and ν(G) the matching number.

**Graph tensor.** Let G be a graph with a proper 3-colouring V(G) = V ⊔ H ⊔ D. The three colour classes are attached to modes 1, 2 and 3 respectively. Each edge e gets a fresh *private* index in the mode of the colour it does not meet. Index sets:

* mode 1: X = V ⊔ {π_e : e ∈ E(H,D)};
* mode 2: Y = H ⊔ {π_e : e ∈ E(V,D)};
* mode 3: Z = D ⊔ {π_e : e ∈ E(V,H)}.

Then

  T_G = Σ_{uv ∈ E(V,H)} e_u⊗e_v⊗e_{π_{uv}} + Σ_{uw ∈ E(V,D)} e_u⊗e_{π_{uw}}⊗e_w + Σ_{vw ∈ E(H,D)} e_{π_{vw}}⊗e_v⊗e_w.

Each edge of G gives one entry equal to 1. The entry sits at the two indices of its endpoints and at its private index. T_G is a 0/1 tensor of format (|V|+|E(H,D)|) × (|H|+|E(V,D)|) × (|D|+|E(V,H)|), and it can be written down in time linear in the size of G.

Notation: n₀ = |V| + |H| is the number of *vertex variables* x_u (u ∈ V) and y_v (v ∈ H). P = |E(V,D)| + |E(H,D)| is the number of *private variables* y_{π_{uw}} and x_{π_{vw}}. For S ⊆ V ⊔ H write c(S) = #{w ∈ D : N(w) ⊄ S}, where N(w) is the neighbourhood of w.

## 2. Theorem 1: GR(T_G) = SR(T_G) = τ(G)

**Theorem 1 (PROVED).** Let G have a proper 3-colouring as above. Over every algebraically closed field, of any characteristic,

  GR(T_G) = SR(T_G) = min_{S} (|S| + c(S)) = τ(G),

where the minimum is over subsets S ⊆ V ⊔ H that meet every edge of E(V,H).

*Proof.* **The equations.** The n₃ bilinear equations T_G(x,y,·) = 0 are of two kinds.

* For each edge uv ∈ E(V,H), with private index in mode 3: x_u y_v = 0.
* For each w ∈ D: L_w := Σ_{u ∈ N_V(w)} x_u · y_{π_{uw}} + Σ_{v ∈ N_H(w)} x_{π_{vw}} · y_v = 0.

Each private variable occurs in exactly one equation, namely L_w for the D-endpoint w of its edge. Distinct w therefore involve disjoint sets of private variables.

**Stratification.** For S ⊆ V ⊔ H let Z_S be the set of points of Z = Z(T_G) at which the vertex variables vanish exactly on S. These finitely many locally closed sets partition Z.

Z_S is empty unless S meets every edge of E(V,H), because x_u y_v = 0 requires u ∈ S or v ∈ S. Suppose S does meet every such edge. Fix vertex values with zero set exactly S; they form an open torus-type set U_S of dimension n₀ − |S|. In each L_w, the coefficient of a private variable is a vertex value x_u or y_v with u, v ∈ N(w). So L_w is a nonzero linear form in the private variables of w exactly when N(w) ⊄ S, and is identically zero otherwise. These forms involve disjoint variables, so the fibre of Z_S over each point of U_S is a linear subspace of codimension exactly c(S) in F̄^P. Hence Z_S is a vector bundle over U_S, irreducible of dimension (n₀ − |S|) + P − c(S).

The dimension of a finite union is the largest dimension of its pieces, and n₁ + n₂ = n₀ + P. Therefore

  GR(T_G) = min { |S| + c(S) : S ⊆ V ⊔ H meets E(V,H) }.

**This minimum equals τ(G).**

* Let C be a vertex cover of G and put S = C ∩ (V ⊔ H). Then S meets E(V,H). If N(w) ⊄ S, some edge wu has u ∉ C, so w ∈ C. Hence c(S) ≤ |C ∩ D| and |S| + c(S) ≤ |C|.
* Conversely, for an admissible S the set S ∪ {w ∈ D : N(w) ⊄ S} is a vertex cover of size |S| + c(S). Edges inside V ⊔ H are covered by S. An edge wu with w ∈ D is covered either by w or, when N(w) ⊆ S, by u ∈ S.

**Slice rank.** Let C be a minimum vertex cover. Assign each edge to one endpoint in C. For c ∈ C, the sum of the entries of the edges assigned to c has the form e_c ⊗ M_c, because every such entry has index c in the mode of c's colour. So SR(T_G) ≤ τ(G). Together with GR ≤ SR (KMZ Theorem 4.1) and GR = τ(G), this gives SR(T_G) = τ(G). ∎

## 3. Theorem 2: NP-hardness

**Lemma (Poljak 1974; proof included).** Let G'' be obtained from G by replacing every edge uv by a path u–a–b–v with new vertices a, b. Then τ(G'') = τ(G) + |E(G)|. Moreover G'' has the proper 3-colouring "old vertices ↦ D, a ↦ V, b ↦ H", which is computable in linear time.

*Proof.* Let C be a cover of G. For each edge uv with u ∈ C, add b to C (if instead only v ∈ C, add a). This covers all three edges of the path, so τ(G'') ≤ τ(G) + |E|.

Conversely, let C'' cover G'' and let C₀ = C'' ∩ V(G). Every path needs a or b. An edge with u, v ∉ C₀ needs both a and b. So |C''| ≥ |C₀| + |E| + (number of edges uncovered by C₀) ≥ τ(G) + |E|, since adding one endpoint of each uncovered edge to C₀ gives a cover of G.

The colouring is proper: the path edges u–a, a–b, b–v have colours D–V, V–H, H–D. ∎

**Theorem 2 (PROVED).** Fix any field F. The problem "given a 0/1 tensor T and an integer k, decide whether GR(T) ≤ k" is NP-hard under deterministic polynomial-time many-one reductions. The same holds for SR, and for any tensor invariant f with GR ≤ f ≤ SR pointwise.

*Proof.* Vertex cover is NP-complete (Karp 1972). Map (G, k) to (T_{G''}, k + |E(G)|). By the Lemma and Theorem 1,

  GR(T_{G''}) = SR(T_{G''}) = τ(G) + |E(G)|.

Entries 0 and 1 mean the same tensor over every field. ∎

Remarks.

* Slice rank was already known to be NP-hard: Bläser, Ikenmeyer, Lysikov, Pandey and Schreyer (SODA 2021), with an earlier unpublished argument of Sawin. Their proof is long. Here slice-rank hardness is a byproduct.
* The new point is the geometric rank. KMZ state that they "know of no hardness results for computing GR" (Section 2) and pose its complexity as the first open problem of Section 9. Koiran's PSPACE upper bound, and AM under GRH, still apply, so the complexity of geometric rank now lies between NP-hard and AM (under GRH).
* Equivalently: deciding dim Z ≥ d for a variety Z cut out by bilinear forms with 0/1 coefficients in two disjoint sets of variables is NP-hard. In Zuiddam's 2020 talk this was explicitly not known.

## 4. Theorem 3: inapproximability

**Theorem 3 (PROVED, using Alimonti–Kann).** There is ε₀ > 0 such that, unless P = NP, no polynomial-time algorithm approximates GR(T) within factor 1 + ε₀ on 0/1 tensors. The same holds for SR.

*Proof.* Vertex cover on cubic graphs is APX-complete (Alimonti and Kann, TCS 237, 2000). So there are ε₁ > 0 and a polynomial-time reduction producing cubic G and k for which it is NP-hard to tell τ(G) ≤ k from τ(G) > (1+ε₁)k.

In a cubic graph m = |E| ≤ 3τ(G). We may therefore assume m ≤ 3(1+ε₁)k; otherwise output a fixed no-instance. Then GR(T_{G''}) = τ(G) + m. The two cases give values ≤ k + m and > (1+ε₁)k + m. Their ratio is at least 1 + ε₁k/(k+m) ≥ 1 + ε₁/(4+3ε₁) =: 1 + ε₀. ∎

## 5. Theorem 4: analytic rank

**Theorem 4 (PROVED).** For every finite field F_q,

  #Z(T_G)(F_q) = Σ_{S} (q−1)^{n₀−|S|} · q^{P−c(S)},

where the sum is over S ⊆ V ⊔ H meeting every edge of E(V,H). Consequently

  τ(G) − n₀ log_q 2 ≤ AR_{F_q}(T_G) ≤ τ(G) − n₀ log_q(1 − 1/q).

Hence, given a 0/1 tensor T and m in unary, computing AR_{F_{2^m}}(T) to within additive error < 1/2 is NP-hard. The same holds over F_{p^m} for any fixed prime p.

*Proof.* The count is the F_q-point version of the stratification in Theorem 1. On the stratum S the vertex values range over (F_q^×)^{n₀−|S|}. The fibre is a subspace of F_q^P of codimension c(S), because the c(S) nonzero linear forms L_w involve disjoint variables.

For the bounds, recall n₁ + n₂ = n₀ + P and AR = n₀ + P − log_q #Z.

* Lower bound: each term is at most q^{n₀+P−(|S|+c(S))} ≤ q^{n₀+P−τ}, and there are at most 2^{n₀} terms.
* Upper bound: the term of an optimal S is at least (1−1/q)^{n₀} q^{n₀+P−τ}.

For the hardness, take q = 2^m with m ≥ 2n₀ + 2. Then n₀ log_q 2 = n₀/m < 1/2. Also −n₀ log_q(1−1/q) ≤ 2n₀/(q ln q) < 1/2. So τ(G) is the nearest integer to AR, and Theorem 2's reduction applies. Here n₀ is polynomial in |G|, so m is too. ∎

The formula also shows AR_{F_{q^m}}(T_G) → GR(T_G) as m → ∞. This is consistent with item 2 of the repository note AnalyticRankOfBilinearMaps, because every top component here is a coordinate-defined bundle, rational over the prime field.

## 6. Theorem 5: the lim sup / lim inf gap over the primes

KMZ Theorem 8.1 proves lim inf_p AR(T_p) = GR(T) for every tensor T over Z, where T_p is the reduction mod p. Their fourth open problem in Section 9 asks for the largest possible gap between lim inf_p AR(T_p) and lim sup_p AR(T_p).

**Theorem 5 (PROVED).** Let K = Z[i] with conjugation σ. Define the integer tensor B: K² × K² → K² (8 × 8 × 8 over Z, basis 1, i) by

  B((λ,γ),(u,v)) = (λv, λu + γ·σ(v)).

For odd p,

  #Z(B_p)(F_p) = 2p⁵ + 3p⁴ − 6p³ + 2p²  if p ≡ 1 (mod 4),
  #Z(B_p)(F_p) = 3p⁴ − 2p²              if p ≡ 3 (mod 4).

Hence GR(B) = 3, AR(B_p) → 3 along p ≡ 1 (mod 4) and AR(B_p) → 4 along p ≡ 3 (mod 4).

For the direct sum B^{⊕k}, GR = 3k, lim inf_p AR = 3k and lim sup_p AR = 4k. The gap equals GR/3 and is unbounded. For every 3-tensor over Z the gap is at most GR(T), because AR_{F_p} ≤ 2·GR (Baily–Lampert, as cited in the repository note AnalyticRankOfBilinearMaps, Theorem 5) and lim inf = GR.

*Proof.* Count pairs ((λ,γ),(u,v)) over F_p with B = 0.

**Case p ≡ 3 (mod 4).** K ⊗ F_p = F_{p²} =: E, and σ becomes the Frobenius v ↦ v^p.

* λ ≠ 0: the first equation gives v = 0, then λu = 0 gives u = 0. Count (p²−1)p².
* λ = 0, γ ≠ 0: v = 0 and u is free. Count (p²−1)p².
* λ = γ = 0: everything is free. Count p⁴.

Total 3p⁴ − 2p², so AR = 8 − log_p(3p⁴ − 2p²) → 4.

**Case p ≡ 1 (mod 4).** Choose ι ∈ F_p with ι² = −1. The coordinates a₀ + a₁i ↦ (a₀ + ιa₁, a₀ − ιa₁) are invertible because the determinant is −2ι ≠ 0. They split K ⊗ F_p = F_p × F_p, and σ swaps the two factors. The equations become

  λ₁v₁ = 0, λ₂v₂ = 0, λ₁u₁ + γ₁v₂ = 0, λ₂u₂ + γ₂v₁ = 0.

These are linear in (u,v) with a 4 × 4 coefficient matrix. Its rank is 4 if λ₁λ₂ ≠ 0. It is 2 if exactly one λ_j is zero. If λ = 0, it is [γ₁≠0] + [γ₂≠0]. Summing p^{4−rank}:

  (p−1)²p² + 2(p−1)p⁴ + (p⁴ + 2(p−1)p³ + (p−1)²p²) = 2p⁵ + 3p⁴ − 6p³ + 2p².

So AR → 3. The same split computation over C has top term of degree 5, so dim Z = 5 and GR(B) = 3. This also agrees with KMZ Theorem 8.1.

For direct sums, Z(B^{⊕k}) = Z(B)^k, so AR is additive. GR is additive by KMZ Lemma 4.3. ∎

The mod-p reduction for p ≡ 3 (mod 4) is, after identifying K ⊗ F_p with F_{p²}, the 4 × 4 × 4 F_p-tensor of Theorem 3 in the repository note AnalyticRankOfBilinearMaps. What is new here is the lift to Z through the Gaussian integers. Inert and split primes play the roles of odd and even extension degrees, which is exactly what KMZ's question over Z requires.

## 7. Item 6: subrank of graph tensors

**Proposition (PROVED).** ν(G) ≤ Q(T_G) ≤ Q̲(T_G) ≤ τ(G).

*Proof.* Let M be a matching of G. Restrict each mode to the indices of the endpoints of M and the private indices of M. Consider an entry of T_G inside this box, coming from an edge e. Its private index must be a private index of M, because private indices are distinct from vertex indices and from each other. So e ∈ M. The restriction is therefore the diagonal tensor of size |M|. The upper bound is Theorem 1 with KMZ Theorem 4.1. ∎

The left inequality can be an equality while τ > ν. For the triangle (one vertex of each colour), T_G is the W-tensor e₀e₀e₁ + e₀e₁e₀ + e₁e₀e₀. Its border subrank is 1, since the GL₂³-orbit of the unit tensor ⟨2⟩ is dense and W lies in its boundary. But τ = 2. So these instances do not by themselves prove hardness of border subrank.

There is also a general obstruction. A reduction that pins subrank between a packing number and a covering number cannot prove NP-hardness unless NP = coNP, because the problem would then have certificates on both sides. Hardness of (border) subrank needs a non-combinatorial upper bound.

## What is new relative to the sources

1. Exact computation GR(T_G) = SR(T_G) = τ(G) for graph tensors. New, and not in KMZ, BILPS or Chen–Ye.
2. NP-hardness of geometric rank. This answers KMZ Section 9, open problem 1, still open in Chen–Ye 2025 Remark 6.18. Slice-rank hardness, known from BILPS 2021, gets a short proof.
3. Constant-factor inapproximability of GR and SR. Not found in the sources.
4. Exact kernel point count for T_G, and NP-hardness of additive-1/2 approximation of analytic rank over F_{2^m}. New.
5. An integer tensor family with lim sup_p AR − lim inf_p AR = GR/3, and the general bound ≤ GR. This answers KMZ Section 9, open problem 4, up to the constant. It lifts the F_q oscillation of the repository note AnalyticRankOfBilinearMaps to Z via Z[i].
6. The sandwich ν ≤ Q ≤ Q̲ ≤ τ for graph tensors, and the NP ∩ coNP obstruction for combinatorial sandwiches. A small observation.

## Enumeration-only data

`checks.cpp` (C++17, g++ -O2, about 20 s):

* For 337 random properly 3-coloured graphs with at most 9 vertices and at most 11 tensor variables, it compares a brute-force count of #Z(T_G)(F_q), for q = 2 and 3, with the formula of Theorem 4. It also compares min_S(|S| + c(S)) with a brute-force τ(G). There were 0 mismatches.
* For the tensor B of Theorem 5, it compares a brute-force #Z(B_p)(F_p) with the formulas at p = 3, 5, 7, 11, 13. All match: 225, 7425, 7105, 43681, 815425.

These checks support the proofs above. They are not part of them.

## Open questions

1. **Border subrank.** Is deciding Q̲(T) ≥ r NP-hard, and is subrank Q? By item 6 this needs an upper-bound technique finer than slice rank or geometric rank on the yes/no instances. Is Q̲(T_G) = ν(G) for every properly 3-coloured graph?
2. **Fixed field.** Is computing AR_{F_q}(T) exactly, or within additive error 1/2, NP-hard for fixed q (for example q = 2)? Theorem 4 needs q ≥ 4^{n₀}. Is the exact count #Z(T)(F_2) #P-hard? It is a weighted count of partial vertex covers.
3. **Upper bound.** Is deciding GR(T) ≤ k in NP, or is it hard for a class above NP, for example under randomized reductions? Is it in NP for tensors with a fixed third dimension?
4. **Higher order.** For k-tensors, is computing partition rank and k-geometric rank NP-hard? A higher-order graph tensor with hyperedge-private indices is the natural candidate, but strata no longer split into disjoint linear forms.
5. **The gap constant.** What is sup_T (lim sup_p AR(T_p) − GR(T))/GR(T) over integer 3-tensors? Theorem 5 gives at least 1/3 and the Baily–Lampert bound gives at most 1. Can a Galois-twisted family with larger cyclic Galois group beat 1/3? The degree-k family of the repository note AnalyticRankOfBilinearMaps, item 4, also tends to 1/3.
