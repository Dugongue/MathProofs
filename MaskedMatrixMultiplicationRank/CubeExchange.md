# G1: cancellation gadgets from Q7 / ⟨2,2,2⟩

> **Later corrections.**
> - The realisation sketch for C6 has a gap. [ConditionalNPHardness](ConditionalNPHardness.md) replaces it with Lemma K and proves the bounded-degree pseudoforest hardness (Lemma P), so C6 now depends only on the lower bound CONJ X_sub.
> - Since Conjecture Q is false, savings can also come from Bini corrections merging on shared virtual points ([BB12AndBiniBundles](BB12AndBiniBundles.md)); CONJ X_sub must account for them.


Tags: [read] = read in source this work; [stmt] = statement read, proof not; [mem] = from memory.
Notation as [M3](CoreCalculus.md) / [G4](Q7RigidityAndGluing.md): point (i,j,k) ↔ triangle x_ij⊗y_jk⊗z_ki; lines = variables; s(S) = |S| − R(T_S); ν(S) = max number of point-disjoint Q7 patterns.
A **cube** is a combinatorial subcube C = {a,a′}×{b,b′}×{c,c′}; T_C ≅ ⟨2,2,2⟩. Its **slice block** on the z-line z_ca is the 2×2 matrix with rows x_ab, x_ab′ and columns y_bc, y_b′c (diagonal = the points (a,b,c), (a,b′,c)).

**Bottom line.** No gadget with an exact rank shift was found. All Q7 / ⟨2,2,2⟩ mechanisms that create an off-block entry E_uv in the Thm L slice also *eat one diagonal unit* (E3–E5). In the natural cube constructions this lets the diagonal collapse, so the minrank encoding fails provably (C2, C3). What survives is a conditional NP-hardness route in which the saving is a packing number (C6), and its weak point is exactly G4's open essential-gluing case.

---

## 1. The exchange calculus (PROVED)

**Orbit terms.** O1 = { aα^T ⊗ bβ^T ⊗ cγ^T : (α·b)(β·c)(γ·a) = 1 } in the cube's coordinates (x-matrix indices (i,j), y (j,k), z (k,i)). t0 = x_ab⊗y_bc⊗z_ca ∈ O1.

**E1 (cube exchange; PROVED over every field, and over Z for t with primitive factors and pairings ±1).** For every t ∈ O1 and every mask S ⊇ C:

  R(T_S) ≤ 6 + R(T_{S∖C} + t).

Proof.
- Rescaling (a,α) → (λ1a, α/λ1) and likewise for the other two factors leaves t unchanged and multiplies the pairings by λ2/λ1, λ3/λ2, λ1/λ3. So all three pairings can be made 1.
- Choose Q with Qe1 = b and first row of Q⁻¹ equal to α^T. This needs α·b = 1: take Q⁻¹ = [α^T; ρ^T] with ρ ⟂ b, ρ ≠ 0. Choose R from (c, β) and P from (a, γ) the same way.
- g = (X,Y,Z) ↦ (PXQ⁻¹, QYR⁻¹, RZP⁻¹) fixes tr(XYZ) = T_C and maps t0 to t.
- Hence T_C − t = g(T_C − t0) = g(Q7). This has rank 6 by D0 ([G4](Q7RigidityAndGluing.md) §1.2; [M3](CoreCalculus.md) Thm 3).
- Then T_S = T_{S∖C} + t + (T_C − t). ∎

