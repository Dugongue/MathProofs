# The general realisation lemma, any-degree machines at order 3, doublings, nilpotent groups

## Summary

1. For every field K, every projective X/K and every closed subscheme Σ ⊂ X × X, there is a concise bilinear map B over K whose rook graph on vertex points is exactly the bipartite graph of Σ, with exact distances, over every extension field L ⊇ K; V(𝔽) ∩ V(ℍ) = Σ_0 holds scheme-theoretically. Serre is not needed, and nothing breaks for non-reduced Σ, non-closed L, or positive characteristic. If X_{K̄} has no rational curves, rational-curve chains of any degree give the same distances. That hypothesis is necessary (Thm 1, PROVED modulo classical Veronese quadric generation; Milne Cor. 3.8 for the curve clause).
2. With TimeFaithfulMachines' S-machine correspondence: every S-machine embeds distance-exactly in one fixed concise bilinear map over Z, with rook distance = 2⌈d_𝒮/2⌉, the same answer over every field of characteristic 0, and any curve degree. t:stacks and the smoothing are no longer used (Thm 2). With SBR we get, at order 3: d ≍ (T_M(u)+|u|)^3; CONN c.e.-complete, unary bound NP-complete, binary bound NEXP-complete, for marks given by words or Mordell–Weil coordinates (Thm 3, PROVED modulo SBR via TimeFaithfulMachines Thm B).
3. Honest marks statement: explicit coordinates of vertex points have bit size ≍ |MW coordinates|^2, so they encode Mordell–Weil coordinates in unary. In that encoding the unary-bound problem is in NP and is NP-hard iff P = NP. The binary-bound problem is NEXP-hard only if NEXP ⊆ P/poly (sparse-set argument, Ogihara–Watanabe; Thm 3′, PROVED modulo it).
4. Doublings, for every bilinear B over every field: on pure points, the ω-orthogonality distance, the isotropic-2-plane-chain length, and the σ-orthogonality distance all equal the rook-graph distance d_{G_B}. Mixed points [u,v] with B(u,v) = 0 form the punctured line ℓ(u,v), attached at its two ends. All other mixed points are isolated, and for σ every mixed point is isolated (Thm 4, PROVED).
5. Nilpotent group: in N = N(ω_B), d_Γ(x,y) = d_ω([v_x],[v_y]) for non-proportional v-parts, 1 for proportional ones, undefined on the centre. For the linear route this gives NP-complete (unary k) / NEXP-complete (binary k) / c.e.-complete, with elements as binary integer vectors. Status CONDITIONAL on the clauses (M.0), (M.Q), (M.M), (M.H) (Thm 5). For the abelian route the same problem is NP-complete iff P = NP (Thm 5′).

---

## 0. Conventions

B: U × V → W is bilinear over a field L, and G_B is its rook graph on P(U)(L) ⊔ P(V)(L), with [u] — [v] iff B(u,v) = 0. d_{G_B} is its graph distance (number of edges). The *rook distance* between two P(V)-points is the least number m of u-steps in a path v_0, u_1, v_1, …, u_m, v_m, so d_{G_B} = 2m. X_B ⊂ P(U⊗V) is the Segre linear section. Lemma 0 of LowOrderTensors: lines of X_B are the stars of G_B. Hence the line-chain distance between two points e, e' of X_B (= edges of G_B) is 1 + min over endpoints w ∈ e, w' ∈ e' of d_{G_B}(w,w').

For a symmetric relation Σ on a set, the *bipartite graph* 𝔅_Σ has vertices x_L, x_R and edges x_L — y_R for (x,y) ∈ Σ. If Σ = R ∪ Δ with R symmetric, then (TimeFaithfulMachines Lemma 1(iv), rechecked) d_𝔅(x_L,y_L) = d_𝔅(x_R,y_R) = 2⌈d_R(x,y)/2⌉ and d_𝔅(x_L,y_R) = 2⌊d_R(x,y)/2⌋ + 1.

