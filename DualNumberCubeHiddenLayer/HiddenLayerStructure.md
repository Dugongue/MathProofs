# The dual-number cube: an audit of the hidden determinant layer, the structure of determinant systems, and a normal form

## 0. Setting and conventions

A vertex value is v = (n_v, b_v) ∈ Z², read as n_v + b_v ε in Z[ε], ε² = 0. Put τ(n + bε) = b. The dual-number cube is

T(x, y, z) = τ(xyz) = n_x n_y b_z + n_x b_y n_z + b_x n_y n_z.

Write ⟨u, v⟩ = τ(uv) = n_u b_v + b_u n_v. This is a **symmetric** bilinear form (the hyperbolic plane); it does not depend on the slots of u and v. For a product w = uv one has w = (n_u n_v, ⟨u, v⟩), and

T(x, u, v) = τ(x · uv) = n_x ⟨u, v⟩ + b_x n_u n_v.   (0.1)

Pins: 1 = (1, 0), ε = (0, 1). From (0.1): T(1, u, v) = ⟨u, v⟩ (a *det-edge*), T(ε, u, v) = n_u n_v (a *product edge*), T(1, 1, v) = b_v, T(ε, 1, v) = n_v. Pins and line restrictions are available by the integral frame lemma and the line lemma (all pinned values are exact after normalizing by an integral automorphism of T). An *n-register* is a vertex on a line {(s, μ) : s ∈ Z} (μ fixed, any integer), value s. A *slope register* is a vertex on {(κ, t) : t ∈ Z} (κ fixed), value t. Both are *axis registers*.

**Matrix form.** For a row vertex y write y = (n_y, b_y) as a row and for a column vertex z write z♮ = (b_z, n_z)ᵀ. Then ⟨y, z⟩ = y · z♮. For a bipartite family of det-edges between vertices y_i (one side) and z_j (other side) let Y be the matrix with rows y_i and Z♮ the matrix with columns z_j♮. Then the det-edge system says (Y Z♮)_{ij} = λ_ij on the edge set. The group GL₂(Z) acts by (Y, Z♮) ↦ (Y g⁻¹, g Z♮) and preserves every det-edge. Under this action, with g = [[r, s],[p, q]], det g = e:

- n_z = row₂(g Z♮) changes by the second row of g;
- the subgroup fixing all scalar parts is exactly the *shear* {[[1, t],[0, 1]]}, acting by b_z ↦ b_z + t n_z, b_y ↦ b_y − t n_y.

This is the automorphism (1 − tε, 1 + tε) of the pairing, i.e. the unit twist.

---

## 1. Audit of the hidden-layer note (`HiddenDeterminantLayer.md`), claim by claim

The note makes the claims (1)–(5) below in its Sections 1–5. Verdicts first, then proofs or counterexamples.

| # | Claim | Verdict |
|---|---|---|
| A1 | Decomposition (0.1) and the three special cases | Correct |
| A2 | Symmetry group of a det-edge system is SL₂(Z) acting on y and on z̃ = (n_z, −b_z) | **Imprecise.** The group is GL₂(Z) (action above); the determinant −1 part is the "common sign". The symmetry exists only for **bipartite** det-graphs. Det-edges can join any two slots, ⟨,⟩ is symmetric, and odd cycles (e.g. a triangle across the three slots) occur. For them the common symmetry group is O(H)(Z) = {±1, ±swap}, which is finite |
| A3 | Rigid 2×2 lemma (det Λ = ±1) and its converse | **Statement correct.** The proof has a gap: it divides by δ = β₁b_{z₂} − β₂b_{z₁} without excluding δ = 0. Closed below, and a shorter proof is given |
| A4 | Worked checks of the lemma | Correct (re-done by hand) |
| A5 | Further vertices: each is determined; every integral linear form occurs; "hidden scalar parts add" | Correct. Exact labels below. Y-side forms carry the common sign e, Z-side forms do not |
| A6 | Split-form theorem; "the det-label of the pair is the determinant of the coefficient vectors" | **Correct up to sign and conventions**: λ_{uv} = −det(coef ℓ_u⁰, coef m_v) where ℓ_u = e·ℓ_u⁰. The det-edge on the read pair is redundant because its value is forced. The "affine rescalings" are exactly s_i = (c_i − μ_i e ℓ_i m_i)/λ_i. Congruence conditions: see A6′ |
| A6′ | (question) does λ ≠ ±1 impose congruences? | On a register of type μ ≡ 0 (mod λ) with c ≡ 0 (mod λ): **no**, the reader gives s = e ℓ m exactly. On a register of type μ with gcd(μ, λ) = 1: **yes**, it forces e ℓ m ≡ μ⁻¹c (mod λ). Moving a value between register types μ and ν multiplies it by ν/μ with an integrality condition, so the congruence comes back on standard registers unless \|λ\| = 1 |
| A7 | Example (p(p−q), q(p−q), p(2p−q), q(2p−q)) | Correct |
| A8 | Chains / continuants, s² \| w − s | Correct (each chain vertex is automatically primitive, since it pairs to 1). "K₀ = 1" is realized by pinning v₀ = (1, 0), which makes v₁ the n-register (s, 1) |
| A9 | Shared vertex: q′ ≡ ±q (mod p) | Correct, including p = 0 (then q, q′ = ±1). Both signs occur, independently of everything else |
| A10 | Equal products: p₁ = eg, q₁ = fh, p₂ = ef, q₂ = gh, pairwise coprime | Correct. Reading p·q needs a Y-side vertex of form ±p and a Z-side vertex of form q, so the product read is e·pq |
| A11 | Section 4 (invisibility) | **Partly wrong / undefined.** (i) "partner's scalar part fixed mod n" needs gcd(n, b) = 1; in general it is fixed mod n/gcd(n, b), and gcd(n, b) must divide λ. (ii) "visible only if it has a partner with scalar part ±1" has no definition of *visible*, and the literal reading is false: see K1. (iii) "determinants between two visible vertices are affine in their values" is false for registers on sheared lines: see K2. True for axis n-registers: ⟨(s, μ), (t, ν)⟩ = sν + μt |
| A12 | Section 5 (reformulation) | The first sentence is correct **only in a two-sorted reading**. Hidden parameters (p, q) are not register values: registers read only the homogeneous quadratics e·ℓm, never p itself unless (p, q) is confined to a line. The shared-vertex relation lives on hidden parameters. The "conversely…" sentence is not a theorem. Section 5 below replaces it by a two-way normal form |

