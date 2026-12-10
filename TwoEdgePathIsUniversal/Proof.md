# The two-edge path is universal: proofs

Status: informal, not independently audited. The universal side uses DPRM and J. Robinson's identity only. The decidable side (matchings) is quoted from SupportGraphDichotomyForDiagonalInterfaces, Theorem 3, which holds modulo Diekert–Elder (arXiv 1701.03297, Theorem 14.2).

## 0. Setting

We use the setting of SupportGraphDichotomyForDiagonalInterfaces §0. Fix r and a finite family of diagonal forms G_λ(u, v) = Σ_{b ∈ S_λ} c_{λb}u_bv_b on ℤ^r × ℤ^r with nonzero integer weights. An instance has unknown rows and columns in ℤ^r, constant rows and columns, and one-term equations G_λ(u, v) = κ with κ ∈ ℤ. The support graph Γ has an edge {b, b′} for every two-element support.

The smallest case is the **two-edge path**: r = 3, with

  A(u, v) = α_1u_1v_1 + α_2u_2v_2,  B(u, v) = γ_2u_2v_2 + γ_3u_3v_3,

where α_1, α_2, γ_2, γ_3 are nonzero integers. The unweighted case is A = u_1v_1 + u_2v_2, B = u_2v_2 + u_3v_3. Its port number is 2 (SupportGraph Thm 1): in every gate with a one-parameter partner, one port is trapped.

## 1. The block lemma

### Lemma 1.1 (2×2 blocks of carriers)
Let a, b ∈ ℤ² be the coordinate-1 and coordinate-2 entries of two rows, and y, w ∈ ℤ² those of two columns. Let α_1, α_2 be nonzero integers, and suppose b_2 = α_1. Then

  α_1a_iy_j + α_2b_iw_j = α_1²α_2δ_ij  (i, j ∈ {1, 2})  (∗)

has a solution (a, y) iff b_1w_1 + b_2w_2 = α_1². If b_1 = α_1β_1 and w_1 = α_1ω_1 with β_1, ω_1 ∈ ℤ, this says

  w_2 = α_1ω_2 with ω_2 = 1 − β_1ω_1.

Moreover, given β_1, ω_1, a solution is a = α_1α_2(ω_2, −ω_1), y = (1, −β_1).

*Proof.* Let X be the 2×2 matrix with rows (α_1a_i, α_2b_i), and Y the matrix with columns (y_j, w_j)^T. Then (∗) reads XY = α_1²α_2I. This forces X to be invertible over ℚ with Y = α_1²α_2X^{−1}, hence YX = α_1²α_2I as well. Its (2,2) entry is α_2(w_1b_1 + w_2b_2) = α_1²α_2. So b·w = α_1² is necessary. With b_2 = α_1, b_1 = α_1β_1 and w_1 = α_1ω_1, this gives α_1²β_1ω_1 + α_1w_2 = α_1², so w_2 = α_1(1 − β_1ω_1).

Conversely, take ω_2 = 1 − β_1ω_1, w_2 = α_1ω_2, a = α_1α_2(ω_2, −ω_1), y = (1, −β_1), and check (∗) entry by entry:
- (1,1): α_1·α_1α_2ω_2·1 + α_2·α_1β_1·α_1ω_1 = α_1²α_2(ω_2 + β_1ω_1) = α_1²α_2;
- (1,2): α_1·α_1α_2ω_2·(−β_1) + α_2·α_1β_1·α_1ω_2 = 0;
- (2,1): α_1·(−α_1α_2ω_1)·1 + α_2·α_1·α_1ω_1 = 0;
- (2,2): α_1·(−α_1α_2ω_1)(−β_1) + α_2·α_1·α_1ω_2 = α_1²α_2(β_1ω_1 + ω_2) = α_1²α_2. ∎

**Remark 1.2 (the mechanism).** The coordinate-1 entries a, y are the trapped ports of the port analysis. A single gate cannot read them. The 2×2 block forces Y to be a fixed multiple of X^{−1}, and the identity YX = cI involves only the coordinate-2 entries in its (2,2) position. So the block *eliminates* the trapped coordinate instead of reading it. Over a field the general identity is: if x_1, x_2 ∈ P and y_1, y_2 ∈ Q satisfy λ(x_i, y_j) = δ_ij for a nondegenerate pairing λ : P × Q → K, then

  Σ_j φ(y_j)λ(x_j, q) = φ(q)  for all φ ∈ Q^*, q ∈ Q,

