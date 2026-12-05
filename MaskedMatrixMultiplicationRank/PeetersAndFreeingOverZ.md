# G3: Peeters read and reproved; J_Z; Lemma 13′


## 0. Source found: Peeters 1996 is open access

- Peeters, *Orthogonal representations over finite fields and the chromatic number of graphs*, Combinatorica 16(3) (1996) 417–431. The Tilburg repository serves the published version: https://repository.tilburguniversity.edu/bitstreams/74fa785e-6714-475f-8801-78a03fdd9fdd/download
  - [read] §1 and §2.1 (definitions), Prop 2.1, and §3 (Theorem 3.1 and its proof).
- **Convention warning.** Peeters says A "fits" G when A_ii ≠ 0 and A_ij = 0 for i, j **adjacent**. Haemers' convention, used by Chawin–Haviv and by M1, puts the zeros on **non-adjacent** pairs. So Peeters' RANK-3 for G is minrk ≤ 3 for the complement Ḡ in M1's convention.
- **Thm 3.1 (Peeters) [read].** Fix a field F, and let 𝓜(G) be any class of matrices fitting G that contains a matrix of rank χ(G). Then "does 𝓜(G) contain a rank-3 matrix?" is NP-hard. Cor 3.1: NP-complete for M_1, M_2, M_3 over finite fields.
  - M_3 is all fitting matrices, M_2 the symmetric ones, M_1 the symmetric ones with unit diagonal.
- Peeters calls the key gadget step "an exercise" and gives a figure that came out garbled in the text dump. I re-derived the gadget and did the exercise in §1, so the proof below is complete and independent of that figure.

## 1. Theorem P (PROVED; read in source and reproved): minrank ≤ 3 is NP-hard over every field, and over every integral domain with unit diagonal

**Gadget.** For vertices i < j of the input graph G = (V, E), add four new vertices a, b, c, d (private to the pair) and the 9 edges

  ia, ib, ab, jc, jd, cd, id, ja, bc.

This is H_ij: two triangles iab and jcd joined by the edges id, ja, bc. It is exactly the 9 pairs that are bichromatic in both colourings listed by Peeters: {i,c}{a,d}{b,j} and {i,j}{a,c}{b,d}.

f(G) = G ∪ ⋃_{i<j} H_ij. It has |V| + 4·C(|V|,2) vertices and is built in polynomial time.

**(1) f(G) is 3-colourable iff G is.**
- Fix the colours i = 1, a = 2, b = 3 on the triangle iab.
- d ~ i gives d ∈ {2, 3}; c ~ b gives c ∈ {1, 2}; j ~ a, c, d.
- If d = 2: c = 1 and j = 3. If d = 3: c = 2 and j = 1.
- So H_ij has exactly the two colourings named above. In one j takes b's colour (j ≠ i); in the other j takes i's colour.
- Hence any colouring of i and j, equal or different, extends to H_ij, and the gadgets for different pairs are disjoint apart from i and j.

