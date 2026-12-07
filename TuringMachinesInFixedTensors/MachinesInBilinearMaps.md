# S-machines inside one explicit bilinear map over Z

## Summary

1. The configuration space can be a direct sum V_0 = ⊕_i Q^{Q_i} ⊕ M_2(Q)^{n'}, of dimension Σ|Q_i| + 4n' (linear in the machine). A tensor-product version of dimension ∏|Q_i|·4^{n'} is also correct.
2. General Linear Realisation Lemma (PROVED, any field): for any finite family (S_g, g) with g injective on S_g and (V_0, id) in the family, B(u,(a,b)) = (u_g∧a, (g u_g)∧b)_g on ⊕S_g × V_0² is concise, and rook distance between pure vertex points equals the distance in the graph Σ: [α]_L — [gα]_R, α ∈ S_g. Mixed vertices and multi-component u are handled exactly (no spurious edges); mixed endpoints add ≤ 2.
3. Every S-machine 𝒮 sits distance-exactly in one explicit concise bilinear map B_𝒮 over Z: d_B(m_W, m_W') = 2⌈d_𝒮(W,W')/2⌉ over every field of characteristic 0, and the rook component of a mark is described completely (Thm M-A, PROVED). Marks m_W are explicit integer vectors of bit length O(|W|).
4. Consequences (PROVED MODULO SBR Prop. 4.1 and Lemma 3.1, exactly as in TimeFaithfulMachines Thm B): for a universal NTM, rook distance ≍ (T_M(u)+|u|)^3 per input; rook connectivity is c.e.-complete, bounded rook distance NP-complete (unary bound) and NEXP-complete (binary bound), for ARBITRARY rational inputs given as integer vectors in binary — no input restriction.
5. Characteristic p: the component of every mark is finite, of size ≤ 2∏|Q_i|·(p³−p)^{n'}; distances collapse to a constant, d_p ≤ min(d_0, C_p), and all three problems become decidable (linear time for fixed p on marks). Whether marks always connect mod p is OPEN.

---

## 0. Conventions

- K is a field. For a bilinear B: U × V → W the rook graph G_B is bipartite on P(U) ⊔ P(V) with [u] — [v] iff B(u,v) = 0. Points of P(V) are *vertex points*. The *rook distance* d_B(p,q) of vertex points is the least m such that there is a path p = v_0, u_1, v_1, …, u_m, v_m = q (so the G_B-distance is 2m); ∞ if none. By LowOrderTensors Lemma 0 this is the least number of lines in a chain of lines on X_B ⊂ P(U⊗V) joining the Segre points of (u_1,p) and (u_m,q) up to ±1; we work with d_B throughout.
- For v = (a,b) ∈ V_0 ⊕ V_0, v ≠ 0: supp(v) = {[a]_L if a ≠ 0} ∪ {[b]_R if b ≠ 0} ⊂ P(V_0)_L ⊔ P(V_0)_R. v is *pure* if |supp v| = 1, *mixed* otherwise. A pure point (α,0) is identified with [α]_L, (0,β) with [β]_R.
- S-machines: SBR §4, the arXiv source of math/9811105 lines 1515–1600, checked directly. Hardware Q_1,…,Q_{n+1} (disjoint state sets), Y_1,…,Y_n. Admissible word W = q_1u_1q_2⋯u_nq_{n+1}, u_j ∈ F(Y_j) reduced. A rule τ = [U_1→V_1,…,U_m→V_m] with U_i = q_{ℓ}u_ℓq_{ℓ+1}⋯q_{r} (starts with a Q_ℓ-letter, ends with a Q_r-letter, ℓ = ℓ(i) ≤ r = r(i)), r(i) < ℓ(i+1), V_i = x_i q'_ℓ u'_ℓ ⋯ q'_r y_i with x_i a word over Y_{ℓ−1}^{±}, y_i over Y_r^{±} (x_1 empty if ℓ(1) = 1, y_m empty if r(m) = n+1). τ applies to W iff every U_i is a subword of W. Since W contains exactly one letter of each Q_i, in order, this holds iff the state letters of W in Q_ℓ,…,Q_r are those of U_i and each *inner* sector u_j (ℓ ≤ j < r) of W equals the fixed word of U_i exactly. Application replaces U_i by V_i and freely reduces (line 1568). τ^{-1} (lines 1580–1584) has the same (ℓ(i), r(i)), with U-parts q'_ℓ⋯q'_r, x_i^{-1}, y_i^{-1}. Machines are symmetric (line 1597). d_𝒮 is the least number of rule applications.
- ρ_j: F(Y_j) → SL_2(Z), the i-th letter ↦ U^iVU^{-i}, U = (1 3; 0 1), V = (1 0; 3 1); faithful (paper source of 2612.00619 lines 1200–1206, ping-pong). F(Y_j) is torsion-free, so −I ∉ ρ_j(F(Y_j)): ρ(w) = −I gives ρ(w²) = I, w² = 1, w = 1, ρ(w) = I.

---

## 1. Linear Realisation Lemma (PROVED, every field)

**Data.** V_0 a K-space, dim V_0 ≥ 2. A finite index set 𝒢 and, for g ∈ 𝒢, a subspace S_g ≤ V_0 and a linear map g: V_0 → V_0 such that

 (G1) g is injective on S_g;
 (G2) some element, written id, has S_id = V_0 and acts as the identity.

Put U = ⊕_{g∈𝒢} S_g, V = V_0 ⊕ V_0, W = ⊕_{g∈𝒢}(Λ²V_0 ⊕ Λ²V_0) and

 **B(u,(a,b)) = ( u_g ∧ a , (g u_g) ∧ b )_{g∈𝒢}.**

Σ is the graph on P(V_0)_L ⊔ P(V_0)_R with edges [α]_L — [gα]_R for g ∈ 𝒢, α ∈ S_g∖0 (well defined by G1). Π is the graph on vertex points with p ~ q iff p ≠ q and supp p ∪ supp q is contained in one Σ-edge.

**Lemma 1.** For nonzero u ∈ U and v = (a,b) ≠ 0:
(a) B(u,v) = 0 ⟺ for every g with u_g ≠ 0: a ∈ ⟨u_g⟩ and b ∈ ⟨g u_g⟩.
(b) For vertex points p ≠ q there is u adjacent to both ⟺ p ~_Π q. Hence **d_B = d_Π** on vertex points.
(c) If p ≠ q are pure, d_B(p,q) = d_Σ(supp p, supp q). In general, with δ = min d_Σ(z,z') over z ∈ supp p, z' ∈ supp q: δ ≤ d_B(p,q) ≤ δ + 2. Every shortest rook path has pure interior vertex points.
(d) A mixed v with supp v not a Σ-edge is isolated. A u adjacent to some vertex point is adjacent exactly to the nonzero points of a subspace A_u ⊕ B_u with A_u = ∩_{u_g≠0}⟨u_g⟩, B_u = ∩_{u_g≠0}⟨g u_g⟩ (each of dimension ≤ 1), so all its neighbours lie on one projective line whose support is contained in a Σ-edge.
(e) B is 1- and 2-concise; replacing W by the span of B(U,V) makes it concise without changing Z_B.

*Proof.* (a) x ∧ y = 0 iff x, y are linearly dependent; g u_g ≠ 0 by (G1).
(b) ⇐: let supp p ∪ supp q ⊂ {[α]_L, [gα]_R}, α ∈ S_g∖0. Then u = α e_g (α in slot g) is adjacent to every (a,b) with a ∈ ⟨α⟩, b ∈ ⟨gα⟩ by (a), in particular to p and q. ⇒: pick g with u_g ≠ 0, α = u_g. By (a) the nonzero first coordinates of p, q are ∥ α and the nonzero second ones ∥ gα. So supp p ∪ supp q ⊂ {[α]_L,[gα]_R}, a Σ-edge. The two-step relation "common neighbour in P(U)" is therefore Π-adjacency, and d_B = d_Π.
(c) Lower bound. Let p = v_0, …, v_m = q be the vertex points of a rook path, s_i = supp v_i. By (b) s_{i−1} ∪ s_i ⊂ e_i, a Σ-edge. Choose z_i ∈ s_i with z_0 ∈ supp p, z_m ∈ supp q. Consecutive z's both lie in e_i, so they are equal or Σ-adjacent: a Σ-walk of length ≤ m. So m ≥ δ. Upper bound for pure p ≠ q: δ ≥ 1; a Σ-path w_0 … w_δ gives pure points with consecutive supports forming Σ-edges, so by (b) consecutive ones have common neighbours: m ≤ δ. For mixed p, supp p is a Σ-edge (else p is isolated by (d)); p ~_Π each of its two pure points; so one extra step at each mixed end, m ≤ δ + 2. Shortest paths: if an interior v_i is mixed, s_i = e_i = e_{i+1} is a Σ-edge and s_{i−1}, s_{i+1} ⊂ s_i, so v_{i−1} ~_Π v_{i+1} or v_{i−1} = v_{i+1}, contradicting minimality.
(d) If mixed v = (a,b) has a neighbour u, then by (a) [a]_L, [b]_R are [u_g]_L, [gu_g]_R for any g in the support of u, a Σ-edge. The second statement is (a) read in v.
(e) If B(u,·) = 0 then u_g ∧ a = 0 for all a, so u_g = 0 (dim V_0 ≥ 2). If B(·,(a,b)) = 0, use u = a' e_id for all a' ∈ V_0: a = 0 and b = 0. Replacing W by the image span does not change zeros. ∎

**Remark (a redundant variant).** With U = V_0^{𝒢} and the extra components π_g(u_g) ⊗ a, π_g(u_g) ⊗ b (ker π_g = S_g): if v ≠ 0 then a ≠ 0 or b ≠ 0, so π_g(u_g) = 0 for every g. Every u off ⊕S_g is isolated and the rest of the graph is that of Lemma 1. Correct, but W gains 2 Σ_g dim(V_0/S_g)·dim V_0 coordinates for nothing.

**Remark (what kills it).** Without (G1): if g s = 0 for some s ∈ S_g∖0, then s e_g is adjacent to (s,0) and to (0,b) for EVERY b. This one u joins every right vertex to [s]_L, which is the "zero images" soft spot. (G1) is the only hypothesis that stops it.

**Inverse closure (used for S-machines).**

 (G3) For each g there is g* ∈ 𝒢 with g(S_g) = S_{g*} and g* g = id on S_g.

Then g g* = id on S_{g*}, and the Σ-neighbours of any vertex [α]_X are exactly {[hα]_{X'} : h ∈ 𝒢, α ∈ S_h}, X' ≠ X, on BOTH sides. For the right side, [β]_L — [y]_R with gβ ∝ y, β ∈ S_g, is the same as y ∈ S_{g*} and β ∝ g*y. In particular, if all g are integer matrices and all S_g are rational, the Σ-component of a K_0-rational vertex consists of K_0-rational vertices, for every subfield K_0.

---

## 2. The S-machine gadget

Let 𝒮 have n sectors, state sets Q_1..Q_{n+1}, sectors J' = {j : Y_j ≠ ∅} with n' = |J'|, and rule set R (closed under inverses), N = |R|.

**Configuration space.** V_0 = ⊕_{i=1}^{n+1} Q^{Q_i} ⊕ ⊕_{j∈J'} M_2(Q), so **D_0 := dim V_0 = Σ_i |Q_i| + 4n'**. For W = q_1u_1⋯q_{n+1} put

 x_W = ( e_{q_1}, …, e_{q_{n+1}} ; ρ_j(u_j) for j ∈ J' ) ∈ Z^{D_0}.

**Rule pairs.** For τ ∈ R with blocks U_i, V_i as in §0:
- S_τ: the state block i is ⟨e_{q_i}⟩ if Q_i is mentioned in τ (ℓ(i') ≤ i ≤ r(i') for some i′) and Q^{Q_i} otherwise; the sector block j ∈ J' is ⟨ρ_j(v_j)⟩ if j is inner to some U_i with fixed word v_j there, and M_2 otherwise.
- g_τ, block-diagonal: state block i ↦ E_{q'_i q_i} (the matrix unit e_{q_i} ↦ e_{q'_i}) if mentioned, identity otherwise. Sector block j: inner to U_i: M ↦ M ρ_j(v_j)^{-1} ρ_j(v'_j); equal to r(i), and/or to ℓ(i'')−1 for some i'' (when r(i) = ℓ(i+1)−1 both occur): M ↦ ρ_j(y_i) M ρ_j(x_{i''}) with missing factors = I; otherwise identity.
- 𝒢 = {id} ∪ R, with (S_id, id) = (V_0, id).

Every sector map is in GL_4(Z): left or right multiplication by g ∈ SL_2(Z) has determinant det(g)² = 1. Each E_{q'q} is injective on ⟨e_q⟩. So (G1) holds, and (G2) holds by construction.

**Lemma 2 (exact encoding; PROVED, every field L of characteristic 0).**
(i) x_W ∈ S_τ ⊗ L ⟺ τ applies to W.
(ii) If τ applies to W, then g_τ x_W = x_{τW}.
(iii) g_τ(S_τ) = S_{τ^{-1}} and g_{τ^{-1}} g_τ = id on S_τ, i.e. (G3) with τ* = τ^{-1}, id* = id.
(iv) [x_W] = [x_{W'}] in P(V_0)(L) ⟹ W = W'.

*Proof.* (i) Membership of a rational vector in a rational subspace does not depend on L. Mentioned state block: e_{q_i(W)} ∈ ⟨e_{q_i}⟩ iff the letters agree. Inner sector block: ρ(u_j) = c ρ(v_j) forces c² = 1 by determinants. c = −1 would give ρ(v_j^{-1}u_j) = −I, impossible (§0). So ρ(u_j) = ρ(v_j), and u_j = v_j by faithfulness and reducedness. Inner sectors with empty alphabet are empty on both sides. These are exactly the SBR applicability conditions (§0).
(ii) Mentioned state letters become q'_i. An inner sector becomes v'_j, and ρ(v_j)ρ(v_j)^{-1}ρ(v'_j) = ρ(v'_j). Sector ℓ(i)−1 becomes the reduced form of u x_i, sector r(i) the reduced form of y_i u, and a sector that is both becomes y_i u x_{i+1}. ρ is a homomorphism and is faithful, so the reduced word is recovered from the matrix, and SBR's automatic reduction is built in. Unmentioned blocks are unchanged. No sector is both inner to some U_i and a boundary sector, because r(i) < ℓ(i+1).
(iii) Blockwise: E_{q'q}⟨e_q⟩ = ⟨e_{q'}⟩, and E_{qq'}E_{q'q} = E_{qq} is the identity on ⟨e_q⟩. The inner maps send ⟨ρ(v_j)⟩ onto ⟨ρ(v'_j)⟩, which is the guard of τ^{-1}, whose fixed inner words are v'_j. The boundary maps are invertible, and τ^{-1} uses x^{-1}, y^{-1}, which give the inverse maps.
(iv) If c x_W = x_{W'}, compare a state block: c e_{q_1} = e_{q'_1} gives c = 1 and q_1 = q'_1. Then all blocks agree, and faithfulness gives u_j = u'_j. ∎

---

## 3. Result M-A: S-machines in one fixed bilinear map over Z

**Theorem M-A.** Let 𝒮 be any S-machine with n sectors (n' with nonempty alphabet), state sets Q_1,…,Q_{n+1}, and N rules (inverses included). Put D_0 = Σ_i|Q_i| + 4n', and let d_τ = dim S_τ = D_0 − Σ_{i mentioned}(|Q_i| − 1) − 3·#{inner j ∈ J'}. Let B_𝒮 be the map of §1 with the data of §2:

 B_𝒮 : Z^{D_0 + Σ_τ d_τ} × Z^{2D_0} → Z^{p}, B_𝒮(u,(a,b)) = (u_g ∧ a, (g u_g) ∧ b)_{g ∈ {id}∪R},

where p = Σ_{g} 2[C(D_0,2) − C(D_0 − d_g, 2)] ≤ 2(N+1)C(D_0,2) is the rank of the image (S_g∧V_0 and g(S_g)∧V_0 in each Λ² block). Integral bases: S_τ ∩ Z^{D_0} has the explicit basis of block vectors e_q, ρ_j(v_j) (primitive, since det = 1) and standard vectors. The image lattice is replaced by its saturation, with a Z-basis. Then:

1. *Concise.* B_𝒮 is concise, and its zero set Z_B is the same as for the unreduced formula over every field, of every characteristic, because the lattices used are saturated.
2. *Marks.* m_W := (x_W, 0) ∈ Z^{2D_0} is an integer vector of bit length O(|W|), computable in polynomial time. Entries of ρ_j(u_j) are at most c_j^{|u_j|}, with c_j depending only on |Y_j|.
3. *Exact distance.* For every field L of characteristic 0 and all admissible W, W′:
  d_{B,L}(m_W, m_{W'}) = 2⌈d_𝒮(W,W')/2⌉, d_{B,L}(m_W, (0,x_{W'})) = least odd integer ≥ max(d_𝒮(W,W'), 1),
  with ∞ = ∞. On finite instances a shortest rook path exists with all points rational (indeed integral).
4. *The component of a mark.* Let K = the 𝒮-component of W_0 and 𝒢W = {W} ∪ {τW : τ applies}. The G_B-component of m_{W_0} over L consists exactly of:
  - the vertex points (λx_W, μx_{W'}) ≠ 0 with W, W′ ∈ K and either λμ = 0, or W′ ∈ 𝒢W;
  - the points u = Σ_{g: x_W ∈ S_g} c_g x_W e_g (c ≠ 0, W ∈ K), adjacent to (x_W,0) and more;
  - the points u = Σ_{g: x_{W'} ∈ S_{g*}} c_g x_{g*W'} e_g (c ≠ 0, W′ ∈ K), adjacent to (0,x_{W'}) and more.
  No other point of P(U) ⊔ P(V) is in it. In particular non-pure vectors of S_g, non-configuration matrices and vertices with factors outside ρ(F) never meet a mark.

*Proof.* 1 is Lemma 1(e) together with the saturation remark: if I ⊂ Λ is saturated, then Λ = I ⊕ C over Z, so a vector of I vanishes mod p iff its I-coordinates do.
2: the state blocks are 0/1 vectors, and the sector blocks are the products of |u_j| fixed integer matrices.
3: By Lemma 2(iii), (G3) holds. Then Σ-neighbours of [x_W]_X are [h x_W]_{X'} with x_W ∈ S_h, which equals [x_{τ_h W}]_{X'} by Lemma 2(i),(ii), with τ_id W = W. So the Σ-component of [x_W]_L consists of configuration vertices [x_V]_{L/R}, V ∈ K, and each Σ-step applies exactly one rule or nothing. By Lemma 2(iv) the map V ↦ [x_V] is injective. A Σ-walk of length t between configuration vertices thus corresponds to a word of length ≤ t in R, and every rule word of length r ≤ t with t ≡ (side parity) mod 2 is realised by padding with id. Hence the L–L distance is the least even t ≥ d_𝒮, and the L–R distance is the least odd t ≥ d_𝒮. Both marks are pure, so Lemma 1(c) gives d_B = d_Σ. Rationality: by (G3) every Σ-neighbour of a rational vertex is rational, and the u's of Lemma 1(b) are α e_g.
4: Every vertex point in the component has support inside the Σ-component (Lemma 1(c) proof, applied to the walk z_i). By Lemma 1(d) a mixed point with support {[x_W]_L, [x_{W'}]_R} is in the component iff that pair is a Σ-edge, i.e. W′ ∈ 𝒢W. The u's are the points adjacent to some vertex point of the component. By Lemma 1(a) these are exactly the listed families: u adjacent to (x_W,0) has all u_g ∥ x_W with x_W ∈ S_g, and u adjacent to (0,y) has all g u_g ∥ y, i.e. u_g ∥ g* y. ∎

Status: **PROVED** (uses only faithfulness of ρ, proved in the paper at lines 1204–1206 by ping-pong, and the SBR definition read at lines 1515–1600).

**Remark (tensor-product version).** V_0^⊗ = Q^{∏Q_i} ⊗ M_2^{⊗n'}, x_W = e_q ⊗ ⊗_j ρ_j(u_j), with S_τ and g_τ the tensor products of the same blocks, also satisfies (G1)–(G3) and Lemma 2. Two extra facts are needed. A pure tensor with nonzero factors lies in A_1⊗⋯⊗A_m iff each factor lies in A_i (apply id⊗φ). Projective pure tensors determine their factors up to scalars, and −I ∉ ρ(F) fixes the signs. Everything else is identical, but D_0 = ∏|Q_i|·4^{n'}. The direct sum is strictly better.

---

## 4. Result M-B: per-input cubic time faithfulness in one fixed bilinear map

**Theorem M-B.** For every multi-tape NTM M there are an explicit concise bilinear map B_M over Z, an integer vector o, a polynomial-time map u ↦ m_u ∈ Z^{2D_0} of bit length O(|u|), and constants 0 < c_1 ≤ c_2, such that for every field L of characteristic 0:
 c_1 (T_M(u)+|u|)^3 ≤ d_{B_M,L}(o, m_u) ≤ c_2 (T_M(u)+|u|)^3 for u ∈ L(M), and d_{B_M,L}(o,m_u) = ∞ for u ∉ L(M).
The format of B_M is that of M-A for the SBR machine 𝒮(M♯).

*Proof.* Verbatim Thm B of TimeFaithfulMachines (§3), with M-A(3) in place of TimeFaithfulMachines Thm A. TimeFaithfulMachines uses Thm A only through the identity d = 2⌈d_𝒮/2⌉ between configuration marks. Set o = m_{W_0}, m_u = m_{σ(c_u)} with σ the SBR encoding (|σ(c)| = 4|c| + 13k + 6, linear). ∎

Status: **PROVED MODULO** SBR Prop. 4.1 (2), (3), (3.2) and the proof of SBR Lemma 3.1, read as in TimeFaithfulMachines Thm B (for Lemma 3.1 only the structure of the space bound was rechecked).

---

## 5. Result M-D: complexity on one fixed bilinear map, integer-vector inputs

Fix B = B_U for a universal NTM U (M-B), D_0 its configuration dimension.

**Problems.** Field: any L ⊇ Q (the answer is the same for all, see below). Fixed: B. Input: p, q ∈ Z^{2D_0}∖0 in binary (arbitrary vertex points, mixed or pure, not only marks), and k.
- RCONN = {(p,q) : d_B(p,q) < ∞}; RBD¹ = {(p,q,1^k) : d_B(p,q) ≤ k}; RBD² = {(p,q,k in binary) : d_B(p,q) ≤ k}.
- Mark versions: input a word u (and k); question d_B(o, m_u) ≤ k.
- Points of P(U) as inputs: d_B(u,q) = 1 + min over the at most two pure neighbours of u (Lemma 1(d)), plus the trivial case q ∈ N(u). The neighbours are computed by linear algebra, so these reduce to the above.

**Theorem M-D.** RCONN is c.e.-complete, RBD¹ is NP-complete and RBD² is NEXP-complete, under polynomial-time many-one reductions (computable reductions for RCONN). The same holds for the mark versions. Answers are identical over every field of characteristic 0.

*Proof.*
*Field independence.* By (G3), Σ-neighbours of a rational vertex are rational. A shortest rook path has pure interior (Lemma 1(c)), and its supports form a Σ-walk from a support point of p. So the shortest path over L can be taken over Q.
*Membership (arbitrary inputs).* Certificate: the length m ≤ k, a choice of support points z_0 ∈ supp p, z_m' ∈ supp q, and labels h_1, h_2, … ∈ 𝒢 for a Σ-walk between them. The verifier computes α_i = h_i α_{i−1} as integer vectors, checking α_{i−1} ∈ S_{h_i} at each step. Membership in S_h is a conjunction of block conditions "block ∈ ⟨fixed integer vector⟩", i.e. integer 2×2 minors vanish. Mixed endpoints are checked by Lemma 1(b) with the same tests. Each g has fixed integer entries, so bit length grows by at most a constant c_B per step: bits(α_i) ≤ bits(p) + c_B i. Total time poly(bits(p)+bits(q)+k). This puts RBD¹ in NP and RBD² in NEXP (walks up to length 2^{poly}, numbers of 2^{poly} bits, verification in exponential time), and RCONN is c.e. by enumerating certificates. No restriction on the input set is needed. Projective equality at the end is a 2×2-minor test.
*Hardness.* As in TimeFaithfulMachines Thm D. Let L ∈ NTIME(t). Map x ↦ (o, m_{⟨M,x⟩}, K) with K = c_2(q(t(|x|)+|x|) + |⟨M,x⟩|)^3, in unary for polynomial t and in binary for t = 2^{poly}. The vector m_{⟨M,x⟩} is computable in polynomial time with bit length O(|⟨M,x⟩|) (M-A(2)). By M-B, x ∈ L ⇒ d ≤ K and x ∉ L ⇒ d = ∞. Take L NP-complete, NEXP-complete, or c.e.-complete. ∎

Status: **PROVED MODULO** M-B and the standard polynomial-overhead universal NTM. Membership is PROVED outright.

Compared with Thm D of TimeFaithfulMachines (on a hypersurface): marks are now explicit integer coordinates of polynomial bit length, and membership holds for arbitrary rational inputs. That was OPEN for explicit coordinates in the abelian route (TimeFaithfulMachines C13).

---

## 6. Result M-P: characteristic p

Reduce B_𝒮 mod p (saturated bases, so this is the same formula over F_p).

**Theorem M-P.** Let p be a prime and L any field of characteristic p.
1. The Linear Realisation Lemma holds over L, and (G1)–(G3) hold mod p: E_{q'q} is injective on ⟨e_q⟩, the sector maps lie in GL_4(Z), and saturated guard lattices reduce to the analogous subspaces, ρ_j(v_j) being primitive.
2. The Σ-component of a reduced mark [x̄_W]_L is contained in the set of [(e_{q_i})_i ⊕ (M_j)_j]_{L/R} with M_j ∈ SL_2(F_p). These are normalised vectors and h maps them to normalised vectors, by (G3) on both sides. That set has at most C_p := 2∏_i|Q_i|·(p³−p)^{n'} elements. Hence d_{B,L}(m_W, m_{W'}) < C_p whenever it is finite, and d_{B,L} ≤ d_{B,Q}. For the second inequality, reduce a rational shortest path mod p: its vertices are normalised integral vectors, hence nonzero mod p, and memberships in saturated guards survive reduction.
3. For F_{p^r}-rational vertex inputs, components stay inside P(V_0)(F_{p^r}) by (G3). So RCONN, RBD¹ and RBD² over any field of characteristic p are decidable. On marks with p fixed they are decidable in time O(|u|): reduce the word mod p, then search a constant-size graph.
4. Collapse. For B = B_U, d_{B,Q}(o, m_u) ≍ (T+|u|)^3 is unbounded on L(U), while d_{B,F_p}(o, m_u) < C_p. The char-0 clock is invisible mod p.

*Proof.* All parts are stated with their reasons. Part 2 also uses that the state blocks fix the scalar (Lemma 2(iv) argument), so the set is finite. ∎

Status: **PROVED**. **OPEN**: whether marks always connect mod p, as in R1(3) for the Mikhailova gadget. R1 used "no finite quotients" of the Nies–Sorbi group, and no analogue is available for SBR machines.

---

## 7. Candidates examined

| id | candidate / soft spot | verdict | rung | reason |
|---|---|---|---|---|
| C01 | non-injective g on S_g (zero images) | DEAD in general; excluded here | K3 | s e_g with g s = 0 joins (s,0) to every (0,b) |
| C02 | mixed vertices make shortcuts | NO | K4 | isolated unless the support is a Σ-edge; never interior on shortest paths (Lemma 1(c)) |
| C03 | multi-component u create edges | NO | K4 | neighbours of u lie on one line inside a Σ-edge (Lemma 1(d)) |
| C04 | non-pure guard vectors leak into mark components | NO | K4 | configuration vertices are closed under Σ-neighbours (Lemma 2 + G3) |
| C05 | π_g ⊗ a, π_g ⊗ b fail to remove unguarded edges | NO, but redundant | K3 | v ≠ 0 ⇒ u ∈ ⊕S_g; replaced by U = ⊕S_g |
| C06 | tensor product needed for conjunctive guards | NO | K3 | direct sum suffices; D_0 linear in the machine |
| C07 | sign ambiguity ±ρ(u) breaks exact guards | NO | K3 | det fixes c = ±1; −I ∉ ρ(F); in the direct sum the state block also fixes the scalar |
| C08 | membership only for marks | NO | K4 | arbitrary rational inputs: NP/NEXP/c.e. (M-D) |
| C09 | char p keeps the clock | DEAD | K4 | finite components, d_p < C_p (M-P) |
| C10 | char p marks always connect (as R1(3)) | OPEN | — | needs a finite-quotient argument for 𝒮(M♯) |

## 8. Open questions (ranked)

1. Linear per-input time (see ClocksAndReadLimits). The Linear Realisation Lemma allows ANY guards (linear subspaces) and ANY actions injective on them, with no group structure. That is strictly more than S-machines (TimeFaithfulMachines Lemma 2 does not apply: it constrains abelian vertex spaces only). Is "counter ≠ 0" now guardable? Not by a linear subspace of a faithful SL_2 encoding (Zariski density as in TimeFaithfulMachines C05), but encodings that are not group-like are allowed.
2. Smallest format. For a small universal S-machine, compute D_0 and N explicitly.
3. Char p: do marks of 𝒮(M♯) always connect over F_p? Is rook connectivity over F_p(t), for points of F_p(t), decidable?
4. Doublings (see RealisationAndDoublings): M-A plugs into LowOrderTensors R3 verbatim. Lemma R3 needs only the rook graph, so the alternating/symmetric/nilpotent versions inherit exact distance up to the doubling's own +O(1). This is carried out in RealisationAndDoublings, Theorem 4.