**K1 (counterexample to A11(ii)).** Pin w = (2, 1) in slot 3, v free in slot 2, det-edge ⟨v, w⟩ = n_v + 2b_v = λ, and a register x = (s, μ) in slot 1 with T(x, v, w) = sλ + 2μ n_v = c. Then n_v ranges over all n ≡ λ (mod 2), and s = (c − 2μ n_v)/λ is affine in n_v. The partner has scalar part 2, not ±1. Correct statement: a register reads a hidden scalar part affinely through any partner of constant nonzero scalar part k, at the price of a congruence mod k.

**K2 (counterexample to A11(iii)).** Lines {(n, λ − βn)} are registers in the sense of the line lemma. For v = (n, λ − βn) and v′ = (n′, λ′ − β′n′),
⟨v, v′⟩ = λ′n + λn′ − (β + β′) n n′,
which is not affine when β + β′ ≠ 0. A det-edge then gives a hyperbola (finite or reducible).

### 1.1 Proof of the rigid lemma (closing the gap in A3), and the exact labels for A5–A6

Let G = K_{2,2}, rows y₁, y₂, columns z₁, z₂. The system is the matrix identity Λ = Y Z♮. If det Λ = ±1, then det Y · det Z♮ = ±1 with integral factors, so Z♮ ∈ GL₂(Z) and Y = Λ (Z♮)⁻¹. Conversely, every Z♮ ∈ GL₂(Z) gives an integral Y. Write r′ = row₁(Z♮) = (b_{z₁}, b_{z₂}), r = row₂(Z♮) = (n_{z₁}, n_{z₂}) = (p, q), and e = det(r′, r) = ±1. Row i of Λ is ρ_i = n_{y_i} r′ + b_{y_i} r, so

n_{y_i} = det(ρ_i, r)/e = e(λ_{i1} q − λ_{i2} p),   b_{y_i} = det(r′, ρ_i)/e.

Here (p, q) runs over all primitive vectors, e over ±1 independently, and r′ is determined by (p, q, e) up to r′ ↦ r′ + t r (the shear). This is the lemma: the note's sign convention ±(λ_{i2}p − λ_{i1}q) is the same set. The note's proof is also fine once δ = 0 is excluded. If δ = 0, then λ_{i2}β₁ − λ_{i1}β₂ = 0 for i = 1, 2, unimodularity gives β = 0, and then λ_{ij} = α_i b_{z_j} has rank ≤ 1, a contradiction.

*Further vertices (A5).* A Y-side vertex y with labels ρ_y = (⟨y, z₁⟩, ⟨y, z₂⟩) is y = ρ_y (Z♮)⁻¹, so n_y = e·ℓ_y(p, q) with ℓ_y(p, q) = ρ_{y,1} q − ρ_{y,2} p. A Z-side vertex z with labels κ_z = (⟨y₁, z⟩, ⟨y₂, z⟩)ᵀ is z♮ = Z♮ Λ⁻¹ κ_z, so n_z = m_z(p, q) = (p, q)·Λ⁻¹κ_z. Since ρ_y and Λ⁻¹κ_z range over all of Z², every integral form occurs on each side. Then

⟨y, z⟩ = ρ_y Λ⁻¹ κ_z = −det(coef ℓ_y, coef m_z),

with coef(αp + βq) = (α, β). *Check:* Λ = [[1,1],[1,2]], y = y₁ (ρ = (1, 1), ℓ = q − p, coef (−1, 1)), z = z₁ (κ = (1, 1)ᵀ, Λ⁻¹κ = (1, 0), m = p). Then −det((−1, 1), (1, 0)) = 1 = λ₁₁. With (p, q) = (2, 1) and r′ = (1, 1): e = 1·1 − 1·2 = −1, n_{y₁} = −(1 − 2) = 1. This matches y₁ = (1, 0) of the note.

*Reader (A6, A6′).* For u (form eℓ), v (form m) of one block and an n-register x = (s, μ) in the third slot, (0.1) gives λ s + μ e ℓ m = c with λ = ⟨u, v⟩ = −det(coef ℓ, coef m) ≠ 0. So s = (c − μ e ℓ m)/λ. For μ = −λ, c = 0 this is s = e ℓ m, with no congruence. For μ = 1 it requires e ℓ m ≡ c (mod λ). A copy between n-registers of types μ and ν is ⟨(s, μ), (w, ν)⟩ = sν + μw = c′, i.e. w = (c′ − νs)/μ. So the value is rescaled by −ν/μ with an integrality condition, and the congruence modulo λ reappears on type-1 registers when |λ| > 1.

---

## 2. Complete bipartite det-systems: K_{m,n} for every label matrix

**Theorem 2.1 (K_{m,n}).** Let Λ ∈ Z^{m×n} (m, n ≥ 2), with det-edges on all pairs (y_i, z_j).