**(2) Gadget rigidity (Peeters' "exercise").** Work over any field K. Let p_x, l_x ∈ K³ satisfy p_x·l_x ≠ 0 for every vertex x, and p_x·l_y = 0 = p_y·l_x for every edge xy of H_ij (an orthogonal birepresentation). Then there are two cases:
- either p_j ∥ p_i, p_c ∥ p_a, p_d ∥ p_b, and the same with l in place of p;
- or p_j ∥ p_b, p_c ∥ p_i, p_d ∥ p_a, and the same with l.

Proof.
- The triangle iab makes p_i, p_a, p_b a basis, with l_i, l_a, l_b the dual directions. Change basis so that p_i, p_a, p_b = e1, e2, e3; then l_i ∝ e1, l_a ∝ e2, l_b ∝ e3.
- The edges id, bc, ja give: p_d, l_d ∈ ⟨e2, e3⟩; p_c, l_c ∈ ⟨e1, e2⟩; p_j, l_j ∈ ⟨e1, e3⟩.
- Write p_j = (j1, 0, j3), l_j = (η1, 0, η3), and so on. The edges jc, jd, cd give the six equations
  j1γ1 = c1η1 = 0, j3δ3 = d3η3 = 0, c2δ2 = d2γ2 = 0.
- The non-isotropy conditions are j1η1 + j3η3 ≠ 0, c1γ1 + c2γ2 ≠ 0, d2δ2 + d3δ3 ≠ 0.
- If j1η1 ≠ 0: then γ1 = c1 = 0, so c2γ2 ≠ 0, so δ2 = d2 = 0, so d3δ3 ≠ 0, so η3 = j3 = 0. This is the first case.
- Otherwise j3η3 ≠ 0. The same chain run the other way gives the second case. ∎

**(3) The reduction.** Let M be a matrix fitting f(G) (Peeters' convention) of rank ≤ 3. Write M = PᵀL, with p_x, l_x ∈ K³.
- If [p_u] ≠ [p_v] for u, v ∈ V, then by (2) case 2 for H_uv (or H_vu): p_v ∥ p_b and l_v ∥ l_b, so p_u·l_v = 0 = p_v·l_u.
- So four vertices of V with distinct classes [p] would give a 4×4 diagonal submatrix with nonzero diagonal, i.e. rank 4. Contradiction. Hence there are at most 3 classes.
- If [p_u] = [p_v], then (2) case 1 gives l_u ∥ l_v too. So uv ∉ E, because p_u·l_v ≠ 0 but M_uv must be 0 on edges.
- Therefore u ↦ [p_u] is a proper 3-colouring of G.
- Conversely, a 3-colouring gives C_xy = [same colour], which equals Σ_colours 1_c 1_cᵀ: it is 0/1, has unit diagonal and rank ≤ 3, and it fits f(G).
- f(G) contains triangles, so minrank ≥ 3. Hence

  **χ(G) ≤ 3 ⟺ minrk_K(complement of f(G)) ≤ 3 (Haemers convention) ⟺ = 3, for every field K.**

**Corollary P1 (PROVED).** For every integral domain S (Z in particular), "unit-diagonal minrank ≤ 3 over S" (M2's minrk¹_S) is NP-hard.
- The witness C is integral with unit diagonal, and C = Σ 1_c1_cᵀ is an S-factorisation with 3 rows.
- The lower bound passes through Frac S.

**Corollary P2 (PROVED, new): Thm L over Z without J_Z.** Take M1's T_G with G = complement of f(H). Then:
- H 3-colourable ⇒ rank_S T_G ≤ |E⃗| + 3, by the integral decomposition C⊗g0 + Σ_arcs E_uv⊗(g_uv − C_uv g0). This is Shitov's Lemma 15 argument.
- H not 3-colourable ⇒ rank_S T_G ≥ rank_{Frac S} T_G = |E⃗| + minrk ≥ |E⃗| + 4.

So **rank of 0/1 linear-support tensors is NP-hard over every integral domain, Z included.** This uses neither J_Z nor Lemma 13′. M1's Thm L is now unconditional (its Peeters dependence is discharged).

**Self-audit.**
- G = K4: f(G) ⊇ K4, which forces a 4×4 diagonal, so rank ≥ 4. ✓
- G = one edge ij: H_ij plus the edge ij leaves only colouring 1. In (3), [p_i] ≠ [p_j] because the edge forces it. ✓
- G = two non-adjacent vertices: both cases of (2) are allowed, and rank 3 is achieved. ✓
- Field-independence: (2) uses only "xy = 0 ⇒ x = 0 or y = 0". No characteristic assumption, and it works over F_2. ✓

**Weakest step.** None of substance. The garbled Fig. 2 was reconstructed from the two colourings Peeters states in the text, and the 9-edge count matches. A reconstruction error could not affect correctness, because the proof above is self-contained for the gadget as defined here.

## 2. J_Z (freeing over Z): OPEN, with three structural results

Setting: T' = T + E_ab⊗z*, where z* is a fresh third-mode coordinate. J_Z claims rank_Z T' = 1 + min_{w∈Z^K} rank_Z(T + E_ab⊗w). The ≤ direction holds over every ring.

**J1 (PROVED): J holds over every local ring A** (Z_(p), Z_p, fields).
- Let T' = Σ x_t⊗y_t⊗(c_t + φ_t z*). The (a,b) entry of the z*-slice gives 1 = Σ φ_t x_t[a] y_t[b].
- In a local ring a sum of non-units is a non-unit, so some φ_s is a unit.
- Put w = −c_s/φ_s ∈ A^K. Then T + E_ab⊗w = Σ_t x_t⊗y_t⊗(c_t + φ_t w), and term s vanishes. ∎
- Over Z the same argument works whenever some φ_s divides c_s, for example φ_s = ±1.

**J2 (PROVED): no congruence counterexample exists.**
- By J1, for every prime p the freed problem reaches rank r − 1 at a p-integral w.
- So any counterexample to J_Z is a genuine local–global failure: congruence (mod p^k) obstructions are impossible.
- Concretely: in the 2×2×2 test family below, a hyperdeterminant non-square class modulo 4 or 32 would need c^1, c^2 ∥ φ mod p, and that forces n0 ≡ 0. Checked by hand for p = 2, 3, 5; J1 explains why this always happens.

**J3 (PROVED): M2's example is not a counterexample.**
- Take M_t = u_tu_tᵀ with u = (1,5), (1,3), (1,4), φ = (6, 10, −15) (so Σφ_tM_t = E11), T = Σ_t M_t⊗e_t ∈ Z^{2×2×3}, T' = T + E11⊗z*.
- rank_Z T' = 3: the M-decomposition gives ≤ 3, and the slices span Sym₂ over Q, so ≥ 3.
- That decomposition has no freeable term, since −e_t/φ_t ∉ Z³. But w = (−26, −7, −15) gives

  T + E11⊗w = (1,1)(1,1)ᵀ ⊗ (65, 21, 40) + (3,2)(3,2)ᵀ ⊗ (−10, −3, −6).

  All three slices were checked entrywise, e.g. slice 1 = [[−25,5],[5,25]] = 65R1 − 10R2.
- So J_Z holds here, through a decomposition unrelated to the original one.
- How w was found:
  - the slice-span drop is the plane 6w1 + 10w2 − 15w3 = −1;
  - on it the restricted hyperdeterminant is D = (λ−1)² + 16(μ+1) in lattice coordinates, a perfect square on the whole line μ = −1;
  - the two isotropic vectors r1 = (3,6,−8), r2 = (35,65,−91) (M-coordinates) satisfy r1×r2 = w, so they generate the full plane lattice (index 1).

**Status.** J_Z is OPEN. M2's failure of the standard proof is real, but it is not a counterexample. Any counterexample must be global (J2). Masks: no specific result. Note that Corollary P2 removes the main reason J_Z was needed (Thm L over Z).

## 3. Lemma 13′ (M2): KILLED, and the Shitov Lemma-16 route is dead for every unit-diagonal pattern

**Statement killed.** M2's Lemma 13′ says: if W1+W2+W3 (rank-one over K) completes D(F), and a rank-one W0 agrees off * with Σλ_iW_i, then W0 = μW_i. This is false whenever a rank-3 completion exists, which is exactly the case where Lemma 16 needs it.

**Proposition B (PROVED, any field, any unit-diagonal pattern).** Let M = PᵀL be a rank-3 completion of a unit-diagonal pattern, i.e. the only specified nonzero entries are on the diagonal. Pick a vertex v with some nonzero off-diagonal entry in row v or column v of M.

- Choose a frame with p_v ∥ e3 and l_v^⊥ = ⟨e1, e2⟩, and let W_i be the coordinate pieces (row i of P)ᵀ(row i of L).
- Then rows v and columns v of W1 and W2 vanish, so W3 carries row v and column v of M entirely.
- Every specified entry (v, y) with y ≠ v is a 0, so W3[v,y] = 0 there; likewise in column v.
- Define W0 from W3 by multiplying row v by s and column v by 1/s, with s ≠ 0, 1.
  - W0 is rank one.
  - W0 agrees with W3 at every specified entry, with λ = (0,0,1).
  - W0 is not proportional to W1, W2 or W3: it differs from W3 by a factor s on the nonzero arc entries of row v, and W1[v,v] = W2[v,v] = 0 ≠ W0[v,v].

For D(F) take v = e3, at any Q-solution. Row e3's specified entries are the E-row and the zeros ψ ≡ 0 or ±f. Every neighbour y has l̂_y[3] = 0, because f(y) = 0 at the solution. So {row e3, column e3} is an isolated component of W3's support graph.

The difference from Shitov's B(F): B specifies the nonzero constants (e.g. B(e3 | (1,0,1)) = 1), and those entries connect the component. Z1 turned them into *, which is forced in a unit-diagonal pattern.

**Proposition B′ (PROVED): Lemma 16's conclusion also fails over K.** With W0 as above, pick an arc a* at v with δ_{a*} := (W3 − W0)_{a*} ≠ 0, and set α = g0 + (g_{a*} − m_{a*}g0)/δ_{a*}. Then

  T_D = W1⊗g0 + W2⊗g0 + W3⊗α + W0⊗(g0 − α) + Σ_{a≠a*} E_a⊗(g_a − m_a g0 + δ_a(g0 − α))

is a K-decomposition with |A| + 3 terms and four nontrivial terms. Here W3 − W0 is supported on the arcs at v, and the a* term cancels by the choice of α.

So "at most 3 nontrivial terms" cannot be proved for any T_D. Any proof of rank_Z T_D ≤ |A|+3 ⇒ integral completion needs a new idea: integrality of a decomposition that is not rigid.

**Status.**
- Lemma 13′: KILLED (counterexample, any solvable F).
- LINRANK_Z Σ1-hardness through Z1: OPEN. The Shitov route is blocked by Prop B, and J_Z is open.
- Separately, LINRANK_Z NP-hardness is now PROVED (P2).

## 4. Kill / status count

PROVED: Thm P (Peeters, read and reproved), P1, P2, J1, J2, J3, Prop B, B′. KILLED: Lemma 13′; Shitov-Lemma-16 transfer to unit-diagonal patterns; congruence counterexamples to J_Z. OPEN: J_Z; LINRANK_Z Σ1-hardness; MASKRANK (untouched).
