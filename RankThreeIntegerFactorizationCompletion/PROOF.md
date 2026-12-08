# Proofs

Throughout, R is a commutative ring (R = Z unless stated). A **one-pairing B₃-system** has left unknowns u_i ∈ R³, right unknowns v_j ∈ R³, and equations u_i·v_j = c_{ij} ∈ R for a set E of pairs (i, j), each pair used at most once. Writing L for the 3×I matrix with columns u_i and Rm for the 3×J matrix with columns v_j, this is exactly the question whether the partial matrix (c_{ij})_{(i,j)∈E} has a completion of the form LᵀRm. Coordinates are numbered 1, 2, 3.

## 1. Frames

Introduce left unknowns e₁, e₂, e₃ and right unknowns f₁, f₂, f₃ with e_a·f_b = δ_{ab} (nine equations). Let E and F be the 3×3 matrices with these columns. Then EᵀF = I, so E is invertible over R and F = E^{−T}. The substitution u ↦ E⁻¹u on every left unknown and v ↦ Eᵀv on every right unknown preserves every pairing, since (E⁻¹u)ᵀ(Eᵀv) = uᵀv, and it maps the frames to the standard bases. So we may assume e_a = f_a = the a-th standard basis vector.

After normalisation:
- u·f_a = c fixes coordinate a of a left unknown u to c;
- e_a·v = c fixes coordinate a of a right unknown v to c;
- a **constant vector** is an unknown with all three coordinates fixed this way.

"Fixed" below always means fixed by frame equations. Entries not fixed are **free**. Every gadget uses fresh auxiliary unknowns, so no pair (i, j) is used twice.

## 2. Roles of the coordinates

- Coordinate 1 is the **left-affine** coordinate. Left gadget vectors have first entry fixed to 1.
- Coordinate 2 is the **data** coordinate.
- Coordinate 3 is the **right-affine** coordinate. Right gadget vectors have third entry fixed to 1.

Left vectors may carry free values in coordinates 2 and 3. Right vectors may carry free values in coordinates 1 and 2.

## 3. Gadgets

Each gadget lists its vectors (a dot marks a free entry) and its equations.

**(G1) Left link on coordinate 2.** For left L = (1, ℓ₂, ℓ₃) and L′ = (1, ℓ′₂, ℓ′₃): fresh right T = (t, 1, 0). Equations L·T = 0, L′·T = 0 read t + ℓ₂ = 0 = t + ℓ′₂, so ℓ₂ = ℓ′₂.

**(G2) Left link on coordinate 3.** Fresh right T = (t, 0, 1). L·T = t + ℓ₃, so L·T = L′·T = 0 gives ℓ₃ = ℓ′₃.

**(G3) Right link on coordinate 1.** For right W = (w₁, w₂, 1) and W′ = (w′₁, w′₂, 1): fresh left S = (1, 0, s). S·W = w₁ + s, so S·W = S·W′ = 0 gives w₁ = w′₁.

**(G4) Right link on coordinate 2.** Fresh left S = (0, 1, s). S·W = w₂ + s, so S·W = S·W′ = 0 gives w₂ = w′₂.

**(G5) Internal relations.** Pairing a left unknown with a constant right vector (κ, λ, μ) imposes κℓ₁ + λℓ₂ + μℓ₃ = c. Pairing a right unknown with a constant left vector imposes the analogous relation on its entries.

**(G6) Left coordinate 2 → right coordinate 1.** Left A = (1, a, α) with A·(0, 1, 1) = 0, so α = −a. Right W = (w, 0, 1) with W's second entry fixed to 0. Then A·W = w + α = w − a, and A·W = 0 gives w = a.

**(G7) Right coordinate 1 → right coordinate 2.** Right U = (u₁, u₂, 1) paired with the constant left vector (1, −1, 0): the equation u₁ − u₂ = 0 gives u₂ = u₁. With (1, 1, 0) instead, u₂ = −u₁.

**(G8) Multiplication.** Left P = (1, x, 0) (third entry fixed to 0), right Q = (q, y, 1). Then P·Q = q + xy, and P·Q = 0 gives q = −xy.

**(G9) Addition.** Left L = (1, a, b), right Rr = (r, 1, 1) (second and third entries fixed to 1). Then L·Rr = r + a + b, and L·Rr = 0 gives r = −(a + b).

**(G10) Moving a value into left coordinate 3.** Left L = (1, y′, β) with L·(0, 1, −1) = 0 gives β = y′.

## 4. The reduction

Take an instance of H10(R) in gate form: unknowns x₁, …, x_n and gates x = c (c ∈ R), x + y = z, x·y = z. For each unknown x_k create a **carrier**, a left vector C_k = (1, x_k, 0).

From a carrier we can produce, by (G1) followed by (G6), a right vector (x_k, 0, 1). By (G3) and (G7), we then get right vectors (x_k, x_k, 1) and (−x_k, x_k, 1), and so a right vector with any of ±x_k in coordinate 1 or 2. Call these **right copies**.