(a) *Rank 2.* The integral solutions correspond bijectively to pairs (L, (r′, r)), where L is a rank-2 lattice with RowLat(Λ) ⊆ L ⊆ Z^n and (r′, r) is an ordered basis of L. Here r′ = (b_{z_j})_j, r = (n_{z_j})_j, and (n_{y_i}, b_{y_i}) are the coordinates of row ρ_i in that basis. The possible L are finitely many: they are the subgroups of the finite group Sat/RowLat(Λ), where Sat = (Q-row space) ∩ Z^n. For each L fix a basis (f₁, f₂) and write ρ_i = a_i f₁ + c_i f₂. Then the scalar parts are exactly

n_{z_j} = p f_{1j} + q f_{2j},   n_{y_i} = e (a_i q − c_i p),   gcd(p, q) = 1, e = ±1,

with b-parts unique up to the shear. The solution set is a single such family iff the gcd of the 2×2 minors of Λ is 1.

(b) *Rank 1.* Write Λ = u kᵀ in all finitely many ways (u ∈ Z^m, k ∈ Z^n). Every solution has the Y-vectors parallel or the Z-vectors parallel. In the Z-parallel branch, z_j♮ = k_j w with w = (w₁, w₂)ᵀ primitive and arbitrary, and y_i is any vector with n_{y_i} w₁ + b_{y_i} w₂ = u_i. So n_{z_j} = k_j w₂, and n_{y_i} runs over the full class u_i w₁⁻¹ mod w₂ (if w₂ = 0, then n_{y_i} = ±u_i and n_z = 0). The Y-parallel branch is symmetric.

*Status.* PROVED.

*Proof.* (a) Λ = Y Z♮ with Y ∈ Z^{m×2}, Z♮ ∈ Z^{2×n}. Then ρ_i = n_{y_i} r′ + b_{y_i} r. Rank 2 forces r′, r independent, so L = Zr′ + Zr is a rank-2 lattice containing every ρ_i. Since L contains RowLat(Λ), which has rank 2, L ⊆ Q-row space, hence L ⊆ Sat. Conversely, for such an L with basis (r′, r), the coordinates of ρ_i ∈ L are integers and give an integral Y. Every primitive vector of L is the second vector of a basis, and a change of basis keeping r is r′ ↦ ±r′ + tr. Writing everything in the basis (f₁, f₂) gives the formulas, with det_L(r′, r) = e. Sat/RowLat has order equal to the gcd of the 2×2 minors (Smith form), hence the last sentence. (b) If Y and Z♮ both had rank 2, YZ♮ would have rank 2. If Z♮ has rank 1, its columns are integral multiples of one primitive w. Then λ_{ij} = (Y_i · w) k_j and u_i := Y_i · w. Each line Y_i · w = u_i is nonempty because w is primitive. Factorizations u kᵀ of a rank-1 integral matrix d·a cᵀ (a, c primitive) are u = ±t a, k = ±(d/t) c with t | d. ∎

**Corollary 2.2 (K_{2,2}, D = det Λ ≠ 0).** The solution set is the finite union over the lattices L with RowLat(Λ) ⊆ L ⊆ Z², [Z² : L] = d | D, of the families

(n_{z₁}, n_{z₂}) = r primitive in L,   n_{y_i} = e·det(ρ_i, r)/d.

For D = ±1 only L = Z² occurs: this is the rigid lemma.

*Hand check (D = 2).* Λ = diag(1, 2). The admissible L are Z² and L₂ = {(x, y) : y even}.
- Z² gives n_{y₁} = eq, n_{y₂} = −2ep.
- L₂ gives r = (p, 2q) with gcd(p, q) = 1, n_{y₁} = e·2q/2 = eq, n_{y₂} = e·det((0, 2), (p, 2q))/2 = −ep.
- Instance (p, q) = (1, 1) in L₂ with r′ = (1, 0): z₁ = (1, 1), z₂ = (2, 0), y₁ = (1, 0), y₂ = (−1, 1). Pairings: 1·1 + 0 = 1, 1·0 + 0 = 0, −1·1 + 1·1 = 0, −1·0 + 1·2 = 2. ✓

*Hand check (D = 0).* Λ = [[1, 2],[2, 4]] = (1, 2)ᵀ(1, 2), w = (1, 3)ᵀ: z₁ = (3, 1), z₂ = (6, 2), y₁ ∈ {(1, 0), (−2, 1), …} (n ≡ 1 mod 3), y₂ = (2, 0). All four pairings check (1, 2, 2, 4).

*Hand check (K_{2,3}).* Λ = [[1, 1, 0],[1, 2, 1]]. The minors are 1, 1, 1, so there is a single family. The third column has m = (p, q)·[[2, −1],[−1, 1]](0, 1)ᵀ = q − p. At (p, q) = (2, 1), y₁ = (1, 0), y₂ = (3, −1): z₃ is forced by b = 0 and 3b − n = 1, so z₃ = (−1, 0), and q − p = −1. ✓

---

## 3. General connected bipartite det-systems

Let (G, Λ) be a connected bipartite det-system with sides Y and Z, edges E, and arbitrary integer labels.

**Proposition 3.1 (degenerate solutions).** Every solution is either *nondegenerate* (the Y-vectors span Q² and the Z-vectors span Q²) or has one side spanning a line. In the second case, say z_j♮ = k_j w with w primitive, a solution exists iff λ_{ij} = u_i k_j on E for some integer vectors u, k. The y_i are then free on the lines y_i · w = u_i, except that y_i is unconstrained if i has no edge with k_j ≠ 0. *Status.* PROVED (as in Theorem 2.1(b)).

