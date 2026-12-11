# Frame schemes and the existential theory of a group — proofs

Status: informal, not independently audited.

## 0. Definitions

**Frame schemes.** A *frame scheme* Ω = (V, E, T) consists of
- a finite set V of *nodes*;
- a finite set E of *darts*; each dart d has a tail t(d) and a head h(d) in V with t(d) ≠ h(d). Darts with the same unordered pair of endpoints are *parallel*;
- a set T of *declared triangles*. A triangle is a triple of darts whose endpoint pairs are {i,j}, {j,k}, {i,k} for three distinct nodes i, j, k.

The *degree* of a dart is the number of declared triangles containing it. Δ(Ω) is the maximum dart degree.

**Gains.** Let G be a group. A *gain function* is a map φ : E → G. For a dart d traversed against its orientation write φ(d⁻¹) = φ(d)⁻¹. The *holonomy* of a closed walk d₁^{±1} ⋯ d_m^{±1} is the product of the gains in order. A triangle is *balanced* if its holonomy is 1 (this does not depend on the starting point or direction).

**Faithful G-realisation.** φ is a faithful realisation of Ω if
1. every declared triangle is balanced;
2. parallel darts have different gains, after orienting them the same way: if d, d′ are parallel with t(d) = t(d′) then φ(d) ≠ φ(d′), and if t(d) = h(d′) then φ(d) ≠ φ(d′)⁻¹.

Undeclared triangles may be balanced or not.

FRAME_G is the problem: given Ω, decide whether it has a faithful G-realisation. FRAME_G^{≤d} is the restriction to Δ(Ω) ≤ d.

**Dictionary with the Dowling geometry.** For |V| = n, the Dowling geometry Q_n(G) has joints e_1, …, e_n and, on each coordinate side e_ie_j, one point a_ij(g) for every g ∈ G, where a_ji(g) = a_ij(g⁻¹). Its non-trivial lines are the coordinate lines and the transversal lines {a_ij(g), a_jk(h), a_ik(gh)} (Dowling 1973). A dart is a point on a prescribed side, a declared triangle is a declared transversal line, and condition 2 is distinctness of points. A transversal line meets the side e_ie_j in exactly one point, so a declared point lies on a declared transversal line only if it equals the line's point on that side, which condition 2 excludes. Thus a faithful G-realisation is exactly a faithful realisation, in the sense of the Desargues package, of the scheme of points and transversal lines inside Q_n(G), with each point on a prescribed side. As in that package, faithfulness polices only declared lines.

**The theory.** conj-Th_∃⁰(G) is the set of true sentences ∃x̄ (⋀_i u_i(x̄) = 1 ∧ ⋀_j w_j(x̄) ≠ 1), where u_i and w_j are words in x̄^{±1}. There are no constants. Th_∃⁰(G) allows arbitrary positive Boolean combinations of atoms. Th_∃⁰(G) is NP-reducible to conj-Th_∃⁰(G): guess which disjuncts hold.

**Flat normal form.** Every conjunctive sentence can be rewritten in polynomial time so that its atoms are
- xy = z (x, y, z variables, not necessarily distinct),
- x ≠ y.

Introduce a variable for every prefix of every word. A letter x⁻¹ is handled by a new variable x′ with xx′ = e, where e is a variable with ee = e (so e = 1). Then w ≠ 1 becomes v ≠ e for the variable v of the full word w.

**Switching.** For η : V → G, the switched gain function is φ^η(d) = η(t(d))⁻¹ φ(d) η(h(d)). Holonomies of closed walks based at v are conjugated by η(v). So switching preserves balance of every triangle and condition 2 (parallel darts have the same endpoints). If F ⊆ E is a forest, there is η with φ^η ≡ 1 on F: on each tree, fix η at a root and propagate along the tree.

## 1. The fundamental-group lemma

Let X(Ω) be the 2-complex whose 1-skeleton is the multigraph (V, E), with one 2-cell glued along each declared triangle. For a pair of parallel darts d, d′, the *digon loop* is d·d′⁻¹ (orient d′ like d first).

**Lemma 1.1.** Let X(Ω) be connected and let v ∈ V. Up to switching, gain functions in which every declared triangle is balanced correspond bijectively to homomorphisms ρ : π₁(X(Ω), v) → G, up to conjugation. Under this correspondence, φ is faithful iff ρ(γ) ≠ 1 for every digon loop γ (based at v along any path; the condition does not depend on the path).

*Proof.* Gain functions modulo switching are flat G-connections on the graph, that is, homomorphisms π₁(graph, v) → G up to conjugation: choose a spanning tree, switch it to 1, and read off the gains of the other darts as the images of the free generators. The 2-cells impose exactly the relations "holonomy of a declared triangle = 1", so balanced gain functions modulo switching are Hom(π₁(X), G)/conj. The holonomy of the digon loop of d, d′ is φ(d)φ(d′)⁻¹ after switching the path to 1, and it is ≠ 1 iff φ(d) ≠ φ(d′). Conjugation does not change whether an element is 1. ∎