---

## 1. Theorem 1: the general realisation lemma (PROVED)

**Data.** K any field. X ⊂ P^r_K a closed subscheme with saturated ideal I_X ⊂ K[x]. Σ ⊂ X × X ⊂ P^r × P^r a closed subscheme with saturated bihomogeneous ideal I ⊂ K[x,y] (saturated with respect to (x)(y)). Since Σ ⊂ X × X, I ⊇ I_X·K[x,y] + K[x,y]·I_X(y).

**Choice of e.** Let e ≥ 1 satisfy: e ≥ the generator degree of I_X, and, for a finite bihomogeneous generating set f_i of I of bidegree (a_i,b_i), e ≥ max(a_i, b_i). Put V_0 = K[x]_e, φ = v_e: P^r → P(V_0) (monomial coordinates z_μ = x^μ, |μ| = e; no multinomial coefficients, so this is char-free), and Σ_0 = (φ × φ)(Σ).

**Step 1 (cutting Σ by (2,1)- and (1,2)-forms, no Serre).**
(a) Let J ⊂ K[z] be the ideal of φ(X). By Lemma Q (LowOrderTensors §S2: Veronese binomial quadrics generate the ideal of v_e(P^r) over every field, Sturmfels Ch. 14; plus the linear forms I_X(e)), J is generated in degrees ≤ 2. So the ideal (J_2) has the same saturation as J, and V(J_2) = φ(X) scheme-theoretically.
(b) Every bihomogeneous polynomial of bidegree (2e,e) in (x,y) is the pullback of a form of bidegree (2,1) in (z,w): a monomial of degree 2e in x is a product of two of degree e. For each element of a basis of I_{(2e,e)}, fix one such lift F̂(z,w).
(c) The ideal (I_{(2e,e)}) contains f_i · (x)^{2e−a_i}(y)^{e−b_i} for every i, so its saturation with respect to (x)(y) is I. The same holds for (I_{(e,2e)}).
Let 𝔽 = {the lifts F̂} ∪ {q(z)w_j : q a basis of J_2, all j}. Define ℍ symmetrically: lifts Ĥ of a basis of I_{(e,2e)}, and z_i q(w).

*Claim 1.* V(𝔽) ⊂ φ(X) × P(V_0) and V(ℍ) ⊂ P(V_0) × φ(X) as schemes, and V(𝔽) ∩ V(ℍ) = Σ_0 as schemes.
*Proof.* The ideal (J_2·(w)) saturated in w is (J_2), which gives the first two inclusions. Hence V(𝔽) ∩ V(ℍ) ⊂ φ(X)² ⊂ φ(P^r)² ≅ P^r × P^r, and it can be computed there. The lifts restrict to all of I_{(2e,e)} and I_{(e,2e)}. The J-terms restrict to elements of I (since I ⊇ I_X-terms). By (c) the restricted ideal has saturation I. ∎

So for every field L ⊇ K: V(𝔽)(L) ∩ V(ℍ)(L) = Σ_0(L) = (φ×φ)(Σ(L)), and V(𝔽)(L) ⊂ φ(X)(L) × P(V_0)(L). For fixed α the fibre L_α = {β : (α,β) ∈ V(𝔽)} is a *linear* subspace of P(V_0), because the forms have degree 1 in w.

**Step 2 (the map).** U = V_0 ⊗ V_0, V = V_0 ⊕ V_0. For each F̂ fix a trilinear f with f(α,β,α) = F̂(α,β) (split the z-quadratic monomials in any order; char-free). For each Ĥ fix h with h(α,β,β) = Ĥ(α,β). Set

 B(u,(a,b)) = ( u ∧_1 a, u ∧_2 b, (f(u,a))_{F̂∈𝔽}, (h(u,b))_{Ĥ∈ℍ} ),

