# Support-graph dichotomy for diagonal bilinear interfaces: proofs

Status: informal, not independently audited. The decidable side is proved modulo Diekert–Elder (arXiv 1701.03297, Theorem 14.2: equations with rational constraints in finitely generated virtually free groups are decidable). The universal side uses DPRM and J. Robinson's identity only.

## 0. Setting

Fix r ≥ 1 and a finite family 𝒢 of *diagonal forms* on ℤ^r × ℤ^r,

  G_λ(u, v) = Σ_{b ∈ S_λ} c_{λb} u_b v_b,  S_λ ⊆ [r], c_{λb} ∈ ℤ ∖ {0}.

S_λ is the *support* of G_λ and rank G_λ = |S_λ|. An *instance* has unknown rows u_1, …, u_p ∈ ℤ^r, unknown columns v_1, …, v_q ∈ ℤ^r, fixed constant rows and columns (integer vectors written into the instance), and equations G_λ(u, v) = κ (κ ∈ ℤ; u a row, v a column, unknown or constant). This is the *diagonal interface* 𝔇 = (r, 𝒢). Coordinates lying in no support never occur in an equation and are ignored.

The *support graph* Γ(𝔇) has vertex set [r] and an edge {b, b′} for every two-element support (several forms with the same support give one edge; their weight vectors may differ). Supports of size one are *rank-one forms*.

A *fixed universal instance* is an instance in which two right sides are a_0 + eσ and a_1 + nσ for a fixed integer σ ≠ 0 and all other data are fixed, solvable iff n ∈ W_e (W_e a standard numbering of the c.e. sets).

## 1. The port number of a diagonal interface

We use the definitions of PortNumberOfBilinearInterfaces (§1 there): slices must be *realisable*, i.e. cut out by equations against constant vectors. For a diagonal interface a column slice b + Q is realisable iff its annihilator Q^⊥ is spanned by functionals each supported in one support S_ν (the functionals G_ν(k, ·), k constant, are exactly the functionals supported in S_ν); likewise for rows. A *gate* under a form λ is a row slice a + Kp and a two-dimensional column carrier b + Q (or the mirror image) with λ|_{U×Q} of rank 2; its port number is 1 (the row input, always linked when rank λ ≥ 2) plus the dimension of the space RO(b + Q) of affinely readable functionals on Q. By Lemma 1.1 there, for a realisable carrier, a form μ reads exactly (Q ∩ rad μ)^⊥ provided dim(Q mod rad μ) < rank μ, and nothing otherwise. Here rad μ = K_μ := span{e_k : k ∉ S_μ}.

### Theorem 1 (port number)
- π(𝔇) = 0 iff every support has size ≤ 1.
- π(𝔇) = 3 iff some support has size ≥ 3, or Γ has an edge {b, b′} such that both b and b′ have a neighbour in Γ outside {b, b′}; equivalently, Γ contains a path with three edges or a triangle.
- Otherwise every support has size ≤ 2 and Γ is a star forest (every component is a star K_{1,k} or a single vertex); then π = 2 if some star has k ≥ 2 edges and π = 1 if Γ is a nonempty matching.

*Proof.* The equivalence of the two forms of the π = 3 condition: if every edge has an endpoint of degree 1, then each component has at most one vertex of degree ≥ 2 (if x, y of degree ≥ 2 lie in one component, the first edge of a shortest path from x to y has both endpoints of degree ≥ 2), so Γ is a star forest and contains neither a 3-edge path nor a triangle. Conversely an edge with both endpoints of degree ≥ 2 extends to a 3-edge path or lies in a triangle.