**Definition (framed).** (G, Λ) is *framed* if its vertices can be ordered so that:
- the first four form a K_{2,2} block (y₁, y₂; z₁, z₂) with all four edges and det Λ_b ≠ 0;
- every later vertex has two earlier neighbours on the other side whose *generic vectors* are independent.

The generic vectors are defined recursively over Q, starting from z♮₁ = e₁, z♮₂ = e₂, y_i = row i of Λ_b, with each new vertex the unique rational solution of its two equations. All edges not used in the ordering are *checks*.

**Theorem 3.2 (framed systems).** Let (G, Λ) be framed, with generic vectors y⁰_i (rows) and z⁰♮_j (columns).

(a) If some check edge has λ_{ij} ≠ y⁰_i z⁰♮_j, there is no solution. Otherwise the rational solutions are exactly {(y⁰ A⁻¹, A z⁰♮) : A ∈ GL₂(Q)}.

(b) The integral solutions form finitely many GL₂(Z)-orbits, computable from (G, Λ). Each orbit is {(η g⁻¹, g ζ) : g ∈ GL₂(Z)} for integral η_i = y⁰_i H⁻¹ and ζ_j = H z⁰♮_j, where H runs over the Hermite forms [[a, b],[0, c]] (a, c > 0, 0 ≤ b < c, ac | det Λ_b) that satisfy the integrality conditions.

(c) In each orbit the scalar parts are exactly

n_{z_j} = (p, q)·ζ_j =: M_j(p, q),   n_{y_i} = e(η_{i1} q − η_{i2} p) =: e L_i(p, q),   gcd(p, q) = 1, e = ±1,

where (p, q) = row₂(g) and e = det g. Every opposite pair (y_i, z_j), adjacent or not, has the constant pairing ⟨y_i, z_j⟩ = η_i ζ_j = −det(coef L_i, coef M_j).

(d) Conversely, every finite list of integral linear forms on each side occurs, already with a unimodular block (A5).

*Status.* PROVED.

*Proof.* (a) In a rational solution the block satisfies det Y_b · det Z♮_b = det Λ_b ≠ 0, so A := Z♮_b ∈ GL₂(Q) and Y_b = Λ_b A⁻¹. Each later vertex solves two independent equations whose coefficient vectors are the generic ones transformed by A (independence is GL₂(Q)-invariant). So it equals its generic vector transformed. Checks are then the constants y⁰_i z⁰♮_j.

(b) Integrality means A z⁰♮_j ∈ Z² and y⁰_i A⁻¹ ∈ Z² for all i, j. Since z⁰♮ = e₁, e₂ for the block, A is integral. det A divides det Λ_b, because det Y_b ∈ Z. Left multiplication by GL₂(Z) preserves both conditions. Integral matrices of a fixed determinant fall into finitely many left orbits, each containing exactly one Hermite form as stated (row operations). Testing each H is finite.

(c) A = gH. Then n_{z_j} = row₂(gHz⁰♮_j) = (p, q)·ζ_j, and g⁻¹e₁ = e(q, −p)ᵀ gives n_{y_i} = e η_i (q, −p)ᵀ. Also ⟨y_i, z_j⟩ = y⁰_i A⁻¹ A z⁰♮_j. The determinant identity is the computation of §1.1. ∎

**Lemma 3.3 (single edge).** For λ ≠ 0, the solutions of ⟨y, z⟩ = λ are exactly

y = (g, 0) B⁻¹,   z♮ = B (λ/g, k)ᵀ,   B ∈ GL₂(Z), g > 0, g | λ, 0 ≤ k < |λ|/g.

So there are finitely many orbit types, and the read product is n_y n_z = e·q·(λp + gkq) with (p, q) = row₂(B), e = det B. *Status.* PROVED.

*Proof.* Let g be the content of y. Choose B with first row of B⁻¹ equal to y/g. Then w = B⁻¹z♮ has w₁ = λ/g. Replacing B by B·[[1, 0],[a, 1]] keeps y and changes w₂ by −aw₁. For the product: (g, 0)B⁻¹ = g e(q, −s) where B = [[r, s],[p, q]]. *Check:* λ = 2, g = 1, k = 1, B = I: y = (1, 0), z = (1, 2), ⟨y, z⟩ = 2, product 1 = e q(λp + gkq) at (p, q) = (0, 1). ✓ ∎

**Proposition 3.4 (gluing at a vertex; trees of pieces).** A *piece* is a framed system or a single edge with nonzero label. Each piece P has a hidden matrix g_P ∈ GL₂(Z) (within a fixed orbit type), and every vertex of P is a fixed linear function of g_P: z♮ = g_P ζ or y = η g_P⁻¹. Let a vertex v be shared by pieces P and P′, with expressions g_P ζ = g_{P′} ζ′ (other side types are analogous, with g⁻ᵀ).
- This is solvable iff ζ and ζ′ have equal content.
- Then g_{P′} = g_P C W [[1, k],[0, σ]] W⁻¹ for a fixed C ∈ GL₂(Z) with Cζ′ = ζ, a fixed W with W e₁ = ζ′/content, and free k ∈ Z, σ = ±1. If ζ = ζ′ = 0 there is no condition.

Consequently, a connected det-system that is a tree of pieces (pieces pairwise share at most one vertex, and the piece–vertex incidence graph is a tree) has integral solutions parametrized by g₁ ∈ GL₂(Z) together with (k, σ) ∈ Z × {±1} for each hinge, over finitely many orbit types. All scalar parts are linear in row₂(g₁) and polynomial in the k's. *Status.* PROVED.

