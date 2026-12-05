# F4: closing C6's other inputs

Tags: [read] = read in source; [stmt] = statement read, proof not; [mem] = from memory.
Notation as [G1](CubeExchange.md) / [G4](Q7RigidityAndGluing.md): point (i,j,k) ↔ triangle x_ij⊗y_jk⊗z_ki; s(S) = |S| − R(T_S); ν(S) = max number of point-disjoint Q7 patterns (7 points of a combinatorial 2×2×2 subcube).

**Bottom line.**
- (a) Max induced pseudoforest is NP-hard on graphs of max degree 4, and on their 1-subdivisions (bipartite, max degree 4). PROVED by a three-line reduction from vertex cover at max degree 3 (GJS 1976 Thm 2.6, [read]).
- (b) G1's realisation lemma is PROVED in a different form: realise the **1-subdivision** H⁽¹⁾ instead of H. One cube per vertex of H, one "connector" cube per edge glued at two antipodal corners. No girth hypothesis needed; works for max degree ≤ 8. G1's girth sketch has a real gap (identification classes are trails, which girth does not bound).
- (c) de Groote's field scope: the paper is behind a captcha (not bypassed), unread. Every accessible source states the theorem over C or "K infinite of characteristic 0" (Burichenko). Over F_2: EVIDENCE only, an exhaustive C++ count gives exactly 36 rank-7 decompositions of ⟨2,2,2⟩, forming one Γ(F_2)-orbit, exactly one containing t0. So dG(F_2) and G4's Cor 1a hold computationally. F_q, q ≥ 3: no source, no check.
- (d) C6 assembled: MASKRANK_F is NP-hard over every field F (NP-complete over finite F) CONDITIONAL only on the lower-bound half of CONJ X for the explicit family S(G) below. de Groote is NOT an input of C6.

---

## 1. (a) Max induced pseudoforest at max degree 4 (PROVED)