(Strassen's decomposition also contains one term of type (2,2,2), M1 = I⊗I⊗I. So the full term set of optimal decompositions is O1 ∪ O2 with O2 = {A⊗B⊗C : ABC = I}. Only O1 is used below.)

**E2 (six free positions of Q7; PROVED, every field).** Let Q7 = C ∖ {(a,b,c)}. Let E be t0 with exactly one factor moved one step along the cube, i.e. one of:
- x_a′b or x_ab′ in place of x_ab;
- y_b′c or y_bc′ in place of y_bc;
- z_c′a or z_ca′ in place of z_ca.

Then R(Q7 + λE) = 6 for every λ.
- Upper bound: Q7 + λE = T_C − (t0 − λE). Here t0 − λE ∈ O1. For example, x_ab⊗(y_bc − λy_b′c)⊗z_ca has b = e_b − λe_b′, β = e_c, and every pairing equals 1.
- Lower bound: R(T_C) − 1 = 6, using R⟨2,2,2⟩ = 7 [Winograd, mem; Hopcroft–Kerr over F_2, stmt via [G4](Q7RigidityAndGluing.md)].
- Off-block positions (z-picture): x_ab′⊗y_bc⊗z_ca and x_ab⊗y_b′c⊗z_ca. These are the two off-diagonal cells of the slice block z_ca. Each of them is individually free.
- Both together (λμ ≠ 0) is not an exchange: t0 − λE1 − μE2 has a rank-2 slice. Status: unknown.
- So **Q7 already "has" isolated off-block wildcards**, in the sense of free positions. The question is what happens when it is glued.

**E3 (trace-one law; PROVED).** Let t ∈ O1 be supported on the five lines of one slice block, namely x_ab, x_ab′, y_bc, y_b′c and z_ca. Then t = X⊗z_ca with X = (srqp)·αb^T, and the pairing condition (α·b)(rq)(ps) = 1 gives **tr X = 1**. No O2 term is supported there, because its x-factor is an invertible 2×2 matrix.
- So a slice-local exchange replaces the block I_2 (trace 2) by a rank-one idempotent X. Its net effect on the global slice is D ↦ D − Y with Y = I − X, again a rank-one idempotent.

**E4 (corner obstruction; PROVED).** Put E_uv := x_au⊗y_vc⊗z_ca, the Thm L wildcard of edge uv in the slice z_ca, whose diagonal points are p_w = (a,w,c).
- A cube has x_au, y_vc and z_ca among its lines iff it is {a,·}×{u,v}×{c,·}, so it contains p_u and p_v.
- E_uv is an E2-position of a Q7 in that cube only if the missing corner is p_u (y-shift) or p_v (x-shift).
- Hence, if both diagonals are in S, the "Q7 gadget" is a full cube C ⊆ S. Using E_uv then means exchanging t = x_au⊗(y_uc + λy_vc)⊗z_ca, i.e. X = E_uu + λE_uv. **The block keeps p_u and the off-block entry, and loses p_v.**

**E5 (eat lemma for substitution; PROVED for single substitution steps on fixed slices).** In a mask, the slice of a line is a sum of matrix units in distinct rows and columns, one for each point on the line. The substitution lemma (R(T) ≥ 1 + R(T′), with T′ = Σ_{α≠α0} e_α⊗(M_α + λ_α M_α0)) therefore creates λ-entries only in these places:
- z-line z_ki: at (x_ij, y_jk, z′), the z-fibres of the points on the line. These are in-block.
- x-line x_ij: at (x′, y_jk, z_ki), the x-fibres. The base points' own entries are deleted; they survive only as λ-multiples, with the same vector λ in every slice.
- y-lines: symmetric to x-lines.

E_uv lies on the y-fibre of p_u and on the x-fibre of p_v. Creating it by y-substitution of y_uc deletes p_u. Creating it by x-substitution of x_av deletes p_v. So **both the lower-bound technology (substitution) and the upper-bound technology (exchange) create E_uv only by eating a diagonal unit.** This extends M1's Lemma R from freeing to arbitrary substitution, for one step on fixed slices. It does not cover iterated steps through wildcard slices, so it is not a barrier theorem.

## 2. Kills of the Thm L simulation

**C2 (KILLED, PROVED).** For a graph G = ([N], E), let S_G have:
- diagonal points p_u = (a,u,c);
- for each edge e = uv, the cube C_e = {a, a′_e}×{u,v}×{c, c′_e} with fresh a′_e, c′_e.

So |S_G| = N + 6|E|, and distinct cubes meet exactly in a common diagonal point (checked on K3: C_12 ∩ C_23 = {p_2}, etc.).

Claim: R(T_{S_G}) ≤ 6|E| + τ(G) over every commutative ring, where τ(G) is the number of tree components (isolated vertices included).

Proof.
- Assign each vertex to an incident edge injectively, missing one vertex per tree component. In a component with a cycle, take a spanning unicyclic subgraph, orient the cycle cyclically and point the tree edges toward the cycle.
- Each cube then keeps its assigned diagonal point(s) and drops the others. That makes it a Q7 (rank 6), a full cube (7, with both endpoints assigned), or 6 points (rank 6, nothing assigned).
- The unassigned roots are single points.
- These pieces partition S_G. Count: 6 per cube, +1 per full cube, +1 per root, and every full cube absorbs two vertices, so the total is ≤ 6|E| + τ(G).
- Small checks: K2 gives 7 = R⟨2,2,2⟩ ✓. K3 gives 18 = 3·6 via Q7_12 ∌ p_2, Q7_23 ∌ p_3, Q7_31 ∌ p_1 ✓ (pairwise disjoint, union S). ∎

So G ↦ (S_G, 6|E| + 3) sends every graph with τ ≤ 3 to YES, and the minrank encoding fails. Here the saving N − τ(G) is just G4's lower locality ν ≤ s at work.

**C3 (KILLED, PROVED).** A general cube-decorated slice: arbitrary present diagonal points, and any multiset of cubes {a,a′_C}×{u_C,v_C}×{c,c′_C} with fresh coordinates. Then R ≤ |S| − m, where m is the maximum matching between cubes and their present diagonal points.
- With ≥ 2 cubes per edge and no isolated vertices, Hall holds, so m = N and R ≤ 6·#cubes. The rank no longer sees G at all.
- In exchange language: the global slice is M = D − Σ_cubes Y_C with Y_C ∈ {0} ∪ {rank-one idempotents on the block}, and diagonal choices already reach M = 0.

**C1 (KILLED as a mechanism).** By E3 and E4, every single-cube route to E_uv with both diagonals present goes through a trace-one block. A diagonal-preserving block [[1,λ],[μ,1]] is not available from one cube. With two cubes on one block, sums of two rank-one idempotents are available, but the diagonal mass then moves freely as in C3.

**C5 (KILLED).** An x-direction exchange on x_au leaves x_au⊗(y_uc + βy_uc′)⊗(z_ca + γz_c′a). This looks like a merge, but z_c′a is cube-private, so the mixed entry is an in-block wrong-slice cell, which freeing already gives. A genuine merge of two shared z's is a global restriction; a single rank-one exchange term does not produce one.

**C4 (BLOCKED).** Use Q7s on a dummy j-index w with p_w absent, giving free cells (u,w) and (w,v).
- In the slice z_ca these land in row or column w, whose diagonal is 0, so the slice completion is trivial (set them to 0).
- Effects through the dummy lines' other slices were not analysed.

## 3. A conditional route that survives (C6)

**E6 (PROVED).** Let K be a set of cubes with S = ∪K, such that:
- (i) every point lies in ≤ 2 cubes of K;
- (ii) every cube Q with |Q ∩ S| ≥ 7 belongs to K.

Let H(K) be the multigraph with one vertex per cube and one edge per shared point. Then

  **ν(S) = max{ |K′| : K′ ⊆ K, H[K′] is a pseudoforest }**,

where a pseudoforest has every component with #edges ≤ #vertices.

Proof.
- By (ii), every Q7 pattern is C ∖ {ω} for some C ∈ K, and two patterns in one cube overlap. So a packing is K′ ⊆ K together with omitted corners ω(C).
- C∖ω(C) and C′∖ω(C′) are disjoint iff every shared point is omitted by one of the two cubes.
- A point lies in ≤ 2 cubes, so it is exactly one edge of H. So a packing is an injective assignment of the edges of H[K′] to endpoints, which exists iff H[K′] is a pseudoforest (orientation with indegree ≤ 1). ∎
- Sanity checks: face-sharing cubes give 4 parallel edges, so they are never both chosen; ⟨2,2,3⟩ has s = 1 ✓. Line-sharing cubes give a double edge, and both are chosen, matching the exchange bound 12 for 14 points (X_A + X_B = I) ✓.

**CONJ X (OPEN).** For cube complexes with (i), (ii) and pairwise intersections ≤ 1 point, s(S) = ν(S).
- Consistent with: G4's exact 2×2×n matching law; ⟨2,2,4⟩ additivity; the C2/C3 constructions (where it predicts the packing value).
- The known counterexample to s = ν (⟨2,3,3⟩) violates (i).
- Base case: two cubes sharing one point (15 points, R ∈ [10, 13] by G4's split bound with B∖p = Q7). This is G4's C14 / BB12 with full cubes.

**C6 (CONDITIONAL).** If CONJ X holds, and max-degree-4 graphs can be realised as such complexes (SKETCH below), then MASKRANK_F is NP-hard over every field F, provided "max induced pseudoforest" is NP-hard on max-degree-4 graphs. The reduction is H ↦ (S_H, |S_H| − k) with s = ν = max induced pseudoforest.
- Hardness input: Lewis–Yannakakis 1980 (node deletion for nontrivial hereditary properties is NP-complete) [mem]. The bounded-degree version is NOT checked.
- Realisation SKETCH:
  - Give each cube coordinates from fresh symbols and use only even-weight corners (000, 110, 101, 011) as attachment points, so the up to 4 attachments of a cube pairwise differ in two coordinates.
  - Identify one symbol per coordinate along each edge.
  - Unintended intersections need shared symbols in all three coordinates, and unintended 7-point subcubes need two symbols per coordinate from the cubes involved. Ruling both out under a girth assumption on H has not been written out.
- This is the only path found to an exact NP-hardness statement. Its single hard input is a *lower bound*: point-glued cubes do not save more than the packing.

**C7 (SKETCH).** Håstad's variable slice V_i = I_2 with its two splits E11 + E22 and [[1,1],[0,0]] + [[0,−1],[0,1]] is literally the cube exchange I_2 = X + (I − X) of E3. A 3-SAT encoding by cube complexes therefore has the right upper-bound side. The lower bound hits the same wall as C6.

## 4. Weakest steps
1. C6 rests on CONJ X, which is unverified even for two cubes sharing a point. It also needs the realisation lemma and bounded-degree hardness of induced pseudoforest.
2. E5 covers single substitution steps on fixed slices only. Iterated or wildcard-slice substitutions are not covered, so "no gadget exists" is NOT proved.
3. R⟨2,2,2⟩ = 7 over every field is cited (Winograd [mem]; HK over F_2 [stmt]).
4. Novelty: no search beyond [M4](LiteratureAndBounds.md)'s literature sweep. The exchange calculus is a repackaging of the isotropy action; the S_G and C3 kills and E6 appear new.

Kill count: 4 KILLED (C1, C2, C3, C5), 1 BLOCKED (C4). PROVED: E1–E6. CONDITIONAL: C6. SKETCH: C7.