- Gate x_k = c: C_k·f₂ = c.
- Gate x_i·x_j = x_k: a multiplication pair P = (1, p, 0), Q = (q, y, 1) as in (G8). Link p to C_i by (G1). Link Q's coordinate 2 to a right copy with x_j in coordinate 2 by (G4). Link q to a right copy with −x_k in coordinate 1 by (G3). Then −x_k = q = −x_i x_j.
- Gate x_i + x_j = x_k: a vector L = (1, a, b) and Rr = (r, 1, 1) as in (G9). Link a to C_i by (G1). Make L′ = (1, y′, β) with β = y′ by (G10), link y′ to C_j by (G1), and link b to β by (G2). Then b = x_j and r = −(x_i + x_j). Link r to a right copy with −x_k in coordinate 1 by (G3).

**Soundness.** Given any solution of the B₃-system, normalise the frames (§1). Then every gadget enforces the relation stated for it, and the carrier values solve the gate instance.

**Completeness.** Given a solution of the gate instance, take standard frames, fill every carrier, copy and gadget vector with the values dictated above, and set every free linking entry (t, s) to the value that makes its two equations hold. That value is t = −ℓ₂, −ℓ₃, s = −w₁ or −w₂, the same for both linked vectors because the linked entries agree. Each linking vector serves one link only.

All right-hand sides are 0, ±1 (frames and fixed entries) or constants of the instance. ∎

**Result 1.** With R = Z this is a many-one reduction from H10(Z), undecidable by DPRM. The problem is c.e., hence Σ⁰₁-complete. For n > 3, add frame vectors e₄, …, e_n, f₄, …, f_n, normalise with the full n×n frame, and fix coordinates 4, …, n of every gadget vector to 0. So τ(B_n) = 1 for every n ≥ 3.

**Result 2** is the same statement in matrix language. For inner dimension k = 1 the equations are x_i y_j = c, a monomial B, which is in NP by §5 of `9038dd0`.

**Result 3.** Nothing in §1–§4 uses more than the ring axioms. EᵀF = I already makes E invertible over any commutative ring.

## 5. Scalar forms (Result 4)

Let B(u, v) = uᵀGv with G ∈ Z^{m×n}. Unimodular changes of basis on the left and right turn G into its Smith form D = diag(d₁, …, d_r, 0, …), d₁ | d₂ | … | d_r, and they preserve the problem. So B(u, v) = Σ_{k≤r} d_k u_k v_k. Coordinates beyond r do not affect B and play no role.

**Rank 1.** B = d₁u₁v₁ is monomial. τ(B) = 2 by `9038dd0` (one pairing in NP, two pairings undecidable by ManinExtensions §3 of `PortfolioTop30`).

**Rank ≥ 3 with d₁ = d₂ = d₃ = d.** Frames: left e₁, …, e_r and right f₁, …, f_r with B(e_a, f_b) = d_a δ_{ab}. If Ẽ and F̃ are the r×r matrices of their first r coordinates, then ẼᵀDF̃ = D. Taking determinants, det Ẽ·det F̃ = 1, so both are unimodular. The pair u ↦ Ẽ⁻¹u, v ↦ F̃⁻¹v (on the first r coordinates) is integral and preserves B, because D = ẼᵀDF̃ gives Ẽ^{−T}DF̃⁻¹ = D. After it the frames are standard and B(u, f_a) = d_a u_a, so coordinate a can be fixed to c by the equation B(u, f_a) = d_a c. Fix coordinates 4, …, r of every gadget vector to 0. On the remaining vectors B = d·(dot product on the first three coordinates). Multiply every right-hand side of §4 by d. The reduction goes through unchanged. ∎

## 6. Width and relation length (Result 5)

For a scalar form, the number of monomials in a basis is at least the rank, with equality in the Smith basis, so w(B) = rank G. A one-pairing equation of width w is an additive relation with w + 1 terms (w monomials and a constant). Width 1 is binomial, the F₁-level, and is decidable with one pairing. Width 3 (relation length 4) is undecidable with one pairing. Width 2 (relation length 3) is the open case. It is the smallest relation length that ignites elsewhere (x + y = z), but here its three terms are tied in the bipartite shape u₁v₁ + u₂v₂ = c.

## 7. Attempts at width 2

In dimension 2, after frames, consider left (a, b) and right (r, s) with ar + bs = c. A product with a free output needs a vector with two free entries, e.g. left (x, z) against right (y, −1), which gives z = xy. Linking the first entry of (x, z) to another vector needs a right vector (τ, σ). If σ ≠ 0 the link picks up zσ. If σ = 0, the equations xτ = c and x′τ = c only force x = x′ when c ≠ 0, and then τ divides c, which bounds x. Every gadget we tried failed in one of these two ways. This suggests, but does not prove, that width 2 behaves like a divisibility theory.