So FRAME_G asks: given a finite 2-complex X and finitely many loops γ_j, is there a homomorphism π₁(X) → G that is nontrivial on every γ_j? This is a conjunctive existential sentence over G (a presentation of π₁ with words for the γ_j). DeVos, Funk and Pivotto use a 2-cell complex of the same kind to test group-labellability of biased graphs. There, the balanced class is prescribed exactly; here, undeclared triangles are free.

## 2. Universality at degree 3

**Theorem 2.1.** For every group G, FRAME_G^{≤3} and FRAME_G are both polynomial-time many-one equivalent to conj-Th_∃⁰(G). The reductions do not depend on G.

*Upper bound.* Given Ω, take one variable per dart, the equation "holonomy = 1" for each declared triangle, and the inequation φ(d) ≠ φ(d′)^{±1} for each parallel pair. ∎

*Lower bound.* Let Σ be a flat conjunctive sentence (§0). We build Ω_Σ with Δ ≤ 3.

*Reference star.* A hub node 0. Each other node i that ever carries an identity dart (see below) gets one reference dart r_i : 0 → i. These darts form a star, hence a forest.

*Identity darts.* An identity dart is a dart e : j → k (j, k ≠ 0) together with the declared triangle (r_j, e, r_k), meaning r_j e r_k⁻¹ = 1.

*Move.* A *move* of a dart x : a → b to a target pair (p, q) of nodes uses a private fresh node s and three identity darts, and produces darts x₁ : s → b, x₂ : s → q, x₃ : p → q with declared triangles:
- (e₁, x, x₁⁻¹) with e₁ : s → a, i.e. e₁ x = x₁;
- (x₁, e₂, x₂⁻¹) with e₂ : b → q, i.e. x₁ e₂ = x₂;
- (e₃, x₂, x₃⁻¹) with e₃ : p → s, i.e. e₃ x₂ = x₃.

*Copy tree.* Each variable x of Σ gets a home dart on two fresh nodes. Let m_x be the number of occurrences of x in atoms. We need m_x darts carrying x, each used once. Arrange them in a binary tree: each dart of the tree is moved at most twice, either to fresh target pairs (internal copies) or to the pair required by an atom.

*Atoms.*
- For xy = z, take three fresh nodes p, q, r. Move a copy of x to (p, q), a copy of y to (q, r), and a copy of z to (p, r). Declare the triangle (x₃, y₃, z₃⁻¹), meaning xy = z.
- For x ≠ y, take two fresh nodes p, q and move a copy of x and a copy of y to (p, q). Declare nothing more. The two final darts are parallel.

Ω_Σ has size O(|Σ|).

**Claim A (pair count).** The only parallel pairs in Ω_Σ are the final pairs of the atoms x ≠ y.
- Every dart produced by a move other than a final dart contains the private node s of that move.
- Identity darts e₁ = (s, a) and e₃ = (p, s) contain s as well. The two of the same move are not parallel unless a = p. This never happens, because targets are fresh relative to the source dart.
- e₂ = (b, q) joins an old node b to a target node q. The final darts at q join q to target nodes, and target nodes are distinct from the endpoints of source darts.
- Two moves into the same atom use different source darts and different private nodes. Their e₂ darts end at different target nodes, or at the same target node from different source nodes b.
  - In a product atom the three final darts lie on the three different pairs pq, qr, pr.
  - In an inequation atom the two final darts form the intended parallel pair.
- Reference darts are the only darts at 0.

**Claim B (degree).** Every dart lies in at most 3 declared triangles.
- Identity darts: 2 (their reference triangle and one move triangle).
- Intermediate darts x₁, x₂: 2.
- Tree darts: 1 (creation) + ≤ 2 (moves out) = 3. Home darts: ≤ 2.
- Final darts: ≤ 2 (creation and one atom triangle).
- Reference dart r_i: as many triangles as identity darts at node i.
  - A private node s carries e₁ and e₃: 2.
  - A tree or home dart's endpoints carry one identity dart from the move that created it and one per move out: ≤ 3.
  - Atom nodes p, q, r carry one identity dart per final dart ending there: ≤ 2.

**Soundness.** Let φ be a faithful realisation. Switch the reference star to 1 (§0). Every identity triangle then gives φ(e) = 1, and each move gives x₃ = x₂ = x₁ = x. By induction on the copy tree, all darts carrying x have the same gain; call it x̂. Product atoms give x̂ŷ = ẑ. Inequation atoms give x̂ ≠ ŷ, by condition 2 on their final pair. So Σ holds in G.

**Completeness.** Let x̂ satisfy Σ. Put φ = 1 on reference and identity darts, and φ = x̂ on every dart carrying x. Every declared triangle is balanced. By Claim A the only parallel pairs are inequation pairs, which get x̂ ≠ ŷ. So φ is faithful.

This proves Theorem 2.1. ∎

**Role of the gadget.** The Desargues gadget forces three declared points onto an undeclared line. Here the move gadget forces two darts on different sides to carry the same value without any declared relation between them, through a reference frame that is gauged away. In both cases this is what lets each atom be used locally with bounded degree.