where f(u,a) contracts u into the first two slots, u ∧_1 a ∈ Λ²V_0 ⊗ V_0 wedges a into the first tensor factor, and ∧_2 is the analogue for the second. Replace the target by the span of the values. B is concise: u ∧_1 a = 0 for all a forces u = 0, and B(u,(a,b)) = 0 for all u forces a = b = 0. If K = Q, clear denominators to get B over Z.

**Step 3 (complete description of G_B over any L ⊇ K).** Write u ∈ U_L as Σ e_i ⊗ w_i with e_1 = a. Then u ∧_1 a = Σ_{i≥2}(e_i∧e_1)⊗w_i, so u ∧_1 a = 0 with a ≠ 0 iff u ∈ a ⊗ V_0. This is linear algebra over L. Hence, for u ≠ 0 and v = (a,b) ≠ 0, B(u,v) = 0 iff u = α⊗β has rank one and v = (sα, tβ) with s·F̂(α,β) = 0 for all F̂ and t·Ĥ(α,β) = 0 for all Ĥ. Neighbourhoods:
- u of rank ≥ 2: isolated.
- u = α⊗β: N(u) contains [α,0] iff (α,β) ∈ V(𝔽), contains [0,β] iff (α,β) ∈ V(ℍ), and contains the mixed points [sα,tβ], st ≠ 0, iff (α,β) ∈ Σ_0.
- v = [a,0]: N(v) = {a⊗β : β ∈ L_a}. This is empty unless a ∈ φ(X)(L). The symmetric statement holds for [0,b].
- v = [a,b] mixed: N(v) = {a⊗b} if ([a],[b]) ∈ Σ_0(L), else ∅. So a mixed vertex is a leaf or isolated.