*Lower bounds.* If |S_λ| ≥ 3 pick b, b′, l ∈ S_λ and the carrier Q = span(e_b, e_{b′}) with all other coordinates pinned, coordinate l pinned to 1: λ itself reads every functional on Q (Q ∩ K_λ = 0 and dim Q = 2 < |S_λ|), so π = 3. If l – b – b′ – l′ is a path (l = l′ allowed: triangle) with forms λ on {b, b′}, μ on {l, b}, μ′ on {b′, l′}, take Q = span(e_b, e_{b′}): Q ∩ K_μ = K e_{b′} and Q ∩ K_{μ′} = K e_b, two different lines, and both μ, μ′ are admissible (dim(Q mod K_μ) = 1 < 2); they read e_b^* and e_{b′}^* respectively; with λ as gate form (Q ∩ K_λ = 0) the port number is 1 + 2 = 3. For a star with two edges {c, l_1}, {c, l_2} the same computation with λ on {c, l_1}, μ on {c, l_2} and Q = span(e_c, e_{l_1}) gives one readable functional (e_c^*), so π ≥ 2. A single edge gives a gate, so π ≥ 1. Without supports of size ≥ 2 no form has rank ≥ 2 and there is no gate: π = 0.

*Upper bounds (Γ a star forest, supports ≤ 2).* Let a gate use λ with S_λ = {b, b′} and carrier b_0 + Q, Q ∩ K_λ = 0; so Q projects isomorphically onto the coordinates b, b′. Realisability: Q^⊥ is spanned by functionals each supported in a single support, and each support lies inside one component of Γ. Hence Q^⊥ = ⊕_C (Q^⊥ ∩ span{e_k^* : k ∈ C}) over the components C, so Q = ⊕_C Q_C with Q_C supported on C. Since dim Q = 2 and Q projects onto the two coordinates b, b′ of the component C_0 of λ, Q = Q_{C_0}: Q is supported on C_0. A form μ supported in another component has K_μ ⊇ Q, so it reads (Q ∩ K_μ)^⊥ = 0. A form μ with S_μ = S_λ has K_μ = K_λ, Q ∩ K_μ = 0, and is not admissible. Rank-one forms read nothing (dim(Q mod K_μ) < 1 forces Q ⊆ K_μ). If C_0 is a single edge, nothing is read: π = 1. If C_0 is a star with centre c, then c ∈ {b, b′}, say b = c, and the other admissible forms have supports {c, l} with l ∉ {b, b′}. Since Q is a graph over the coordinates (c, b′), the set Q ∩ {v_c = 0} is a line ℓ_0, and Q ∩ K_μ ⊆ Q ∩ {v_c = 0} = ℓ_0. So every admissible μ reads a subspace of ℓ_0^⊥, which is one-dimensional, and π ≤ 2. The mirror (row carrier) case is identical. ∎

## 2. The universal side

### Theorem 2
If π(𝔇) = 3 then 𝔇 has a fixed universal instance; and over every integral domain R (same forms, unknowns in R^r) solvability of polynomial systems over R reduces to 𝔇-instances.

*Proof.* If some |S_λ| ≥ 3, the form G_λ restricted to the coordinates S_λ is an integral bilinear form of rank ≥ 3 and RankLawForIntegralBilinearForms, Theorem 2.1, gives the fixed universal instance (coordinates outside S_λ are invisible to G_λ). Over a domain R use Shitov's theorem as quoted in ThreeMechanismsPhaseDiagram 2.1 (rank ≥ 3 completion ≡ polynomial systems). Assume now all supports have size ≤ 2 and l – b – b′ – l′ is a path in Γ (l = l′: a triangle) with forms λ on {b, b′}, μ on {l, b}, μ′ on {b′, l′}; for each of the three supports fix one form and use only it. Write λ_b = c_{λb}, λ_{b′} = c_{λb′}, μ_l, μ_b, μ′_{b′}, μ′_{l′} for the weights.

**Step 1: vector types.** Every vector below has a set of *free* coordinates (unconstrained except by the equations listed) and *pins* at some other coordinates; a pin at coordinate k is imposed by one equation G_ν(u, e_k) = c_{νk}·π (constant column e_k, ν any form whose support contains k). Coordinates of a vector that are neither free nor pinned are never seen by the forms with which that vector is used. In every equation below, each active coordinate of the form contains at most one free factor, except the gate coordinate b, so every equation is affine except the gate, which has exactly one product of two unknowns.

A value X ∈ ℤ is *held* in a free slot with scale σ if the slot's content is σX. Two scales are used: σ_A = λ_b·m and σ_B = λ_{b′}·m, with m = μ_bμ′_{b′} (this m also covers the triangle adjustment).

