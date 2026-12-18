# Subrank is NP-hard, and the gap between subrank and border subrank is NP-hard to detect

## Headline

**Over every field, deciding whether the subrank of a 3-tensor is at least r is NP-hard. The hard instances are tensors with entries in {0, ±1} whose slices are symmetric. The problem is NP-complete over every finite field.** On the hard instances, border subrank, geometric rank and slice rank all equal the full dimension n. Only the subrank changes: it is n on yes instances and n − 1 on no instances. So deciding whether Q(T) = Q̲(T) (de-bordering) is NP-hard too, and no invariant that lies between border subrank and slice rank can decide subrank.

The proof turns subrank into a question about rank-one matrices. A tensor of format n × n × c has subrank n exactly when its slice span contains n rank-one matrices whose left vectors form a basis and whose right vectors form a basis (a "frame"). A linear section of symmetric matrices then encodes multicoloured cliques.

Status: informal write-up for review, not independently audited. The upper bound on no instances is algebraic, not a covering number, which clears the barrier recorded in GeometricRankIsNPHard, item 6.

**Correction (priority).** An earlier version of this note said NP-hardness of subrank was new and that hardness of border subrank was open. Both statements were wrong, because earlier repository notes already prove them:
- DiagonalTensorComplexity (Subrank.md, Theorem 1) reduces graph 3-colourability to binary n × n × M tensors with symmetric slices. On yes instances Q = n over every field. On no instances Q̲ < n over every algebraically closed field, in every characteristic. So border subrank is NP-hard over C and over the algebraic closure of each prime field, and ordinary subrank is NP-hard over every fixed field.
- WitnessComplexity (Subrank.md) and TensorThresholdsAndRecovery (Adjacent.md) show more: the subrank threshold over a fixed field is polynomial-time equivalent to feasibility of integer polynomial systems over that field (Hexagon 2612.02495).
- Theorem A below is therefore a new proof of a known result, by a different gadget (frames and multicoloured cliques). What remains new here is Theorem B (NP-hardness of deciding Q = Q̲ on instances with Q̲ = GR = SR = n), the initial-frame criterion and the example W₀, and Proposition 6.
- The literature searched was Kopparty–Moshkovitz–Zuiddam (arXiv 2002.09472), Derksen–Makam–Zuiddam (arXiv 2205.15168), Chen–Ye (arXiv 2506.16132) and Biaggi–Chang–Draisma–Rupniewski (arXiv 2402.10674). None of them contains a hardness result.
- A one-chart strengthening of the feasibility equivalence is in SubrankIsPolynomialFeasibilityInOneChart.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Frame criterion: for T ∈ F^n⊗F^n⊗F^c, Q_F(T) ≥ n iff the span of the third slices contains rank-one matrices x_1y_1^T, …, x_ny_n^T with (x_k) and (y_k) both bases of F^n | PROVED |
| 2 | For the section W(G) built from a multicoloured-clique instance G, the projective rank-one points are exactly e_0, the singletons e_0+e_i (i ≠ π) and the transversal cliques, over every field. They span F^n iff G has a multicoloured clique | PROVED |
| 3 | **Theorem A.** For every field F, deciding Q_F(T) ≥ r is NP-hard, already for r = n on n × n × c tensors with entries in {0,±1} and symmetric third slices. It is NP-complete over every finite field. On the instances, Q = n on yes and Q = n − 1 on no. (Known earlier: DiagonalTensorComplexity Subrank.md Theorem 1; this is a different proof) | PROVED |
| 4 | **Theorem B.** On the same instances Q̲ = GR = SR = n always. Hence deciding Q(T) = Q̲(T) is NP-hard, and so is deciding Q(T) ≥ r under the promise Q̲(T) ≥ r | PROVED |
| 5 | Initial-frame criterion: a sufficient condition for Q̲ = n. An explicit 3×3×3 tensor whose slice span contains no rank-one matrix over any field, yet Q̲ = 3 > Q. So rank-one sections cannot bound border subrank | PROVED |
| 6 | For the 5-cycle graph tensor of GeometricRankIsNPHard, Q(T_{C₅}) = 2 = ν < τ = 3 | PROVED |
| 7 | Is Q̲(T_G) = ν(G) for graph tensors? Is GR ≤ k in NP? (Q̲(T) ≥ r is already NP-hard over algebraically closed fields: DiagonalTensorComplexity Subrank.md Theorem 1) | OPEN |

---

## 0. Definitions