*Proof.* GL₂(Z) is transitive on primitive vectors, and the stabilizer of e₁ under left multiplication is {[[1, k],[0, ±1]]}. In a tree of pieces, fix g₁ and propagate along the tree. Every piece matrix is determined by its parent and its hinge parameter, and no other equation links pieces. ∎

*Remarks.*
- For two unimodular blocks sharing the vertex of scalar part p (ζ = ζ′ = e₁, C = W = I), row₂(g′) = (p, kp + σq). This is the note's shared-vertex relation q′ ≡ ±q (mod p). Chains (A8) are trees of single-edge pieces, and the hinge product gives the continuants.
- *Cycles of pieces* add one closing condition Π_i (C_i W_i [[1, k_i],[0, σ_i]] W_i⁻¹) = I in SL₂(Z) per independent cycle. This is a polynomial system in the k's. For a cycle of det-edges with labels ±1 it says that the corresponding walk in the Farey graph closes, i.e. a relation Π [[k_i, −1],[1, 0]] = ±I. Integral solutions of such relations are classified in the literature on "partitions of unity in SL₂(Z)"/frieze patterns (Conway–Coxeter for positive entries; a general classification is due to Ovsienko). We recall these from memory and did not read them in this round. Status: SKETCH.

**Example 3.5 (a cross-slot vertex kills the shear; non-bipartite graphs).** Take the block Λ = I in slots 2 and 3: z₁ = (p, r), z₂ = (q, s), y₁ = e(q, −s), y₂ = e(−p, r), rq − sp = e. Add x in slot 1 with det-edges ⟨x, y₁⟩ = a (pin in slot 3) and ⟨x, z₁⟩ = c (pin in slot 2), forming a triangle x–y₁–z₁. Cramer's rule gives

n_x = (ap − eqc)/Δ,   b_x = −(esc + ar)/Δ,   Δ = −e(2qr − e).

Under the shear (r, s) ↦ (r + tp, s + tq), Δ changes by −2etpq. So the shear is no longer a symmetry. If ap ≠ eqc, integrality forces |2qr − e| ≤ |ap − eqc|, which confines r to O(1 + |p/q|) once (p, q) is given. *Status.* The formulas are PROVED. The general effect of odd cycles (they rigidify first rows and thin the visible families) is a SKETCH. Section 5 handles non-bipartite det-graphs anyway, through single-edge pieces.

---

## 4. What one hyperedge can do: the complete table

Kinds: P = pinned (π, β); R = n-register (s, μ); S = slope register (κ, t); F = free. In every row the value is τ(x·w), where w is the product of the other two vertices:

P·P′ = (ππ′, πβ′ + π′β), P·R = (πs, πμ + βs), P·S = (πκ, πt + βκ), R·R′ = (ss′, sμ′ + s′μ), R·S = (sκ, st + κμ), S·S′ = (κκ′, κt′ + κ′t).

| Row | Kinds | Equation (= c) | Content |
|---|---|---|---|
| 1 | PPP | constant | check |
| 2 | PPR | s(πβ′ + π′β) + μππ′ | fixes s, or vacuous |
| 3 | PPS | t ππ′ + κ(πβ′ + π′β) | fixes t, or vacuous |
| 4 | PPF | linear functional of F | restricts F to a line (any direction) |
| 5 | PRR′ | π(sμ′ + s′μ) + βss′ | β = 0: affine relation; β ≠ 0: (βs + πμ)(βs′ + πμ′) = βc + π²μμ′, finite or two lines |
| 6 | PRS | s(πt + βκ) = c − πκμ | finite (divisors), or s = 0, or t fixed |
| 7 | PSS′ | π(κt′ + κ′t) + βκκ′ | affine relation of slopes |
| 8 | RR′R″ | for (r, κ), (s, μ), (w, ν): νrs + μrw + κsw | squaring, Selling quadric (known) |
| 9 | RR′S | κ(sμ′ + s′μ) + t ss′ | t bounded unless ss′ = 0; then hyperbola or affine (known) |
| 10 | RSS′ | s(κt′ + κ′t) = c − μκκ′ | finite (divisors), or degenerate |
| 11 | SS′S″ | linear in t, t′, t″ | ternary addition of slopes (known) |
| 12 | PRF | n_F(πμ + βs) + b_F πs | one free vertex; sees b_F |
| 13 | PSF | n_F(πt + βκ) + b_F πκ | normalized: b_F + t n_F = c (unit twist; reads the slope) |
| 14 | RR′F | n_F(sμ′ + s′μ) + b_F ss′ | gcd(ss′, sμ′ + s′μ) \| c if F occurs nowhere else |
| 15 | RSF | n_F(st + κμ) + b_F sκ | as 12 after a unit twist |
| 16 | SS′F | n_F(κt′ + κ′t) + b_F κκ′ | depends on the slope sum only |
| 17 | PFF′ | π⟨F, F′⟩ + β n n′ | β = 0: det-edge; π = 0: product edge; mixed: two forms |
| 18 | RFF′ | s⟨F, F′⟩ + μ n n′ | reader when ⟨F, F′⟩ is fixed |
| 19 | SFF′ | κ⟨F, F′⟩ + t n n′ | see Lemma 4.2 |
| 20 | FFF′ | n_x⟨y, z⟩ + b_x n_y n_z | see Lemma 4.1 |

The rows without free vertices are the axis-register classification already known (single hyperedges on registers, the NP-complete class without triple n-register edges, and the squaring and Selling quadric). Rows 2–7 and 10 are recomputed here and agree with it.

The rows containing free vertices split by one question: **does the hyperedge contain a det pair?** A det pair is two free vertices u, v with ⟨u, v⟩ fixed, either by a det-edge or because u, v are opposite vertices of one framed piece.