Pseudoforest: every connected component has at most one cycle (#edges ≤ #vertices). pd(H) = minimum number of vertices whose deletion leaves a pseudoforest; max induced pseudoforest = |V(H)| − pd(H).

**Construction.** Let G be a simple graph of max degree ≤ 3, with n vertices and m edges. H(G) is G plus, for each u ∈ V(G), a triangle Z_u = {p_u, q_u, r_u} and the edge u p_u. Degrees in H: u has deg_G(u) + 1 ≤ 4, p_u has 3, q_u and r_u have 2. H⁽¹⁾ is H with every edge subdivided once.

**Lemma P (PROVED).** pd(H(G)) = pd(H(G)⁽¹⁾) = τ(G), the vertex cover number.

Proof. Write the argument for H⁽¹⁾; for H drop the subdivision vertices.
- Gadget Γ(u) := {u} ∪ (subdivision vertex of u p_u) ∪ Z_u⁽¹⁾ (a 6-cycle). For uv ∈ E(G), s_uv is its subdivision vertex.
- (≥) Let D be a deletion set with H⁽¹⁾ − D a pseudoforest. Put C = {u : D ∩ Γ(u) ≠ ∅} and F = {uv : s_uv ∈ D}.
  - If uv ∉ F and u, v ∉ C, then Γ(u) ∪ {s_uv} ∪ Γ(v) survives and is connected. It contains the two cycles Z_u⁽¹⁾ and Z_v⁽¹⁾, so its component has two cycles. Contradiction.
  - So C ∪ F covers E(G). Replacing each edge of F by one endpoint gives a vertex cover of size ≤ |C| + |F| ≤ |D|.
- (≤) Delete a minimum vertex cover C ⊆ V(G). Then:
  - for v ∈ C, Γ(v) ∖ {v} is a path plus a cycle (unicyclic);
  - for u ∉ C, all G-neighbours of u are deleted, so the component of u is Γ(u) plus the pendant leaves s_uw (unicyclic);
  - s_vw with v, w ∈ C is isolated. ∎

**Theorem A (PROVED).** Max induced pseudoforest (equivalently, pseudoforest vertex deletion) is NP-hard on simple graphs of max degree 4, and on simple bipartite graphs of max degree 4 (the H⁽¹⁾).

Proof. G ↦ H(G) or H(G)⁽¹⁾ is polynomial, and pd = τ(G) by Lemma P. Vertex cover is NP-complete on graphs of max degree 3: Garey, Johnson, Stockmeyer, "Some simplified NP-complete graph problems", TCS 1 (1976) 237–267, Theorem 2.6 ("Node Cover with node degree at most 3", reduction from 3SAT), [read, OCR scan]. ∎

- Self-audit on the smallest case, G = K2 (τ = 1). H has 8 vertices and two triangles joined through the path p_1–1–2–p_2. Deleting vertex 1 leaves the triangle Z_1 and the component {2} ∪ Z_2 with a pendant: OK. Deleting nothing leaves two cycles in one component: not a pseudoforest. pd = 1 ✓.
- Literature: Lewis–Yannakakis 1980 (hereditary node deletion) covers general graphs [mem]. I did not look for a bounded-degree statement there, because Theorem A makes it unnecessary.
- Novelty: none claimed. This is a routine gadget.

## 2. (b) The realisation lemma (PROVED, new form)

**G1's sketch has a gap (K1, reason).** G1 gives each cube fresh symbols, glues at even-weight corners, and identifies symbols along edges. A symbol of cube h is shared by the 2 even corners with that bit, so in each coordinate the identification classes are **trails** in H: they follow, at each vertex, one of the three pairings of its ≤ 4 edges. A cube collapses (α_h⁰ ~ α_h¹) iff a coordinate-trail returns to h through the opposite pair. Trails can be arbitrarily long (in a 4-regular graph a single closed trail can cover everything), so **girth does not prevent collapse**. A clever choice of transitions might avoid it, but the girth argument as sketched does not prove it. It is superseded by the construction below.

**Construction K(H) (any simple graph H of max degree ≤ 8).**
- Symbols. Index set in each coordinate t ∈ {i, j, k}: I_t = V(H) × {0,1}. Write (b,β)_t.
- Corner labels. At each b ∈ V(H), fix an injective map e ↦ c_b(e) ∈ {0,1}³ from the edges at b to corners. This needs deg b ≤ 8.
- Vertex cubes. C_b := {(b,0)_i,(b,1)_i} × {(b,0)_j,(b,1)_j} × {(b,0)_k,(b,1)_k}. Its corner c is the point P_b(c) := ((b,c_1)_i, (b,c_2)_j, (b,c_3)_k).
- Edge cubes. For e = b₁b₂, with c¹ = c_{b₁}(e) and c² = c_{b₂}(e):
  C_e := {(b₁,c¹₁)_i,(b₂,c²₁)_i} × {(b₁,c¹₂)_j,(b₂,c²₂)_j} × {(b₁,c¹₃)_k,(b₂,c²₃)_k}.
  - It is a genuine cube, since each pair has distinct owners.
  - Its corner 000 is P_{b₁}(c¹) and its corner 111 is P_{b₂}(c²). Its other 6 corners are **mixed**: they use symbols of both owners.
- S(H) := ∪ C_b ∪ ∪ C_e, a 0/1 mask in [2|V|]³. |S| = 8|V(H)| + 6|E(H)|.
- Owner of a symbol (b,β)_t := b. B-points (all three owners equal) are exactly the corners of the C_b. Mixed points have exactly two owners b₁ ≠ b₂ with b₁b₂ ∈ E(H).

**Lemma K (PROVED).** Put K = {C_b} ∪ {C_e}. Then:
1. Cube intersections: C_b ∩ C_{b′} = ∅ for b ≠ b′; C_b ∩ C_e = {P_b(c_b(e))} if b ∈ e, and ∅ otherwise; C_e ∩ C_{e′} = ∅ for e ≠ e′. Hence every point lies in ≤ 2 cubes, pairwise intersections have ≤ 1 point, and the intersection graph H(K) is exactly H⁽¹⁾.
2. Every combinatorial cube Q with |Q ∩ S| ≥ 7 belongs to K.

Proof of 1.
- Distinct vertex cubes use disjoint symbol sets.
- A mixed point of C_e has owner set e. So it lies in no C_b, and in no C_{e′} with e′ ≠ e, because H is simple.
- The B-points of C_e and C_{e′} are P_b(c_b(e)) and P_b(c_b(e′)). For a common endpoint b these differ, because c_b is injective. ∎

Proof of 2.
- Let Q = {x₀,x₁}×{y₀,y₁}×{z₀,z₁} with |Q∩S| ≥ 7. Choose P ∈ Q∩S such that all 6 other points of Q, except possibly its antipode, are in S. (Take the antipode of the missing point, or any point if none is missing.) Relabel so that P = (x₀,y₀,z₀).
- **Case 1: P is a B-point of b.** If x₁, y₁, z₁ are all owned by b, then Q ⊆ symbols of b, which has exactly two symbols per coordinate, so Q = C_b. Otherwise WLOG x₁ is owned by b₂ ≠ b.
  - P_i = (x₁,y₀,z₀) ∈ S has owners {b₂, b}. So it is a mixed point of the unique edge cube C_d, d = bb₂ (unique because H is simple). Hence y₀ = (b,c¹₂)_j and z₀ = (b,c¹₃)_k.
  - (x₁,y₀,z₁) ∈ S has owners ⊇ {b₂, b}, so it lies in C_d. Then z₁ ∈ {(b,c¹₃)_k = z₀, (b₂,c²₃)_k}, so z₁ = (b₂,c²₃)_k.
  - In the same way (x₁,y₁,z₀) gives y₁ = (b₂,c²₂)_j.
  - (x₀,y₁,z₁) has owners ⊇ {b, b₂}, so it lies in C_d and x₀ = (b,c¹₁)_i.
  - All six symbols are C_d's, so Q = C_d.
- **Case 2: P is a mixed point of C_d, d = b₁b₂.** WLOG x₀ is owned by b₂, and y₀, z₀ by b₁.
  - (x₀,y₁,z₀) and (x₀,y₀,z₁) contain both owners, so they lie in C_d. That forces y₁ = (b₂,c²₂)_j and z₁ = (b₂,c²₃)_k.
  - (x₁,y₁,z₀) contains both owners, so it lies in C_d, and x₁ = (b₁,c¹₁)_i, because x₀ = (b₂,c²₁)_i.
  - So Q = C_d. ∎

**Corollary K (PROVED).** S(H) satisfies E6's (i) and (ii) and CONJ X's pairwise-intersection hypothesis, with H(K) = H⁽¹⁾. By G1's E6, ν(S(H)) = max induced pseudoforest of H⁽¹⁾.
- Smallest check, H = K2: |S| = 8 + 6 + 8 = 22. H⁽¹⁾ = P₃, so ν = 3, and the conjectured value is R = 19.
- Remark: CONJ X is needed only on these "subdivided" complexes. Each edge cube is glued at two antipodal corners, and each vertex cube carries ≤ 4 attachment corners (in the C6 family).

## 3. (c) de Groote 1978: field scope

Sources read this work:
- de Groote II, TCS 7 (1978) 127–148, DOI 10.1016/0304-3975(78)90045-2: ScienceDirect serves a captcha. NOT bypassed. **Unread.**
- Burichenko 1408.6273 [read]. §4 standing hypothesis (line "Below K denotes an infinite field of characteristic 0"). Theorem 3 is transitivity of the isotropy group on optimal algorithms for S(2,2,2), "due to de Groote". Burichenko notes "vague places" in the proofs of dG's Props 2.9 and 2.10 and claims an independent proof that is not included.
- CILO 1610.08364 [read]: Thm 3.2 cites dG, working over C.
- Grochow–Moore 1708.08083, Kauers–Moosbauer 2206.00550 and 2212.01175, 2503.05467, 2507.13510 [read, grep]: all cite dG with no field discussion. Kauers–Moosbauer 2206.00550 work over Z_2 but do not claim dG there.
- 2611.23622 [read, grep]: uses dG over its standing field K (algebraically closed, char 0).
- A web-search summary claimed some source states dG "over an arbitrary field K". I could not locate that statement in any downloaded file, so it is **not confirmed**.

**EVIDENCE (computer search; not proof).**
- Over F_2 a 7-term decomposition is the same thing as 7 linearly independent rank-one N_r ∈ F_2^{4×4} whose span contains W = span{M_ij}.
  - If the N_r were dependent, T would have rank ≤ 6.
  - Given the N_r, the x-factors are unique and nonzero.
- Exhaustive count: **36 decompositions**.
- The orbit of D0 ∪ {t0} (Strassen's image, sum verified mod 2) under GL₂(F_2)³ ⋊ ⟨cyclic shift, transpose⟩ has size **36**. The action was checked to preserve T on every image.
- So dG(F_2) holds (one orbit, stabiliser of order 1296/36 = 36), and exactly **1** decomposition contains t0. This matches G4 Cor 1a (Q7 has a unique rank-6 decomposition over F_2) and its count 216/6 = 36.

Status table for dG(k) ("Γ(k) is transitive on rank-7 decompositions of ⟨2,2,2⟩"):

| field | status |
|---|---|
| C, char-0 infinite (incl. Q, R) | cited: Burichenko Thm 3 [stmt] + dG (unread); proof gaps flagged by Burichenko |
| F_2 | EVIDENCE: exhaustive computation (36, one orbit); no hand proof; dG's own scope unknown |
| F_q, q ≥ 3; char p infinite | UNKNOWN: no accessible source, no check |

So G4's Theorem 1 is: CONDITIONAL on cited char-0 statements over Q (Cor 1c, 1d); computationally confirmed over F_2 (Cor 1a); open over F_q, q ≥ 3 (Cor 1b).

## 4. (d) C6 as one theorem

**Family.** For a simple graph G of max degree ≤ 3, put H = H(G) (§1) and S(G) := S(H(G)) (§2), with any fixed injective corner labels. Write N(G) := |V(H⁽¹⁾)| = 8n + m and |S(G)| = 8·4n + 6(m + 4n) = 56n + 6m.

**CONJ X_sub (open input).** For every such G and the field F: R_F(T_{S(G)}) ≥ |S(G)| − ν(S(G)).
- This is the lower-bound half of CONJ X restricted to the family. The other half is unconditional (G4: packing gives R ≤ |S| − ν, using R(Q7) = 6 over every ring via D0).

**Theorem C6 (CONDITIONAL on CONJ X_sub over F).** MASKRANK_F = {(S, r) : R_F(T_S) ≤ r} is NP-hard under polynomial many-one reductions, for every field F. It is NP-complete when F is finite.

Proof.
- Unconditionally, Corollary K + E6 + Lemma P give ν(S(G)) = N(G) − τ(G), and the packing gives R ≤ |S(G)| − N(G) + τ(G).
- Under CONJ X_sub this is an equality: R_F(T_{S(G)}) = |S(G)| − N(G) + τ(G).
- So τ(G) ≤ k iff (S(G), |S(G)| − N(G) + k) ∈ MASKRANK_F. The map is polynomial, and Theorem A's source problem (VC at max degree 3) is NP-complete.
- NP membership over finite F: a decomposition with r ≤ |S| terms is a certificate. ∎

Inputs, and their status:
- E6 (G1, PROVED);
- the packing bound s ≥ ν (G4/G1, PROVED; D0 integral);
- Lemma K (PROVED here);
- Lemma P + GJS Thm 2.6 (PROVED / [read]);
- CONJ X_sub (OPEN).
- **Not used:** de Groote / Theorem 1, J_Z, CONJ Q.

Over Z the same statement holds with R_Z, CONJ X_sub over Z, and the integral packing. NP-hardness, not membership.

Weakest steps:
1. CONJ X_sub itself. Its base case is [F2](TwoCubesSharingAPoint.md) (two full cubes sharing a point, R ∈ [10,13]). The family here glues edge cubes at antipodal corners, so F2's base case is exactly the local configuration that matters.
2. Lemma K case 2: the "WLOG" relabelling of which coordinate is owned by b₂ uses the S₃ symmetry of the coordinates. Both the symbol sets and the mixed patterns are symmetric under permuting coordinates, so the relabelling is legitimate. Checked for the pattern (b₂,b₁,b₁); the other five patterns are images.
3. The GJS reference was read from an OCR scan. The theorem is standard: Garey–Johnson's book, problem GT1 [mem].