F is any field. For T ∈ F^{n₁}⊗F^{n₂}⊗F^{n₃} and A ∈ F^{r×n₁}, B ∈ F^{r×n₂}, C ∈ F^{r×n₃}, write (A,B,C)·T = Σ T_{ijl} Ae_i ⊗ Be_j ⊗ Ce_l. The unit tensor is ⟨r⟩ = Σ_{k≤r} e_k⊗e_k⊗e_k.

* The **subrank** Q_F(T) is the largest r with ⟨r⟩ = (A,B,C)·T for some A, B, C over F (Strassen).
* The **border subrank** Q̲(T) is the largest r such that ⟨r⟩ = lim_{t→0} (A_t,B_t,C_t)·T. Here A_t, B_t, C_t are matrices over F[t, t^{-1}] and the limit exists entrywise. Over C this agrees with the Zariski or Euclidean orbit-closure definition.
* GR is geometric rank (Kopparty–Moshkovitz–Zuiddam, Definition 2.1). SR is slice rank. KMZ Theorem 4.1 gives Q ≤ Q̲ ≤ GR ≤ SR ≤ min(n₁,n₂,n₃).

Write T_l (l = 1..c) for the third slices of T ∈ F^n⊗F^n⊗F^c, viewed as n×n matrices, and S(T) = span_F{T_l}. Conversely, for a subspace W ⊆ F^{n×n} with a spanning list M_1..M_c, T_W denotes the tensor with third slices M_l. A different spanning list changes T_W only by an invertible map on the third factor plus zero padding, which leaves Q, Q̲, GR and SR unchanged.

## 1. The frame criterion

**Proposition 1 (PROVED).** Let T ∈ F^n⊗F^n⊗F^c. Then Q_F(T) ≥ n iff S(T) contains n rank-one matrices x_1y_1^T, …, x_ny_n^T with x_1..x_n a basis of F^n and y_1..y_n a basis of F^n.

*Proof.* (⇒) Suppose (A,B,C)·T = ⟨n⟩ with A, B ∈ F^{n×n} and C ∈ F^{n×c}. The first flattening of the result is A·T_{(1)}·(B⊗C)^T. It has rank n, so A is invertible, and likewise B. The k-th third slice of the result is Σ_l C_{kl} A T_l B^T = E_kk. Hence Σ_l C_{kl}T_l = A^{-1}e_k (B^{-1}e_k)^T ∈ S(T). The columns of A^{-1} and of B^{-1} are bases.

(⇐) Let X = [x_1 … x_n] and Y = [y_1 … y_n], both invertible, and write x_ky_k^T = Σ_l C_{kl}T_l. Then (X^{-1}, Y^{-1}, C)·T has k-th slice X^{-1}x_ky_k^TY^{-T} = E_kk, so it equals ⟨n⟩. ∎

**Symmetric slices.** If S(T) consists of symmetric matrices, a nonzero rank-one element xy^T is symmetric, so x_iy_j = x_jy_i for all i, j. Then y is proportional to x in any field, and the element is λzz^T. So Q_F(T) = n iff S(T) contains n matrices z_kz_k^T with z_1..z_n a basis.

## 2. The linear section W(G)

**Source problem.** MULTICOLOURED CLIQUE: given a graph G whose vertex set is partitioned into m ≥ 2 classes V_1..V_m, decide whether G has a clique with exactly one vertex in each class. It is NP-complete. To reduce CLIQUE(H, m), take V_t = V(H) × {t} and join (u,t) to (v,s) iff t ≠ s and uv ∈ E(H). We may delete edges inside classes.

We may also assume that every two classes are joined by at least one edge. Otherwise the answer is no, and we output the fixed no instance with classes {a₁,a₂}, {b}, {c} and edges a₁b, a₂c, bc, which has no multicoloured clique.

**The graph A.** Add a new vertex π adjacent to every vertex of G. Its parts are P_1 = {π} and P_{t+1} = V_t for t = 1..m. Put k = m + 1 ≥ 3 and a = |V(A)|. Every part is an independent set. A **transversal clique** is a clique with one vertex in every part. The transversal cliques of A are exactly the sets {π} ∪ K with K a multicoloured clique of G.

**The space.** Index symmetric matrices of size n := a + 1 by {0} ∪ V(A). For parts P_t ≠ P_u, the block sum is B_{tu}(M) = Σ_{i∈P_t, j∈P_u} M_{ij}. Define W = W(G) ⊆ Sym_n(F) by

 (i) M_ii = M_0i for all i ∈ V(A);
 (ii) M_ij = 0 for all distinct non-adjacent i, j ∈ V(A);
 (iii) B_{tu}(M) = M_{0π} for all 1 ≤ t < u ≤ k.