**Lemma 4.1 (a det pair is a virtual register).** Let u (slot 2) and v (slot 3) satisfy ⟨u, v⟩ = λ ≠ 0, and let x be any vertex of slot 1. Then uv = (n_u n_v, λ) and T(x, u, v) = τ(x·(n_u n_v, λ)). Moreover, the single hyperedge T(x, u, v) = c is equivalent to the following three hyperedges, with fresh n-registers R′ = (s′, −λ) in slot 1 and R = (s, λ) in slot 3 and the pin 1 in slot 2:

T(R′, u, v) = 0,   T(R′, 1, R) = 0,   T(x, 1, R) = c.

The first says λ(s′ − n_u n_v) = 0, the second says λ(s′ − s) = 0, and the third is τ(x·(s, λ)) = c. So any hyperedge containing a det pair can be replaced by a reader, a copy, and a hyperedge with at most one free vertex besides the pair: rows 18, 19, 20 reduce to rows 5, 6, 12 respectively, and row 17 to rows 1–4. *Status.* PROVED (expansion).

**Lemma 4.2 (thin rows on a det pair).** With ⟨u, v⟩ = λ ≠ 0 and N = n_u n_v:
- pin (π, β): πλ + βN = c, so N is fixed when β ≠ 0;
- slope register (κ, t): κλ + tN = c, so either c = κλ and tN = 0, or N divides c − κλ ≠ 0 (finitely many N, t).

If u, v belong to a framed piece, N = e L M with L, M independent forms. Then N fixed and nonzero leaves finitely many (p, q), and N = 0 means L = 0 or M = 0, a line. *Status.* PROVED.

**Lemma 4.3 (slope readouts on one piece are rigid).** In a framed piece take two Z-side vertices v_i = g ζ_i (i = 1, 2) with δ = det(ζ₁, ζ₂) ≠ 0. Attach slope readouts b_{v_i} + t_i n_{v_i} = c_i (row 13, normalized). Then (p, q) lies on one of finitely many computable lines: n_i(p, q) = m with |m| ≤ |c₁| + |c₂| + |δ|, or c₁n₂ − c₂n₁ = eδ. Off the first family of lines, t₁ = t₂. The same holds for Y-side vertices, and for one Y-side and one Z-side vertex (where t_y + t_z replaces t₁ − t₂ and λ replaces eδ). *Status.* PROVED.

*Proof.* b₁n₂ − b₂n₁ = det(g[ζ₁ ζ₂]) = eδ, so t₁ − t₂ = (c₁n₂ − c₂n₁ − eδ)/(n₁n₂) =: K ∈ Z. If K ≠ 0 and |n₁| ≥ |n₂|, then |n₁||n₂| ≤ (|c₁| + |c₂|)|n₁| + |δ|, so |n₂| ≤ |c₁| + |c₂| + |δ|. If K = 0, then c₁n₂ − c₂n₁ = eδ. This form is not identically zero since δ ≠ 0, so it defines a line. For opposite sides use σ_y + σ_z = λ/(n_y n_z). *Check:* ζ₁ = e₁, ζ₂ = e₂, c₁ = c₂ = 1 gives t₁ − t₂ = (q − p − e)/(pq). The lines are min(|p|, |q|) ≤ 3 and q − p = e. Directly: q = 1 or q = p ± 1 are the infinite families. ✓ ∎

**Example 4.4 (one slope readout = a modular-inverse congruence).** On z₁ = (p, r) of a unimodular block (ζ = e₁), the readout r + tp = c holds for some shear iff cq ≡ e (mod p). The readout value t = (c − r)/p records the shear. The same congruence comes from the PPF hyperedge b_{z₁} = c (row 4), which is inside the class 𝒟 of Section 5. *Status.* PROVED: r ≡ eq⁻¹ (mod p) from rq − sp = e. Conversely, choose r ≡ c and solve for s.

**Answer to the question "do non-det, non-reader hyperedges with ≥ 2 free vertices give anything beyond the split forms?"**

(i) If the free vertices contain a det pair: **no**. By Lemma 4.1 they reduce to readers, copies and rows with at most one free vertex outside the pair. Rows 17 and 19 on a det pair are thin (Lemma 4.2).

(ii) Otherwise the hyperedge sees first-row (shear-dependent) data of two or three pieces. Examples are a reader on a cross-piece pair, s(n_u b_v + b_u n_v) + μ n_u n_v = c, and FFF on three different pieces, n_xn_yn_z(σ_x + σ_y + σ_z) = c with σ = b/n. The shear-invariant content of such hyperedges is a congruence among the classes b_v mod n_v (modular inverses of the hidden parameters), e.g. b_x n_yn_z + b_y n_xn_z + b_z n_xn_y ≡ c (mod n_xn_yn_z). This is new data, not covered by the split-form relations. Whether it produces new thick visible relations is open: Lemma 4.3 shows that slope readouts on one piece do not. These hyperedges are exactly what Section 5 leaves out.

---

## 5. A two-way normal form

**The class 𝒟.** Instances whose vertices are pins, axis registers (any types μ, κ) and free vertices such that:
1. every free vertex lies on a det-edge with nonzero label (a hyperedge (π, 0)-pin, F, F′ with π | c);
2. every hyperedge containing a free vertex is one of:
   - a det-edge;
   - a product edge ((0, β)-pin, F, F′);
   - a PPF hyperedge;
   - a hyperedge (X, u, v) with X non-free and {u, v} the endpoints of a det-edge.