**Pin rule.** In a two-coordinate equation of form ν between a row r with free coordinate β (pinned at γ) and a column s with free coordinate γ (pinned at β), we pin r_γ = c_{νβ}·t and s_β = c_{νγ}·t for a positive integer t fixed per equation type; then

  G_ν(r, s) = c_{νβ}·r_β·c_{νγ}t + c_{νγ}·c_{νβ}t·s_γ = c_{νβ}c_{νγ}t·(r_β + s_γ),

so with both slots of the same scale σ the prescribed value c_{νβ}c_{νγ}tσ·k forces X_s = −X_r + k: a **link**. Two links in a row give X ↦ X + k′, so copies and shifts by any integer are available.

**Sorts.** Links pair row slot β with column slot γ when {β, γ} is one of the three supports. They generate two sorts: A = {row b, column b′, row l′, column l} and B = {row b′, column b, row l, column l′} (for a triangle A = B). Sort A slots carry scale σ_A, sort B slots scale σ_B.

**Step 2: the two gates.**
*Gate I* (A × B → A). Row H = (x at b, pin λ_b·m at b′) and carrier column D = (y at b, w at b′, pin d at l, pin d′ at l′). Then

  G_λ(H, D) = λ_b·σ_AX·σ_BY + λ_{b′}·λ_bm·σ_AW = λ_bλ_{b′}mσ_A·(XY + W),

using σ_B = λ_{b′}m; prescribing 0 forces W = −XY. Readouts: a row R_y = (s at l, pin q at b) with G_μ(R_y, D) = μ_l·σ_BS·d + μ_b·q·σ_BY, and a row R_w = (s′ at l′, pin q′ at b′) with G_{μ′}(R_w, D) = μ′_{b′}·q′·σ_AW + μ′_{l′}·σ_AS′·d′. Choose d = μ_bμ′_{b′}, q = μ_lμ′_{b′}, d′ = μ′_{b′}μ_b, q′ = μ′_{l′}μ_b; both readouts become links (S = −Y + k, S′ = −W + k′). For a triangle (l = l′) the two pins d and d′ are the same pin of D, and the choice d = d′ = μ_bμ′_{b′} is consistent. The slot of R_y is row l ∈ B and the slot of R_w is row l′ ∈ A, matching the sorts of y and w. H's slot is row b ∈ A, linked by the pin rule.
*Gate II* (B × A → B), the mirror image: row H′ = (x at b′, pin λ_{b′}m at b), carrier D′ = (y at b′, w at b, pins at l, l′): G_λ(H′, D′) = λ_{b′}σ_Bσ_AXY + λ_b·λ_{b′}m·σ_BW = λ_bλ_{b′}mσ_B(XY + W) since σ_A = λ_bm. Readouts of D′: y (column b′, sort A) via μ′ into row l′ (A); w (column b, sort B) via μ into row l (B), with the same pin choices.

*Transfers.* Gate II with its B-input pinned to 1 (pin x-slot of H′ to σ_B·1) turns an A-value Y into the B-value −Y; Gate I with its A-input pinned to 1 turns a B-value into an A-value. So every value is available in both sorts, and Gate I (after transferring one factor to B) multiplies any two A-values.

**Step 3: integrality and the forcing direction.** All pins and prescribed values are integers by construction. Conversely, in any solution the pins hold exactly, every link equation is c·(content_r + content_s) = c·σk with c ≠ 0, so the slot contents differ by multiples consistent with the scale: the content of every slot linked to a slot holding σX holds σX′ with X′ ∈ ℤ, because the first slot of each chain is a pin σ·(integer) or a gate output, and each link preserves "content ∈ σℤ" (content_s = σk − content_r). Gate outputs: λ_bλ_{b′}mσ_A(XY + W) = 0 gives W = −XY ∈ ℤ, and content σ_AW. So every slot holds an integer value of its sort, and every gate forces its product relation.

**Step 4: compiling.** Let 𝒮 be a finite system over ℤ in gates z = xy, z = x + 1, z = 1, z = e, z = n (parameters e, n), whose solvability for given (e, n) is equivalent to n ∈ W_e (DPRM in straight-line form, Lemma 1.1 of FixedObjectUniversalityForDecisionProblems). Addition z = x + y is replaced by J. Robinson's identity: in a domain,

  z = x + y  ⟺  P(x+1, y, z+1) ∧ P(x+2, y, z+2),  P(x, y, z): (xz + 1)(yz + 1) = z²(xy + 1) + 1,