Each block {t,u} contains an edge; for each block choose a reference edge ρ_{tu} in it. Write Sym(E_ij) = E_ij + E_ji. An explicit basis of W, with entries in {0, ±1}, is:

* E_00;
* (e_0+e_i)(e_0+e_i)^T for every i ≠ π;
* Sym(E_e) − Sym(E_{ρ_{tu}}) for every non-reference edge e in each block {t,u};
* (e_0+e_π)(e_0+e_π)^T + Σ_{t<u} Sym(E_{ρ_{tu}}).

To see this, put u_i = M_ii = M_0i and v_e = M_ij for an edge e = ij. By (i) and (ii), W is parametrised by M_00, the u_i and the v_e, subject to the C(k,2) equations Σ_{e∈E(P_t,P_u)} v_e = u_π. Each of these equations involves its own reference variable, and the list above is the resulting basis. So dim W = a + 1 + |E(A)| − C(k,2).

Let T(G) = T_W ∈ F^n⊗F^n⊗F^{dim W}, with this basis as its third slices. It is computable in polynomial time, and the same integer tensor is used over every field.

**Proposition 2 (PROVED; any field F).** The nonzero z ∈ F^n with zz^T ∈ W are, up to scalars, exactly:

* e_0;
* e_0 + e_i with i ≠ π;
* (1, χ_S) with S a transversal clique of A.

Consequently the vectors z with zz^T ∈ W span F^n iff G has a multicoloured clique. If not, they span exactly the hyperplane H = {z : z_π = 0}.

*Proof.* Let zz^T ∈ W with z ≠ 0. Condition (i) gives z_i² = z_0z_i. If z_0 = 0, every z_i is 0, which is impossible. Scale so that z_0 = 1. Then each z_i ∈ {0,1}, and z = (1, χ_S) for a set S. By (ii), S is a clique.

Put s_t = |S ∩ P_t|. Since parts are independent, s_t ∈ {0,1}, and B_{tu}(zz^T) = s_ts_u exactly as elements of F. Condition (iii) reads s_ts_u = s_1 for all t < u.

* If s_1 = 0, every product s_ts_u vanishes, so at most one s_t equals 1, and it is not s_1. Hence S = ∅ or S is a singleton other than {π}.
* If s_1 = 1, every product equals 1, so S is a transversal clique.

Conversely, each listed vector satisfies (i)–(iii). For a singleton or ∅ all block sums and M_{0π} vanish; for a transversal clique all of them equal 1.

For the span: e_0 and e_0+e_i (i ≠ π) are a independent vectors in H, and dim H = a, so they span H. Every transversal clique contains π, so its vector has z_π = 1 ∉ H. ∎

## 3. Theorem A: subrank is NP-hard

**Theorem A (PROVED).** Fix any field F. Given a tensor T with entries in {0, ±1} and an integer r, deciding Q_F(T) ≥ r is NP-hard under deterministic polynomial-time many-one reductions. This holds already for r = n on n × n × c tensors with symmetric third slices. On the instances produced, Q_F(T) = n if G has a multicoloured clique and Q_F(T) = n − 1 otherwise. Over a finite field the problem is in NP, hence NP-complete.

*Proof.* Map G to (T(G), n).

* Yes instance: by Proposition 2 there are n linearly independent z_k with z_kz_k^T ∈ W. By Proposition 1 with its symmetric remark, Q_F(T(G)) = n.
* No instance: every rank-one element of W is λzz^T with z ∈ H, so no frame exists, and Q_F(T(G)) ≤ n − 1 by Proposition 1. In fact Q = n − 1. Take the a independent vectors z_k ∈ H from Proposition 2. Let A = B: F^n → F^{n−1} send z_k to e_k and e_π to 0. Let row k of C express z_kz_k^T in the basis of W. Then (A,B,C)·T(G) has slices Az_kz_k^TA^T = E_kk.

This holds over every field because the rank-one classification is field-independent and the yes frames are 0/1 vectors. Over F_q a certificate (A, B, C) has polynomial size and is checked by matrix multiplication. ∎

Remarks.

* **The upper bound is algebraic.** GeometricRankIsNPHard, item 6, observed that a hardness proof cannot pin subrank between a packing number and a covering number without forcing NP = coNP. Here the no-side bound comes from classifying every rank-one point of a linear section, which is a global algebraic argument with no short certificate. So that obstruction does not apply.
* **Other fields.** Over C the problem lies in the existential theory of C, so in PSPACE and in AM under GRH (Koiran). Over R it lies in ∃R. Over Q it is an existential sentence over Q, and its decidability is open. Exact NP membership over infinite fields is open.