Hyperedges without free vertices are unrestricted. 𝒟 contains: all axis-register systems (squaring, Selling quadrics), every det-edge graph with nonzero labels (bipartite or not), all readers, and all constructions of the hidden-layer note (`HiddenDeterminantLayer.md`) (rigid blocks, further vertices, split forms, chains, shared vertices, equal products).

**The language L_GL.** Two sorts: a visible sort Z and a hidden sort GL₂(Z) (quadruples (r, s, p, q) with rq − sp = ±1). For a hidden B and integral η, ζ ∈ Z² define the *vertex terms* y(B, η) = η B⁻¹ (read as (n, b)) and z(B, ζ) with z♮ = Bζ. Atoms:

1. **Vis**: every relation among visible variables defined by one hyperedge on pins and axis registers.
2. **Read**_{η,ζ,μ,c}(B; s): λ s + μ · n(y(B, η)) · n(z(B, ζ)) = c, where λ = η·ζ ≠ 0. Explicitly n(y(B, η))·n(z(B, ζ)) = det B · (η₁q − η₂p) · (pζ₁ + qζ₂).
3. **Lin**_{φ,d}(B): φ(V) = d for a vertex term V of B and an integral functional φ (either coordinate).
4. **Match**(B, B′): V = V′ for vertex terms V of B and V′ of B′.

Hidden variables occur only in atoms 2–4.

**Theorem 5.1 (normal form for 𝒟).**
(a) From every instance I ∈ 𝒟 one can compute finitely many primitive positive L_GL-sentences Φ_1, …, Φ_N such that I is feasible iff some Φ_k holds.
(b) For every atom of L_GL there is a constant-size gadget in 𝒟 whose solution set, projected to the registers and to the hidden matrix of each block, is exactly the atom. Consequently every pp-L_GL-sentence Φ maps in polynomial time to an instance I_Φ ∈ 𝒟 with I_Φ feasible iff Φ holds.
(c) Hence PAIR(T) restricted to 𝒟 and the existential theory of L_GL are Turing-equivalent; both are decidable or both undecidable.

*Status.* PROVED.

*Proof of (a).*
1. Divide each det-edge label by π. If π ∤ c, drop the branch.
2. For each det-edge e (orient it arbitrarily, y-end and z-end) choose an orbit type (g_e, k_e) from Lemma 3.3. This is a finite choice. Introduce a hidden B_e with y-end = y(B_e, (g_e, 0)) and z-end = z(B_e, (λ_e/g_e, k_e)).
3. For each free vertex lying on several det-edges, add Match atoms equating its terms along a path of its incident edges. Every free vertex has a term by condition 1.
4. Translate the remaining hyperedges:
   - (X, u, v) with X an n-register: Read atom with the B of the det-edge {u, v};
   - X a pin or a slope register: Lemma 4.2 gives a finite disjunction of Lin atoms on n(u), n(v) together with Vis fixings of t;
   - product edges n_u n_v = m: for m ≠ 0, a finite disjunction over factorizations of Lin atoms; for m = 0, n_u = 0 or n_v = 0;
   - PPF: a Lin atom;
   - register hyperedges: Vis atoms.
5. A solution of I gives values of all B_e (Lemma 3.3), and the atoms hold. Conversely, given values satisfying a disjunct, the Match atoms give every free vertex one well-defined value, each det-edge holds by Lemma 3.3, and every other hyperedge holds by its atom.

*Proof of (b).*
- *Hidden variable B:* a block y₁, y₂, z₁, z₂ with Λ_b = [[1, 1],[1, 2]] (all labels nonzero). Its solutions are exactly Z♮ = B ∈ GL₂(Z), with Y = Λ_b B⁻¹ (§1.1).
- *Vertex terms:* y(B, η) is a further vertex with labels η against z₁, z₂. z(B, ζ) is a further vertex with labels Λ_b ζ against y₁, y₂. Both are forced, as in §1.1.
- *Read:* add the det-edge (u, v) with label η·ζ (it is forced) and the register (s, μ) in the third slot with the hyperedge of label c.
- *Lin:* a PPF hyperedge on the vertex term.
- *Match:* one vertex that is simultaneously a vertex term of the two blocks (det-edges to both blocks). Its two determinations must agree, and that is exactly V = V′.
- *Slot bookkeeping:* a Match between a Y-term of B and a Z-term of B′ needs Y-slot(B) = Z-slot(B′). Any block can be moved to any slot pair by at most two copies: a block B* sharing z₁, z₂ with B has B* = B, and likewise for y₁, y₂. Copies are Match gadgets.
- *Vis:* one hyperedge.

All gadgets lie in 𝒟, and composing them on shared registers and shared blocks realizes the conjunction. (c) follows from (a) and (b). ∎

**Corollary 5.2.** Within 𝒟, the visible content of one hidden variable is exactly the family of split-form tuples {(det B · L_i(row₂B) · M_i(row₂B))_i}, read through register types as in A6′. The only other hidden-layer couplings are the Match atoms. In a tree of pieces these act only on second rows, by the hinge relations of Proposition 3.4: the shared-vertex relation, continuants and equal-product ties are instances. In cycles of pieces they also act on first rows, through the closing equations. Lin atoms on the b-coordinate give the modular-inverse congruences of Example 4.4.

**What 𝒟 leaves out (exactly).**
1. Hyperedges with exactly one free vertex and at least one register: rows 12–16.
2. Hyperedges with two free vertices that are not the endpoints of a det-edge and are joined by a register, a slope register or a mixed pin (π, β), πβ ≠ 0. By Lemma 4.1, a pair that is opposite in a framed piece can be made a det-edge pair at no cost, so only *cross-piece* pairs remain.
3. Hyperedges with three free vertices and no det pair among them (Lemma 4.1 removes the others).
4. Det-edges with label 0.
5. Lines in non-axis directions, used as registers.
6. Free vertices lying on no det-edge.