and P is a conjunction of products and successors (ThreeMechanismsPhaseDiagram, proof of 1.1). Give each variable a home slot (row b, sort A); realise successors and copies by pairs of links, products by Gate I (with one transfer), and the constants 1, e, n by pins of home slots (right sides σ_A·1, σ_A·e, σ_A·n: the only data depending on the parameters). Every requirement uses fresh vectors, so no position receives two requirements. The instance is solvable iff 𝒮 is, i.e. iff n ∈ W_e. Over a domain R the same instance (right sides now arbitrary elements for the pinned constants) reduces POLY(R) to 𝔇-instances; Robinson's identity needs only the domain property. ∎

**Remark 2.1 (triangle and hyperedge scaling).** Only the pin d of the carrier is shared by two equation types in the triangle; the explicit choice above handles it. For a single form of rank ≥ 3 used for all three roles the same adjustment works, but RankLaw 2.1 already covers that case.

## 3. The decidable side

### Theorem 3
Suppose every support has size ≤ 2, Γ is a matching (no two edges share a vertex), and for every edge {b, b′} all forms with that support are *sign-proportional*: c_{μb}/c_{μb′} = ±c_{λb}/c_{λb′}. Then instances of 𝔇 are decidable.

*Proof.* **Splitting.** The components of Γ (edges and single vertices) partition the coordinates of every vector, and every equation sees only one component; constants split likewise. So an instance is solvable iff each of its component instances is, and it suffices to decide one component.

**Single vertex b.** Equations c u_b v_b = κ: rank-one product systems over ℤ, decidable (ThreeMechanismsPhaseDiagram 4.2).

**Edge {b, b′}.** Write G(u, v) = c u_bv_b + c′ u_{b′}v_{b′} for one rank-two form on the edge (c, c′ ≠ 0). By sign-proportionality every rank-two form on the edge is s·G(u, M^εv) with s ∈ ℚ^×, ε ∈ {0, 1}, M = diag(1, −1). Divide each such equation by s (reject if the right side becomes non-integral, since G has integer values). Rank-one forms on the edge give equations d u_bv_b = κ or d u_{b′}v_{b′} = κ. Each is a finite disjunction: for κ ≠ 0, (u_b, v_b) ∈ {(δ, κ/(dδ)) : δ | κ/d}; for κ = 0, u_b = 0 or v_b = 0. Guess one disjunct per rank-one equation. What remains is a system of equations G(u_i, M^εv_j) = κ together with *coordinate pins* u_b = δ (or v_{b′} = δ, etc.) on single unknowns.

Now follow the proof of RankLawForIntegralBilinearForms, Theorem 1.1. Put w_j = J^{−1}Dv_j with D = diag(c, c′), J = (0 1; −1 0), so G(u, v) = det(u, w) and w_j ranges over the lattice Λ′ = J^{−1}Dℤ², of index |cc′|. Since D and M commute, G(u, Mv) = det(u, Nw) with N = J^{−1}MJ = diag(−1, 1) ∈ GL_2(ℤ), and NΛ′ = Λ′. After the zero and content guesses (as there), u_i = g_iA_ie_1 and w_j = h_jB_je_1 with A_i, B_j ∈ SL_2(ℤ), and each equation becomes, in GL_2(ℤ),

  A_iX_{ij} = N^εB_j,  X_{ij} ∈ L^±(d_{ij}) = {X ∈ GL_2(ℤ) : X_{21} = d_{ij}},

because det(Ae_1, NBe_1) = det(A)·(A^{−1}NB)_{21} (and det A = 1); L^±(d) is rational (RankLaw, proof of 1.2), N is a constant. The lattice condition on w_j is a union of cosets of Γ(|cc′|) (RankLaw 1.1).