## 3. Low degree

**Proposition 3.1 (degree 0).** For every G, FRAME_G^{≤0} is decidable in linear time: Ω is realisable iff every class of mutually parallel darts has at most |G| darts.

*Proof.* With no triangles, darts on different pairs are unconstrained. Within a class, orient all darts alike and give them distinct values. ∎

**Proposition 3.2 (degree 1, infinite G).** If G is infinite, every frame scheme with Δ ≤ 1 is realisable.

*Proof.* The declared triangles are pairwise dart-disjoint. Process them one at a time, assigning values that differ from every value already placed on the same pair (with the orientation convention). For a triangle (x, y, z) with xy = z, there are finite forbidden sets F_x, F_y, F_z.
- Choose x ∉ F_x.
- Choose y ∉ F_y ∪ x⁻¹F_z, a finite set.
- Put z = xy.

Then give the darts in no triangle values avoiding their finite forbidden sets. ∎

**Proposition 3.3 (degree 2: pseudo-surfaces).** If Δ(Ω) ≤ 2, then each component of X(Ω) is homotopy equivalent to a wedge of closed surfaces and circles. Hence π₁ is a free product of closed-surface groups and a free group.

*Proof.* Every edge lies in at most two 2-cells, so the union of the closed 2-cells is a compact surface S with boundary, with finitely many points identified. To see this, split each vertex into one copy per component of its link; the links are graphs of maximum degree 2. Identifying k points is homotopy equivalent to attaching a tree on them. The 1-cells in no 2-cell, and the attachment of S, add a graph. The components of S with boundary are homotopy equivalent to graphs, and spheres contribute nothing. ∎

So FRAME_G^{≤2} is the *surface fragment* of conj-Th_∃⁰(G):

  ∃ (quadratic surface relations on disjoint variable blocks) ∧ (arbitrary inequations).

The surface fragment can be strictly easier than the full theory: see the companion package HeisenbergFramesAndTheWallAtThree, where for H₃(K) degree 2 is in P and degree 3 is equivalent to Th_∃⁰(K).

## 4. Corollaries

**4.1 Finite groups.** For a finite group G:
- FRAME_G (already FRAME_G^{≤3}) is NP-complete if |G| ≥ 3;
- it is in P if |G| ≤ 2.

*Proof.* Membership in NP: guess the gains. Hardness: by Theorem 2.1 it suffices that conj-Th_∃⁰(G) is NP-hard. A graph H is |G|-colourable iff ∃(x_v)_{v∈V(H)} ⋀_{uv∈E(H)} x_u ≠ x_v holds in G, and |G|-colourability is NP-complete for |G| ≥ 3. For G = ℤ/2, every atom is affine over F₂ (x ≠ y ⟺ x + y = 1), so Gaussian elimination decides it. G = 1 is trivial. ∎

**4.2 Torsion-free abelian groups.** If A ≠ 0 is torsion-free abelian, conj-Th_∃⁰(A) is decidable in polynomial time and does not depend on A. So FRAME_A is in P at every degree.

*Proof.* Write the sentence as Mx = 0, f_j(x) ≠ 0 with integer M and integer linear forms f_j. We claim it holds iff no f_j lies in the ℚ-row space of M. This is checked by rational Gaussian elimination.

(⇐) Let v_1, …, v_r be a ℤ-basis of ker_ℤ M. If no f_j lies in the row space, then each f_j is nonzero on ker_ℚ M, hence on some v_k. The sublattice ℤ^r is not covered by the finitely many proper hyperplanes {c : f_j(Σc_kv_k) = 0}, so some c ∈ ℤ^r avoids all of them. Pick a ∈ A ∖ {0} and put x = (Σ c_k v_k)·a. Then Mx = 0 and f_j(x) = n_j a with n_j ≠ 0, which is ≠ 0 because A is torsion-free.

(⇒) If q f_j = Σ λ_i M_i with q ∈ ℤ ∖ {0} and λ_i ∈ ℤ, then q f_j(x) = 0, so f_j(x) = 0. ∎

**4.3 Free groups.** By Theorem 2.1, FRAME_{F_n} (n ≥ 2) has exactly the complexity of the conjunctive existential theory of F_n, which is decidable by Makanin's theorem on systems of equations and inequations in free groups. This is cited, not opened or re-proved here. No infinite field is interpretable in a free group (Sela; cited), so this is a decidable "group-type" row. Yet degree 3 still carries the whole theory.

## 5. What remains open

1. Is there an infinite group G for which FRAME_G^{≤2} is already equivalent to conj-Th_∃⁰(G)? That is, can the wall sit at 2?
2. For finite G with |G| ≥ 3: is degree 1 or degree 2 already NP-hard?
3. The undirected version, where a point may be placed on any side or at a joint. This is closer to unrestricted realisation in Q_n(G).
4. The exact-balance version (Zaslavsky biased graphs, where undeclared triangles must be unbalanced). Theorem 2.1's soundness argument still applies, but completeness needs genericity in G, as in the field case.