## 4. Theorem B: the subrank / border-subrank gap is NP-hard to detect

**Theorem B (PROVED).** For every instance T(G) above, Q̲(T(G)) = GR(T(G)) = SR(T(G)) = n. Consequently, over every field:

1. deciding Q(T) = Q̲(T) is NP-hard;
2. deciding Q(T) ≥ r is NP-hard even under the promise Q̲(T) ≥ r;
3. no tensor invariant f with Q̲ ≤ f ≤ SR separates yes from no instances. This includes geometric rank and Derksen's G-stable rank.

*Proof.* Since Q̲ ≤ GR ≤ SR ≤ n, it suffices to show Q̲ ≥ n.

Use the basis b = (z_1, …, z_{n−1}, e_π) of F^n, where z_1..z_{n−1} are the vectors e_0 and e_0+e_i (i ≠ π), which span H. Let φ be the coordinate functional of the last basis vector. It vanishes on H and φ(e_π) = 1, so φ = e_π^*.

The last basis element M* of W has M*_{ππ} = 1. Its coefficient matrix in the basis b therefore has (n,n) entry φ^T M* φ = 1. In b-coordinates set A_t = B_t = diag(1, …, 1, t^{-1}). Take as slices z_kz_k^T for k < n, which become E_kk and are unchanged by A_t, B_t, together with t²M*. The entries of t²·A_tM*B_t^T at positions (i,j) with i, j < n are multiplied by t². Those at (i,n) and (n,j) are multiplied by t. The (n,n) entry stays 1. So the limit as t → 0 is E_nn, and the limiting tensor is ⟨n⟩.

Then (1) and (2) follow from Theorem A, because yes instances have Q = Q̲ = n and no instances have Q = n − 1 < Q̲. For (3), any such f equals n on every instance. ∎

So the NP-hardness of subrank comes entirely from the difference between restriction and degeneration. Every polynomial-time upper bound that also bounds border subrank is useless on these instances.

## 5. Why rank-one sections cannot decide border subrank

**Proposition 5a (initial-frame criterion; PROVED).** Let W ⊆ F^{n×n}. Suppose there are bases of the row and column spaces, integer weights α, β ∈ Z^n, and elements M_1..M_n ∈ W, such that in these bases (M_k)_{kk} ≠ 0 and every other nonzero entry (i,j) of M_k has α_i + β_j > α_k + β_k. Then Q̲(T_W) ≥ n.

*Proof.* Put A_t = diag(t^{α_i}), B_t = diag(t^{β_j}), and scale the slice M_k by t^{−α_k−β_k}/(M_k)_{kk}. Every entry other than (k,k) acquires a positive power of t. So the slices tend to E_kk, and the tensor tends to ⟨n⟩. Theorem B is the case of weights (0, …, 0, −1) on both sides. ∎

**Proposition 5b (PROVED).** Let

 W₀ = { [[a,0,0],[a+c,b,0],[b,a,c]] : a,b,c ∈ F } ⊆ F^{3×3}.

Over every field, W₀ contains no matrix of rank one, so Q(T_{W₀}) ≤ 2. But Q̲(T_{W₀}) = 3.

*Proof.* Rows of a general element are (a,0,0), (a+c,b,0) and (b,a,c).

* If c ≠ 0, only the third row has a nonzero last entry, so rank 1 forces rows 1 and 2 to vanish. Then a = 0 and a + c = 0, which contradicts c ≠ 0.
* If c = 0 and a ≠ 0, rows 1 and 3 are (a,0,0) and (b,a,0), which are independent.
* If c = a = 0 and b ≠ 0, the rows (0,b,0) and (b,0,0) are independent.

So there is no rank-one element, and Proposition 1 gives Q ≤ 2.

For the border subrank, take M_1 = E_11+E_21+E_32 (a = 1), M_2 = E_22+E_31 (b = 1) and M_3 = E_33+E_21 (c = 1). Use weights α = (0,1,2) and β = (2,1,0). Diagonal positions have weight 2. The off-diagonal positions used have weights w(2,1) = 3, w(3,2) = 3 and w(3,1) = 4, all larger than 2. Proposition 5a applies. ∎

Consequence. A no instance whose section has no rank-one points at all can still have full border subrank. A border analogue of Theorem A therefore needs an obstruction to initial frames in every basis and every weighting, not just to frames. A natural candidate is SL-instability of every n-dimensional compression: if (I,I,C)·T is in the SL_n³ null cone for every C, then Q̲(T) < n, because invariants that do not vanish on ⟨n⟩ would vanish on the whole orbit closure.