*Coordinate pins are rational constraints.* A pin (u_i)_β = δ says (A_ie_1)_β = δ/g_i (reject if non-integral): for β the first coordinate this is A_i ∈ {A : A_{11} = k}, and for the second {A : A_{21} = k}. The latter is L(k); since (JA)_{21} = −A_{11}, the former is J^{−1}L(−k), a translate of a rational set, hence rational. A pin on a column coordinate (v_j)_β = δ is an affine condition on w_j = J^{−1}Dv_j of the form φ(w_j) = δ′ for a nonzero integral functional φ; writing φ = g′·(primitive) and completing the primitive functional to the first row of some C ∈ SL_2(ℤ), it becomes (CB_je_1)_1 = δ′/(g′h_j), i.e. B_j ∈ C^{−1}{X : X_{11} = k}, rational. Intersections of finitely many rational constraints on the same unknown are handled by introducing one copy of the unknown per constraint, equated by the trivial equation A = A′.

So the component instance is solvable iff one of finitely many computable systems of equations with rational constraints and constants over GL_2(ℤ) ≅ D_4 ∗_{D_2} D_6 (finitely generated, virtually free) is solvable, which Diekert–Elder Theorem 14.2 decides. ∎

## 4. The two open cells and what they look like

**(a) Star forests with a star of ≥ 2 edges (π = 2).** Smallest case: r = 3, forms u_1v_1 + u_2v_2 and u_2v_2 + u_3v_3 (the path with two edges). Every gate has one *trapped* port: a leaf coordinate of the carrier, seen only by the form of its own edge, together with the other carrier coordinate (Theorem 1, upper bound). Heuristically, eliminating the trapped coordinate y from a gate xy + w = κ leaves only the divisibility x | (κ − w) between linked values; reusing the carrier with a second partner gives (x_1 − x_2)y = κ_1 − κ_2, a bounded relation, because right sides are constants. Within the linked network there is no three-variable linear relation (that would need a two-free vector read by one form that sees both of its free coordinates and a third pinned one, which a star does not have). The resulting linked structure is (ℤ; affine unary maps, divisibility), whose existential theory is decidable (Lipshitz, by name). This is evidence, not a proof: the group method of §3 does not apply, because the planes {c, l_i} share the centre coordinate, which couples independent SL_2(ℤ)-systems by synchronisation constraints ((A)_{21} = (A′)_{11}-type), and rational constraints on direct products of virtually free groups are not covered by Diekert–Elder.

**(b) Matchings with non-sign-proportional weights (π = 1).** Smallest case: u_1v_1 + u_2v_2 and u_1v_1 + 2u_2v_2 on the same edge, used on different pairs that share a vector. Then w and its image under the non-unimodular twist diag(1, 2) both occur, which is the twisted shape of the open non-unimodular one-family Gram cell (RankLaw §3): an equation twisted by a partial isomorphism between finite-index subgroups of SL_2(ℤ), the group shape of SL_2(ℤ[1/2]). Two non-proportional forms observed on the *same* pair are harmless (they determine u_bv_b and u_{b′}v_{b′}, a rank-one finite disjunction).

## 5. Consequences for candidate invariants

1. *Coupled dimension.* Let the coupled dimension of 𝔇 be the largest number of coordinates in a connected component of Γ (or a support). The path with two edges has coupled dimension 3 and π = 2. No construction of round 1 or of this package makes it universal; in particular the quick arguments "two rank-two blocks sharing a coordinate are universal" fail at the trapped port. So the statement "coupled dimension ≥ 3 ⇒ universal" is unproved, and it is false if the read-out law (π = 3 ⇔ universal) is true. Cell (a) decides between them.
2. *Flattening ranks.* The interface tensor T = Σ_λ G_λ ⊗ e_λ of the path with two edges has flattening ranks (3, 3, 2); the standard rank-3 pairing B_3 (universal) has (3, 3, 1) and the triangle (universal) has (3, 3, 3). Any law of the form "universal iff the flattening ranks are ≥ (t_1, t_2, t_3)" would make the path universal. So if cell (a) is decidable, every flattening-rank law is refuted. The same holds for slice rank (bounded by the smallest dimension): B_3 has slice rank 1 and is universal, while the path has slice rank ≤ 2, so a monotone slice-rank threshold would also make the path universal.
3. *What survives.* The port number is the only invariant in this note that separates B_3, the triangle and the 3-edge path (π = 3) from the 2-edge path (π = 2) and the matchings (π = 1), and it agrees with every settled cell.