Items 1–3 are the shear-sensitive hyperedges of §4(ii). Item 4 is the torus law on hidden vertices.

---

## ESTABLISHED

- Audit of the hidden-layer note (`HiddenDeterminantLayer.md`) (§1). Statements A1, A3–A5, A7–A10 are correct. A3's proof gap (δ = 0) is closed. A2 is corrected: the symmetry is GL₂(Z), bipartite only. A6/A6′ give the exact reader rescaling and the congruence answer. A11(ii)–(iii) are false as stated (K1, K2), A11(i) needs gcd(n, b) = 1. A12 holds only two-sorted.
- Theorem 2.1: all integral solutions of K_{m,n} det-systems (rank 2: finitely many lattices L, each a split family; rank 1: degenerate branches), including K_{2,2} with any D and D = 0.
- Theorem 3.2: framed det-systems have finitely many GL₂(Z)-orbits, scalar parts are linear forms (Y-side with the common sign), and all opposite pairings are constant.
- Lemma 3.3 (single-edge orbits); Proposition 3.4 (gluing at a vertex; trees of pieces parametrized by GL₂(Z) × (Z × {±1})^{hinges}).
- Complete one-hyperedge table (§4). Lemma 4.1: a det pair is a virtual register, so hyperedges with a det pair reduce to ≤ 1 free vertex. Lemma 4.2: thin rows. Lemma 4.3: two slope readouts on one piece confine (p, q) to finitely many lines. Example 4.4: one readout is the congruence cq ≡ e (mod p).
- Theorem 5.1: a two-way normal form. PAIR(T) on the class 𝒟 is Turing-equivalent to the existential theory of the two-sorted language L_GL (GL₂(Z)-valued hidden variables; Read, Lin, Match; register atoms).

## KILLED

- K1: "a scalar part is visible only through a partner of scalar part ±1". Partner pin (2, 1) reads n_v affinely on n_v ≡ λ (mod 2).
- K2: "determinants between visible vertices are affine". Sheared lines give λ′n + λn′ − (β + β′)nn′.
- "Det-edge symmetry is SL₂(Z) on the whole hidden layer": it is GL₂(Z), and only on bipartite det-graphs (odd cycles: finite symmetry group; Example 3.5).
- "K_{2,2} blocks with det Λ ≠ ±1 give new visible families": they give finitely many split families (Corollary 2.2).
- "A reader with λ ≠ ±1 must impose a congruence": false on registers of type μ ≡ 0 (mod λ). True on type-1 registers.
- "FFF/RFF/SFF/PFF hyperedges containing a det pair add new relations": Lemma 4.1, 4.2.
- "Slope readouts on one rigid piece link a scalar parameter to a slope register thickly (an EQ gadget)": Lemma 4.3 (finitely many lines).

## SURVIVES

- Decidability of the existential theory of L_GL (equivalently PAIR on 𝒟). It contains the hidden-layer reformulation, squaring, and Selling quadrics.
- Whether the shear-sensitive hyperedges (cross-piece readers, rows 12–16 on hidden vertices, FFF without a det pair) define visible relations outside the closure of 𝒟. Their shear-invariant content is congruences among modular inverses b_v mod n_v.
- Integral solution sets of cycles of pieces (closing equations in SL₂(Z) with unipotent exponents; Farey/frieze case known in the literature, not read here).

## NEXT

1. Extend Theorem 5.1 to item 1 of the left-out list: one free vertex of a piece meeting registers (rows 12–16). The data seen is (n_v, b_v) with b_v = first-row form. Either show it reduces to Lin/Match atoms plus visible congruences, or isolate the new primitive (a reader of b_v mod n_v).
2. Cross-piece readers: s⟨u, v⟩ + μ n_u n_v = c with u, v in different pieces. Shear-reduce to a congruence among modular inverses plus a divisor relation; test whether reciprocity (p·p̄ + q·q̄ ≡ 1 mod pq) can be used to transport hidden data.
3. Decide single-variable fragments of L_GL: one hidden B with Read atoms and register atoms (split forms with squaring chains). The leading form is a product of linear forms, which fits Runge-type bounds.

## Weakest steps

1. Theorem 5.1(a) bookkeeping: orientation of edges, the sign det B in y-terms, and the redundancy of orbit types (k up to sign) are handled by over-enumeration; a slip there would only add redundant disjuncts, not lose solutions, but it was checked only on the small examples above.
2. Theorem 5.1(b) slot bookkeeping relies on moving blocks by copies (B* sharing two same-side vertices with B forces B* = B). This is correct because two same-side vertex terms with ζ = e₁, e₂ determine the matrix.
3. Lemma 4.2's finiteness for "N fixed" uses that L and M are independent linear forms, i.e. that the pair is a genuine det pair (λ ≠ 0).
4. Example 3.5 and the cycle remark of Proposition 3.4 are SKETCH-level in their general claims. Only the displayed formulas are proved.
5. All pin and line constructions inherit the frame normalization (values exact after an integral automorphism of T), as in all earlier work on this cube.

*Novelty check.* We compared against the hidden-layer note (`HiddenDeterminantLayer.md`), the decidable-fragment and reciprocal-arithmetic results, the axis-register classification, and the frame and line lemmas. None contains Theorem 2.1 for general D, Theorem 3.2, Lemmas 4.1–4.3 or Theorem 5.1. The K_{m,n} statement is standard lattice algebra; we claim it only as a clean record. No external literature search was done for the normal form.