because the y_j form the basis of Q dual to the x_i. A two-term bilinear relation among readable functionals of the two carriers results. The port number of PortNumberOfBilinearInterfaces counts only gates with a one-parameter partner, and so it misses these multi-equation gates.

**Remark 1.3 (general right sides).** For an arbitrary integer matrix k, the condition for α_1a_iy_j = α_1²α_2(k_ij − β_iω_j) to be solvable (with all four values β_i, ω_j held at scale α_1) is det(k − βω^T) = 0. By the matrix determinant lemma this is det k = ω^T adj(k) β, an equation that is *bilinear* in the readable values: the quartic terms cancel. For k = I it is β·ω = 1. (Sufficiency: an integer matrix of rank ≤ 1 is an outer product pq^T of integer vectors, and every entry here is divisible by α_1.)

## 2. Links, pins and sorts

All vectors below have their third coordinate pinned whenever they occur in A-equations, and their first coordinate never matters in B-equations. Values are held at **scale σ = α_1**: a slot holds X when its content is α_1X.

**Pins.** Coordinate k of a row u is pinned to π by the equation G(u, e_k) = c_{Gk}π, with e_k a constant column and G any form whose support contains k. Columns are pinned the same way.

**B-links.** Take a row r = (·, b, ρ) with b free and ρ pinned, and a column s = (·, q, t) with q pinned and t free. Then B(r, s) = γ_2qb + γ_3ρt. Choose q = γ_3τ and ρ = γ_2τ for a fixed τ > 0. Prescribing γ_2γ_3τα_1k forces t = α_1k − b, i.e. T = k − X. So row-coordinate-2 slots (sort R2) link to column-coordinate-3 slots (C3). Symmetrically, column-coordinate-2 slots (C2) link to row-coordinate-3 slots (R3). Two links in a row give X ↦ X + k′, which provides copies and shifts by any integer within sort 𝔞 = {R2, C3} and within sort 𝔟 = {C2, R3}. A slot of C3 may be linked to several R2 slots (one vector, several equations), so values can be copied any number of times.

**Integrality.** Every link equation reads γ_2γ_3τ(content_r + content_s) = γ_2γ_3τα_1k. So if one slot of a link has content in α_1ℤ, so does the other. Chains start from pins (content α_1·integer) or from gadget outputs. Lemma 1.1 shows that these also have content in α_1ℤ.

## 3. The product gates

**Gate I (𝔞 × 𝔟 → 𝔟).** Take rows r_1 = (a_1, b_1, ρ) and r_2 = (a_2, α_1, ρ), and columns c_1 = (y_1, w_1, ρ′) and c_2 = (y_2, w_2, ρ′), with a_i, y_j free. Impose the four equations A(r_i, c_j) = α_1²α_2δ_ij and the pins b_2 = α_1, ρ, ρ′. The slots b_1 (R2) and w_1, w_2 (C2) are linked to the rest of the system by B-links (their third coordinates are pinned). By Lemma 1.1 the gate holds exactly when

  W_2 = 1 − X·Y,  where X = b_1/α_1 and Y = w_1/α_1,

and the free entries a, y are then determined (one solution is given explicitly).

**Gate II (𝔞 × 𝔟 → 𝔞).** This is the mirror image: pin w_2 = α_1 instead of b_2. By the symmetry of (∗) under transposing X and Y, it gives B_2 = 1 − X·Y in the R2 slot of r_2.

**Transfers and products.** Links preserve the slot type up to the sign pattern: within C2 slots, two links (C2 → R3 → C2) give V ↦ V + c for any integer c, and the same holds within R2 slots via C3. Keep every variable's home value in an R2 slot.
- *𝔞 → 𝔟 with the same value.* Apply Gate I with X = y and Y pinned to −1 (w_1 = −α_1). This gives W_2 = 1 + y in a C2 slot, and a double link with c = −1 gives y in a C2 slot.
- *Product of two home values x, y.* Move y into a C2 slot as above. Gate I with inputs X = x, Y = y gives W_2 = 1 − xy in a C2 slot. Copy W_2 by a double link (c = 0) into the Y-input of a Gate II whose X-input is pinned to 1. Its output is B_2 = 1 − (1 − xy) = xy, in an R2 slot.

Every vector used in a gate is fresh, so no vector receives incompatible requirements.

## 4. Universality

### Theorem 4.1
The two-edge path, with any nonzero integer weights, has one fixed instance in which two right sides depend linearly on parameters e, n, and which is solvable iff n ∈ W_e. Over every integral domain R, polynomial systems over R reduce to two-edge-path instances over R.