## 6. A small case of the graph-tensor question

**Proposition 6 (PROVED).** Colour C₅ = v₁v₂v₃v₄v₅ with v₁, v₃ ↦ V, v₂, v₄ ↦ H and v₅ ↦ D. Then the graph tensor of GeometricRankIsNPHard has Q(T_{C₅}) = 2 = ν(C₅) < τ(C₅) = 3.

*Proof.* The modes are X = (v₁, v₃, π₄₅), Y = (v₂, v₄, π₅₁) and Z = (v₅, π₁₂, π₂₃, π₃₄), so the format is 3 × 3 × 4. The third-slice span is {[[a,0,d],[b,c,0],[0,d,0]]}.

* If d ≠ 0, rows 1 and 3 are (a,0,d) and (0,d,0), which are independent. So every rank-one element has d = 0.
* Then its column space lies in span(e₁, e₂), so no frame exists, and Proposition 1 gives Q ≤ 2.

The matching lower bound ν ≤ Q is GeometricRankIsNPHard, item 6. ∎

## What is new relative to the sources

1. The frame criterion (Proposition 1) is elementary. We did not find it stated as a criterion for full subrank.
2. The rank-one section W(G) with block-sum constraints, valid in every characteristic, is new. It adapts the rank-one-section idea of the repository note GeometryForecasts/Border.md (border rank) to subrank, with a simpler gadget: a universal vertex replaces the two copies and the selector.
3. NP-hardness of subrank (Theorem A) is NOT new. It was proved earlier in DiagonalTensorComplexity (Subrank.md, Theorem 1), and in the stronger form "equivalent to polynomial feasibility" in WitnessComplexity and TensorThresholdsAndRecovery. KMZ, DMZ, Chen–Ye and Biaggi et al. give no hardness result. GeometricRankIsNPHard listing it as open was itself an oversight. The frame/multicoloured-clique proof is new.
4. NP-hardness of deciding Q = Q̲, with Q̲ = GR = SR on all instances (Theorem B), is new.
5. The initial-frame criterion is a special case of standard one-parameter-subgroup degenerations. The rank-one-free example W₀ with Q̲ = 3 is new to our files and explains why the method of Theorem A stops at subrank.
6. Q(T_{C₅}) = ν: a small new data point for the open question of GeometricRankIsNPHard.

## Enumeration-only data

`checks.cpp` (C++17, g++ -O2, under one second). These checks support Propositions 2 and 5b; they are not part of the proofs.

* For 360 random multicoloured instances over F₂, F₃ and F₅ (n ≤ 11; 280 yes and 80 no), it enumerates every projective z ∈ F_p^n with zz^T ∈ W(G). The set always equals the predicted set e_0, singletons other than π, and transversal cliques: 0 mismatches. The criterion "rank of the span = n iff a multicoloured clique exists" also gave 0 mismatches.
* For W₀, it finds no matrix of rank ≤ 1 other than 0 over F₂, F₃, F₅, F₇ and F₁₁.

## Open questions

1. **Border subrank by frames.** Deciding Q̲(T) ≥ r is already NP-hard over algebraically closed fields (DiagonalTensorComplexity, Subrank.md, Theorem 1). The open question here is whether the frame method itself can prove it. By Theorem B, the instances must stop no instances from having initial frames (Proposition 5a), and not only frames. Is there a section W(G) whose generic n-dimensional compressions lie in the SL_n³ null cone exactly on no instances?
2. **Full border subrank.** For T ∈ F^n⊗F^n⊗F^c, is "Q̲(T) = n" characterised by initial frames in some bases and weights, as in Proposition 5a? The generalised Hilbert–Mumford criterion of Biaggi–Chang–Draisma–Rupniewski (arXiv 2402.10674, Proposition 6) gives a common limit with a translate of ⟨n⟩, which is weaker. Is "Q̲(T) = n" decidable in polynomial time?
3. **Graph tensors.** Is Q(T_G) = ν(G), and is Q̲(T_G) = ν(G), for every properly 3-coloured G? Proposition 6 settles C₅ for Q.
4. **Approximation.** Is subrank NP-hard to approximate within a constant factor? Theorem A separates only n from n − 1. Block-diagonal sums of instances give an AND of instances, not a gap.
5. **Upper complexity.** Is Q_C(T) ≥ r in NP? Is GR ≤ k in NP? Both are open. GR ≤ k is NP-hard and lies in AM under GRH.