**Theorem 1.** Let K, X, Σ, B be as above and let L ⊇ K be any field.
(i) *Exact distances.* For x, y ∈ X(L) and ε, ε' ∈ {L, R}, with vertex points [φx]_L = [φx,0] and [φy]_R = [0,φy]: the rook graph distance satisfies d_{G_B}([φx]_ε, [φy]_{ε'}) = 2·d_{𝔅_Σ(L)}(x_ε, y_{ε'}). In words, u-steps equal 𝔅_Σ-edges; ∞ = ∞. Vertex points [a,0] with a ∉ φ(X)(L) are isolated.
(ii) *All other points* (rank-one u, mixed v) are attached to at most two vertex points (α_L, β_R) by paths of length 1 or 2, and every path leaving them passes through these attachments. Their distances are therefore determined by (i).
(iii) *Any degree.* Suppose X_{K̄} contains no rational curve. Then for every L ⊇ K and any two points of (X_B)_{L̄}, the least length of a chain of rational curves of arbitrary degree in (X_B)_{L̄} equals the least length of a chain of lines. Two vertex-type points are joined by such a chain iff they are joined in 𝔅_Σ(L̄).
(iv) The hypothesis in (iii) is necessary in general.

*Proof.* (i) *Support lemma.* For v = (a,b) put supp(v) = {[a]_L if a ≠ 0, [b]_R if b ≠ 0}. If u = α⊗β is adjacent to v and v', then supp(v) ∪ supp(v') ⊂ {α_L, β_R}. If this union contains both, then u has a neighbour with a ≠ 0, so (α,β) ∈ V(𝔽), and one with b ≠ 0, so (α,β) ∈ V(ℍ). By Claim 1, (α,β) ∈ Σ_0, a 𝔅-edge. So along a path v_0,u_1,…,u_m,v_m, any choice p_i ∈ supp(v_i) has d_𝔅(p_{i−1},p_i) ≤ 1. Hence d_𝔅 ≤ m. Conversely a 𝔅-edge x_L — y_R is realised by [φx,0] — φx⊗φy — [0,φy], because (φx,φy) ∈ Σ_0 ⊂ V(𝔽) ∩ V(ℍ). A path whose endpoints are vertex points of opposite or equal sides is handled identically. Over L the L-points of Σ_0 are φ×φ of Σ(L) because φ is a closed immersion.
(ii) This is read off Step 3: u = α⊗β reaches only α_L, β_R and its own mixed leaves. A mixed v reaches only a⊗b.
(iii) Let C ⊂ Z_B, over L̄, be an irreducible rational curve. Every point of Z_B has v ≠ 0, so u has rank one, and π: (u,v) ↦ ([α],[β]) is a morphism. If C ⊄ {s=0} ∪ {t=0}, then on a dense open set, and hence on C, (α,β) ∈ Σ_0 ⊂ φ(X)². A map P^1 → X_{L̄} is constant: a nonconstant one would give an L̄-point of some Hom_d(P^1,X), a finite-type K-scheme, hence a K̄-point. So u is constant and C lies in the fibre {u} × ker B(u,·). If C ⊂ {t=0}, then v = [sα,0] with α ∈ φ(X), so v is constant and C lies in the fibre over v. The case {s=0} is symmetric. Both kinds of fibre are linear spaces inside X_B. Replacing each curve of a chain by the line through its two junction points (or deleting it if they coincide) gives a line chain of no greater length. Lines are curves, so the two lengths are equal.
(iv) Take Σ ⊇ Δ and a nonconstant c: P^1 → X. Then t ↦ (φc(t)⊗φc(t), [φc(t),0]) is a rational curve in Z_B through vertex-type points over distinct x. Take Σ = Δ_X: then 𝔅 joins only x_L and x_R, so (iii) fails. ∎

*Possible failure points, and what happens instead.* Global generation: replaced by Step 1(c), so no Serre is needed. Points of V(𝔽) off the Veronese image: these are only second coordinates in L_α, giving leaves. Vertices with both parts nonzero: leaves. Non-reduced Σ: the graph sees Σ_red(L), and Σ_0 is still recovered scheme-theoretically. Non-closed L: every step is L-linear algebra, plus scheme equality. Characteristic p: Lemma Q, the lifts and the kernels are char-free. Only (iii) needs a hypothesis, and (iv) shows it is needed. Status: **PROVED** modulo Lemma Q (classical) and, for (iii) on abelian X, Milne, *Abelian Varieties*, Cor. 3.8 (any characteristic).

*Size.* dim V_0 = C(r+e, e). Format: (dim V_0)^2 × 2 dim V_0 × (2·dim V_0·C(dim V_0,2) + |𝔽| + |ℍ|). The degree e is computable from Gröbner bases of I_X and I, but it is not explicit.

---

## 2. Theorem 2: S-machines in one fixed bilinear map, any degree (PROVED modulo TimeFaithfulMachines Thm A's combinatorics)

**Theorem 2.** Let 𝒮 be an S-machine (Sapir–Birget–Rips) and A = E^{4n'+1}, E = 37a1, as in TimeFaithfulMachines Thm A. There is one fixed concise bilinear map B_𝒮 over Z and a computable injection W ↦ v_W = [φ(x_W), 0] ∈ P(V)(Q) with the following property. For every field L of characteristic 0 and all admissible W, W':

 rook distance(v_W, v_{W'}) = 2⌈d_𝒮(W,W')/2⌉, i.e. d_{G_B} = 4⌈d_𝒮/2⌉ (∞ iff not 𝒮-connected),

and on the points o_W = (φx_W⊗φx_W, v_W) ∈ X_B, for W ≠ W', the line-chain distance is 2d_𝒮 + 1 if d_𝒮 is even and 2d_𝒮 + 2 if it is odd. Chains of rational curves of arbitrary degree in (X_B)_{L̄} give the same distances. On yes-instances optimal chains are rational.

*Proof.* TimeFaithfulMachines Thm A builds a closed symmetric R ⊂ A × A (finite union of graphs of automorphisms restricted to point guards). The R-component of each configuration point x_W, over every char-0 L, consists of configuration points, and is isomorphic to the 𝒮-component. That argument is field-uniform: R-neighbours of a point are its images under finitely many Q-automorphisms with guards checked, and mP = m'P in E(L) iff m = m'. Apply Theorem 1 with K = Q, X = A ⊂ P_0 (any projective embedding over Q), Σ = R ∪ Δ. Then (i) and the §0 formula give the rook distance. A has no rational curves, so (iii) gives any degree. For the line-chain distance: o_W is the edge {φx_W⊗φx_W, v_W}. u_W = φx_W⊗φx_W is adjacent to exactly the vertex points [φx_W]_L and [φx_W]_R (and to its own mixed leaves). Hence, with d = d_𝒮(W,W'): d_{G_B}(u_W,u_{W'}) = 2 + 2d, d_{G_B}(u_W, v_{W'}) = 1 + 2d, and d_{G_B}(v_W,v_{W'}) = 4⌈d/2⌉. The line distance is 1 + the minimum of these. ∎

Status: **PROVED modulo** TimeFaithfulMachines Thm A's exactness (the SBR definition of S-machines, checked there against the source), faithfulness of ρ (paper line 1206), E(Q) = Z·P torsion-free for 37a1, Lemma Q, Milne Cor. 3.8. **t:stacks, Faltings, Serre and Nies–Sorbi are not used.** Positive characteristic is not claimed: B_𝒮 mod p realises the mod-p correspondence, where P has finite order and configurations collapse (TimeFaithfulMachines Q4).

---

## 3. Theorem 3: complexity at order 3, and the marks (PROVED modulo SBR via TimeFaithfulMachines Thm B / Thm D)

Fix a universal multi-tape NTM U and let B_U = B_{𝒮(U♯)} from Theorem 2, with o and u ↦ v_u as in TimeFaithfulMachines Thm B.

**Encodings.** (MW) A vertex point is given by its Mordell–Weil coordinates n ∈ Z^a in binary, i.e. the point [φ(nP),0], where A(Q) = Z^a. Equivalently the input is the word. (EX) A point of P(U)(Q) ⊔ P(V)(Q) is given by a primitive integer vector in binary, its explicit coordinates.

**Theorem 3.** Under (MW): {(n,n') : d < ∞} is c.e.-complete, {(n,n',1^k) : rook distance ≤ k} is NP-complete, and the same with k in binary is NEXP-complete. This holds over every char-0 field, for line chains and for rational-curve chains of any degree. Moreover c_1(T_U(u)+|u|)^3 ≤ d(o,v_u) ≤ c_2(T_U(u)+|u|)^3 on L(U), and d = ∞ off it.
*Proof.* The distance statement is Theorem 2 composed with TimeFaithfulMachines Thm B. Hardness: TimeFaithfulMachines Thm D's reduction, Mordell–Weil form (entries of ρ(σ(c_u)), linear bit length). Membership for **arbitrary** n, n' ∈ Z^a, not only configuration points: by Theorem 1(i) and §0, the distance is a function of d_R(n,n'). R-neighbours of an integer vector are images under finitely many fixed integer affine maps (2×2 left/right multiplications on E^4-blocks, translations), applied only where the guard (affine equalities) holds. Guess ≤ k moves and check them. Bit size grows by O(1) per move, giving time poly(k + |n|): NP for unary k, NEXP for binary k, and c.e. without a bound. ∎ Status: **PROVED modulo** SBR Prop. 4.1(2),(3),(3.2) and the proof of SBR Lemma 3.1 (through TimeFaithfulMachines Thm B), plus Theorem 2.

**Theorem 3′ (explicit coordinates; the honest marks statement).** Under (EX):
(a) The size of a vertex point is ≍ |n|^2. Precisely, the logarithmic height of φ(nP) is ĥ(n) + O(1), with ĥ a positive definite quadratic form on Z^a plus a linear term (Néron–Tate). So explicit coordinates encode MW coordinates in unary, up to squaring. Converting EX → MW is deterministic poly-time (search |n_i| ≤ C√size, verify exactly), and so is MW-unary → EX.
(b) Unbounded connectivity under (EX) is still c.e.-complete (reductions are only computable).
(c) BCONN^1_EX is in NP. It is NP-hard **iff P = NP**.
(d) BCONN^2_EX is in NEXP. If it is NEXP-hard, then NEXP ⊆ P/poly.
*Proof.* (a) Standard height theory. (c) Membership: classify the inputs by Step 3, which is evaluation of fixed forms. Replace a non-vertex input by its ≤ 2 attached vertex points (Thm 1(ii)), with k shifted. Convert to MW by (a) and apply Theorem 3. Hardness: the reduction just described is a poly-time disjunctive truth-table reduction with ≤ 4 queries to S = {(n, n', 1^j) : n, n' canonical vertex points, distance ≤ j}. The number of strings of S of length ≤ m is poly(m), because #{n ∈ Z^a : ĥ(n) ≤ m} = O(m^{a/2}) and j ≤ m, so S is sparse. If SAT ≤_m^p BCONN^1_EX, then SAT ≤_btt^p S, and P = NP by Ogihara–Watanabe (SIAM J. Comput. 20 (1991) 471–483; extends Mahaney 1982). Conversely, P = NP makes every nontrivial NP set NP-hard. (d) Use the sparse set S' = {(n, n', 1^ℓ, i, β) : bit i of min(d, 2^ℓ) is β}. BCONN^2_EX ≤_tt^p S', so it is in P/poly, and NEXP-hardness transfers. ∎ Status: **PROVED modulo** Ogihara–Watanabe and Néron–Tate. This sharpens TimeFaithfulMachines C13 from "marks are big" to "this encoding cannot carry NP-hardness unless P = NP". It concerns only abelian vertex spaces; the linear route (MachinesInBilinearMaps) has polynomial-size integer marks.

---

## 4. Theorem 4: doublings with distance control (PROVED; any B, any field)

B: U × V → W, dim U, dim V ≥ 2. ω((u,v),(u',v')) = (B(u,v') − B(u',v), u∧u', v∧v') and σ((u,v),(u',v')) = (B(u,v') + B(u',v), u·u', v·v'). G_ω and G_σ are the orthogonality graphs on P(U⊕V)(L), with x ~ x' iff x ≠ x' and the form vanishes. A point is *pure* if it is [u,0] or [0,v], and *mixed* otherwise. A mixed point [u,v] is an *edge point* if B(u,v) = 0.

**Theorem 4.**
(a) G_ω-neighbourhoods. [u,0] ~ [0,v'] iff B(u,v') = 0. There are no edges between distinct points of P(U⊕0), nor between distinct points of P(0⊕V). [u,0] ~ [u',v'] (mixed) iff u' ∥ u and B(u,v') = 0. The neighbours of an edge point [u,v] are exactly the other points of the line ℓ(u,v) = {[λu,μv]}. A mixed point with B(u,v) ≠ 0 is isolated.
(b) For pure p, q: d_ω(p,q) = d_{G_B}(p,q). The least number of totally isotropic 2-planes in a chain from p to q is also d_{G_B}(p,q). The totally isotropic 2-planes are exactly the lines ℓ(u,v) with B(u,v) = 0, and two distinct ones meet only in pure points. For an edge point e on ℓ(u,v): d_ω(e,q) = 1 + min(d_{G_B}([u,0],q), d_{G_B}([0,v],q)). For two edge points on distinct lines the distance is 2 + the minimum over the four end pairs, and on the same line it is 1. Isolated mixed points are at distance ∞.
(c) G_σ has no isotropic vectors (σ(x,x) = 0 ⇒ x = 0). Its edges are exactly [u,0] — [0,v] with B(u,v) = 0, in every characteristic. Every mixed point is isolated, and d_σ = d_{G_B} on pure points.
*Proof.* (a) ω(x,x') = 0 forces u∧u' = 0 and v∧v' = 0, i.e. nonzero first coordinates are parallel and nonzero second coordinates are parallel. Compute case by case: (u,0) vs (u',0) gives u∧u'; (u,0) vs (0,v') gives B(u,v'); (u,0) vs (u',v') gives (B(u,v'), u∧u', 0). For two mixed points with u' = λu, v' = μv, λ ≠ μ projectively, the value is (μ−λ)B(u,v). For (u,v) vs (0,v') it is (−B(u,v'), 0, v∧v'). (b) A G_B-path is a G_ω-path. Conversely, in a G_ω-path between pure points, a maximal run of edge points lies on one line ℓ(u,v), by (a). Its flanking pure points lie in {[u,0],[0,v]}, so the run can be replaced by one edge or deleted. Isotropic 2-planes are spans of adjacent pairs, which by (a) are the lines ℓ(u,v). (c) Sym(U) is a domain in every characteristic, so u·u' = 0 forces u = 0 or u' = 0. The only surviving pairs are ([u,0],[0,v']) with B(u,v') = 0. ∎

Hence every statement of Theorems 2–3, and of the MachinesInBilinearMaps Theorem, transfers verbatim to one fixed alternating map ω_B (isotropic-2-plane chains) and one fixed symmetric map σ_B (orthogonality chains), with d multiplied by 2 to convert rook steps into edges.

---

## 5. Theorem 5: commuting-graph distance in a fixed class-2 nilpotent group

**The group.** B is over Z, n = dim U + dim V, ω integral with values in Z^m, and β is the strictly upper-triangular part of the matrix of ω, so β − β^T = ω. N = Z^n × Z^m with (v,w)(v',w') = (v+v', w+w'+β(v,v')). N is f.g., torsion-free, nilpotent of class 2, and xy = yx iff ω(v_x,v_y) = 0. rad ω = 0 (u∧u' = 0 for all u' forces u = 0), so Z(N) = {v = 0}. Γ(N) is the commuting graph on N ∖ Z(N).

**Lemma 5.1.** For non-central x ≠ y: d_Γ(x,y) = 1 if [v_x] = [v_y] (proportional v-parts, any central parts), and d_Γ(x,y) = d_ω([v_x],[v_y]) over Q otherwise.
*Proof.* A Γ-path projects to a G_ω-walk with stationary steps, so d_ω ≤ d_Γ. Conversely, lift a G_ω-path through rational points by integral representatives with central part 0, keeping x and y at the ends. Consecutive points are distinct, and none is central. ∎

**Problems** (N fixed; input x, y ∈ Z^{n+m} in binary). CGC = {(x,y) : same component}, CGD^1 = {(x,y,1^k) : d_Γ ≤ k}, CGD^2 = the same with k in binary. Inputs with a central entry are rejected (poly-time test v = 0).

**The clauses of Theorems M-A and M-D of MachinesInBilinearMaps that are used (nothing else is assumed).**
- (M.0) A fixed concise bilinear B_0: Z^p × Z^q → Z^r with p, q ≥ 2.
- (M.Q) Its distances are taken over Q, i.e. along paths of rational points (field independence is not needed).
- (M.M) Membership for arbitrary inputs. For arbitrary points of P(U)(Q) ⊔ P(V)(Q) given as integer vectors in binary, "d_{G_{B_0}} ≤ k" is in NP for unary k and in NEXP for binary k.
- (M.H) Hardness. For every L ∈ NP (resp. NEXP) there is a poly-time map x ↦ (p_x, q_x, k_x), with p_x, q_x pure points given as integer vectors and k_x in unary (resp. binary), such that x ∈ L ⟺ d_{G_{B_0}}(p_x,q_x) ≤ k_x. For a c.e.-complete L there is a computable x ↦ (p_x,q_x) with x ∈ L ⟺ d < ∞.
Not used: cubic time faithfulness, the SL_2 format, any characteristic-p clause.

**Theorem 5 (CONDITIONAL on M.0, M.Q, M.M, M.H).** For N_lin = N(ω_{B_0}): CGC is c.e.-complete, CGD^1 is NP-complete, and CGD^2 is NEXP-complete, under poly-time many-one reductions (computable for CGC). The same holds for the Q-Lie algebra (Q^n ⊕ Q^m, ω) with elements as integer vectors.
*Proof.* Membership: reject central inputs. If x = y the distance is 0. If v_x ∥ v_y (rank test) it is 1. Otherwise classify [v_x], [v_y] as pure, edge point (B_0(u,v) = 0) or isolated mixed (then answer no). By Theorem 4(b), "d_ω ≤ k" is a disjunction of ≤ 4 instances "d_{G_{B_0}}(p,q) ≤ k − j", j ∈ {0,1,2}, with p, q pure and computed in poly time. NP and NEXP are closed under such disjunctions, so (M.M) applies. CGC is c.e. trivially, since rational paths are verified by evaluating B_0. Hardness: map x to the elements ((0,p_x),0) and ((0,q_x),0) (or the U-side analogue) with bound k_x, adjusted by 2 to convert rook steps into edges if MachinesInBilinearMaps counts u-steps. By Lemma 5.1 and Theorem 4(b) the distance is preserved. If [p_x] = [q_x], output a fixed yes-instance. ∎

**Theorem 5′ (abelian route group; PROVED modulo Thm 3′ dependencies).** For N_ab = N(ω_{B_U}) with B_U from §3: CGC is c.e.-complete. CGD^1 is in NP, and it is NP-complete iff P = NP. CGD^2 is in NEXP, and NEXP-hardness implies NEXP ⊆ P/poly.
*Proof.* By Lemma 5.1 and Theorem 4(b), instances reduce by ≤ 4-query disjunctions to rook-distance instances of B_U whose points are given by explicit integer vectors (encoding EX). Apply Theorem 3′ (and Theorems 2 and 3 with TimeFaithfulMachines Thm B for CGC). ∎

So the time-faithful nilpotent-group theorem with binary integer-vector inputs needs the linear route. The abelian route provably cannot give it (modulo P ≠ NP).

---

## 6. Candidates examined

| id | candidate | verdict | rung | reason |
|---|---|---|---|---|
| C01 | Serre global generation is essential to R2 | not a break | K3 | Step 1(c), elementary saturation |
| C02 | V(𝔽) off the Veronese image creates false edges | not a break | K3 | linear fibres L_α give leaves; V(𝔽)∩V(ℍ) = Σ_0 as schemes |
| C03 | mixed vertices shorten distances | not a break | K3 | leaves |
| C04 | non-reduced Σ | not a break | K3 | graph sees Σ_red; Σ_0 recovered as a scheme |
| C05 | non-closed L, char p break the lemma | not a break | K3 | linear algebra over L; char-free Lemma Q |
| C06 | any-degree clause without "no rational curves" | DEAD | K3 | Thm 1(iv) |
| C09 | Abelian-route NP-hardness with explicit (binary-vector) marks | DEAD unless P = NP | K1 | Thm 3′, Ogihara–Watanabe |
| C12 | N_ab NP/NEXP-complete with binary vectors | DEAD unless P = NP | K1 | Thm 5′ |

## 7. Open questions, ranked

1. The any-degree clause for the linear route. B_0 from MachinesInBilinearMaps has rational vertex spaces, so conics join everything (R1 Remark 1). Is there a fixed concise B with polynomial-size integer marks and an any-degree clause? Abelian vertex spaces are excluded for complexity by Theorem 3′, and rational ones by the conic. A vertex space without rational curves but with polynomially many points of each height fails Mahaney the same way, so the any-degree and explicit-NP-hard requirements look incompatible. Make that a theorem.
2. Characteristic p for Theorem 2: describe the finite configuration graph of 𝒮 mod m(p).
3. Any-degree analogue for ω: rational curves in the isotropic Grassmannian I_2(ω_B).
4. NEXP ⊆ P/poly in Theorem 3′(d) is only a consequence; is BCONN^2_EX in fact easier (e.g. in NP)?