*Proof.* Take a fixed straight-line DPRM system with gates z = xy, z = x + 1, z = 1 and pins z_E = e, z_N = n (FixedObjectUniversalityForDecisionProblems, Lemma 1.1). Replace addition by J. Robinson's identity (SupportGraph Thm 2, Step 4). Give each variable a home slot in sort 𝔞. Realise successors and copies by pairs of links, and products by §3. Realise the constants 1, e, n by pins of home slots, whose right sides are c·α_1·1, c·α_1·e and c·α_1·n; these are the only data that depend on the parameters. By §2 (integrality) and Lemma 1.1, in every solution every slot holds an integer value of its sort and every gate holds its relation. Conversely, every solution of the DPRM system extends to a solution of the instance, by the explicit a, y of Lemma 1.1 and the explicit link contents.

Over a domain R the same instance works. Lemma 1.1's sufficiency formula is valid in every commutative ring, its necessity argument works over the fraction field, and Robinson's identity needs only the domain property. ∎

### Corollary 4.2 (star forests)
Every diagonal family whose support graph has a vertex of degree ≥ 2 is universal (with a fixed instance) for any nonzero weights. More generally, every interface over ℤ with a diagonal minor (PortNumberOfBilinearInterfaces, Thm 2.1: surjections φ, ψ onto ℤ^k making a subfamily diagonal) whose support graph is not a matching is universal.

*Proof.* A vertex c of degree ≥ 2 lies on a path l_1 – c – l_2 with forms A on {l_1, c} and B on {c, l_2}. Apply Theorem 4.1 on these three coordinates, leaving the other coordinates of every vector unconstrained and invisible to A and B. For diagonal minors, use the lifting argument of PortNumber Thm 2.1. ∎

### Theorem 4.3 (diagonal dichotomy, corrected)
For a diagonal family of integral forms with constants:
- if some support has ≥ 3 elements, or the support graph is not a matching, there is one fixed universal instance (RankLaw 2.1; Corollary 4.2);
- if every support has ≤ 2 elements, the support graph is a matching, and on every edge the forms are sign-proportional, the problem is decidable (SupportGraph Thm 3, modulo Diekert–Elder);
- the remaining case, a matching with two non-sign-proportional forms on one edge ("twisted matchings"), is open.

Equivalently, apart from twisted matchings: **universal iff some connected block of coordinates has dimension ≥ 3** (the coupled-dimension criterion).

## 5. What this refutes and what it confirms

1. **The port law** (PortNumberOfBilinearInterfaces §5: universal ⟺ π = 3) is false. The two-edge path has π = 2 and is universal. The port number is a correct *sufficient* condition, but it undercounts: carrier-against-carrier blocks are gates too.
2. **The coupled-dimension law**, flagged in SupportGraph §5.1 as the alternative that cell 4(a) would decide, holds in the diagonal class (up to twisted matchings).
3. **Flattening ranks.** The two-edge path has flattening ranks (3, 3, 2). SupportGraph §5.2 noted that a decidable two-edge path would refute every flattening-rank law. That refutation does not happen. The diagonal data agree with: universal iff some indecomposable summand has U- and V-flattening ranks ≥ 3.
4. **Heuristic that failed.** SupportGraph §4(a) argued that eliminating the trapped coordinate leaves only divisibility. That holds for one gate, or for several one-parameter partners against one carrier, where (x_1 − x_2)y is bounded. It fails for a block of two carriers against two carriers. There the trapped coordinates on *both* sides are reused and cancel in YX = cI.
5. **What the correct invariant must see.** In the diagonal class, a rank-two block is coupled to a further coordinate exactly when some carrier coordinate is readable on both sides (rows and columns): the centre of the star is read by the second form. For general families, the replacement of π involves a readable functional f on a row carrier P and a readable functional g on a column carrier Q, for a rank-two form λ that is nondegenerate on P × Q with Gram matrix Λ. These are **not enough by themselves.** The block identity reads Σ_j f(x_j)g(y_j) = κ·f^TΛ^{−T}g, and the block gives a product gate only when the constant λ^*(f, g) := f^TΛ^{−T}g is nonzero. When λ^*(f, g) = 0, the block merely copies a value. Example: separate observations of two Plücker coordinates of x ∧ y in ℤ³, where f = g = e_2 and Λ = J. In the diagonal class λ^*(e_c, e_c) = 1/c_{λc} ≠ 0, so the condition holds automatically, which is why "not a matching" suffices here. The general theorem, the pencil cell (no readable carrier) and the one-sided cell are treated in a companion package of this release.
