# One fixed matroid is universal: proof

Status: informal, not independently audited. The only external inputs are the DPRM theorem (through Lemma 1.1 of FixedObjectUniversalityForDecisionProblems, sha 4d86d3f) and the theorem that ℤ is Diophantine in ℚ (Bhargava–Burungale, arXiv 2611.16130). Everything else is proved here.

## 0. Statements

All matroids are simple, of rank 3, and given by their lines: a finite set E with a family of subsets ("lines", each of size ≥ 3) any two of which meet in at most one element. Such a family always defines a simple rank-3 matroid (a linear space): a triple is dependent iff it lies in a line. A *realisation over K* is an injective map E → ℙ²(K) whose collinear triples are exactly the dependent triples.

Fix four elements O, ∞_X, ∞_Y, E₁ of E in general position (no three of them dependent), an element U, the line X ⊇ {O, U, ∞_X} and the line {U, E₁, ∞_Y}. In a realisation, move O, ∞_X, ∞_Y, E₁ to (0:0:1), (1:0:0), (0:1:0), (1:1:1) by the unique projective transformation. Then X is the line y = 0, U = (1:0:1), and every element V on X other than ∞_X has an affine *coordinate* c(V) ∈ K with V = (c(V):0:1). Equivalently c(V) is the cross-ratio of (∞_X, O; U, V), so it does not depend on the normalisation.

**Theorem M′ (cross-ratio spectra).** Let K be a field of characteristic 0. Let S(v; x) be a finite system of polynomial equations with integer coefficients in parameters v = (v_1, …, v_m) and unknowns x = (x_1, …, x_k). There is a matroid M_S, constructed from S alone, containing O, U, ∞_X, ∞_Y, E₁ and marked elements V_1, …, V_m on X, such that for every v ∈ K^m with the v_i pairwise distinct and v_i ∉ {0, 1}:

  M_S has a realisation over K with c(V_i) = v_i for all i  ⟺  S(v; x) has a solution x ∈ K^k.

The matroid M_S is realisable over ℚ as soon as S(v; x) has a rational solution for one admissible v.

**Theorem M (one fixed universal matroid).** There is one rank-3 matroid M* with two marked elements V_1, V_2 on X such that for all e, n ∈ ℕ:

  M* has a rational realisation with c(V_1) = e + 2 and c(V_2) = −(n + 2)  ⟺  n ∈ W_e.

**Corollary M.1 (spectra).** For a matroid M with a marked element V on X, call Spec_K(M, V) = {c(V) : realisations of M over K} its *cross-ratio spectrum*. For every field K of characteristic 0, the cross-ratio spectra are exactly the subsets of K ∖ {0, 1} that are Diophantine over K. Over ℚ, ℤ ∖ {0, 1} is a spectrum: there is one matroid whose rational realisations all have an integral cross-ratio at a fixed quadruple, and every integer other than 0, 1 occurs.

**Corollary M.2 (index sets for one fixed matroid).** With R_e = {n : M* has a rational realisation with c(V_1) = e + 2, c(V_2) = −(n + 2)}: R_e = W_e, so "R_e = ∅" is Π⁰₁-complete, "R_e finite" Σ⁰₂-complete, "R_e cofinite" Σ⁰₃-complete, "R_e Turing-complete" Σ⁰₄-complete, and every nontrivial property of the c.e. set R_e is undecidable (Rice's theorem for one fixed matroid). With one marked element, rational realisability of one fixed matroid with one prescribed cross-ratio is already Σ⁰₁-complete.

## 1. The fixed system and its normal form

By Lemma 1.1 of 4d86d3f there is a finite system over ℤ in integer unknowns and two parameters (e, n) that is solvable iff n ∈ W_e. Replace every unknown by a rational unknown together with the fixed existential definition of ℤ in ℚ (Bhargava–Burungale). Put v_1 = e + 2 and v_2 = −(n + 2), so e = v_1 − 2 and n = −v_2 − 2. The result is a fixed system S*(v_1, v_2; x) over ℤ, solvable in ℚ iff n ∈ W_e. Theorem M is Theorem M′ for S*, because e + 2 ≥ 2 and −(n + 2) ≤ −2 are distinct and avoid 0, 1.

**Normal form.** Every system can be rewritten, with new unknowns, as a conjunction of equations of the forms

  (N1) z = x + y,  (N2) z = x·y,  (N3) z = 1,  (N4) z = v_i,

where in (N1) and (N2) the output z differs from x and from y (x = y is allowed). Every polynomial is a straight-line program in + and ×. Constants come from three unknowns u, o, m: u = 1 (N3); t = o + u and t = 1 force o = 0; o = m + u forces m = −1. Every integer constant is a sum of copies of u or of m. An equality a = b of unknowns is written a = b + o. An equation whose output also occurs as an input, such as z = x + z, is replaced by z = x + w, w = z·u, which has distinct outputs. The parameters occur only in (N4). Solutions correspond bijectively.

## 2. Coordinates, value points and the two gadgets

Affine coordinates (a, b) stand for (a:b:1), and L∞ is the line z = 0. A *direction* is a point of L∞. All *value points* lie on X, and we identify a value point with its coordinate. The frame is O = 0, U = 1, ∞_X, ∞_Y, E₁ = (1, 1).

**Addition gadget A(a, b; P) → a + b.** The inputs are value points a, b, and P = (p₁, p₂) is an auxiliary point with p₂ ≠ 0.
- D₁ = direction of OP.
- Q = (line P∞_X) ∩ (line B D₁), where B is the point b. Solving gives Q = P + (b, 0).
- D₂ = direction of AP, where A is the point a.
- C = (line Q D₂) ∩ X. Solving gives C = a + b.

New lines (3 points each): {O, P, D₁}, {P, Q, ∞_X}, {B, Q, D₁}, {A, P, D₂}, {Q, C, D₂}. Together with "all value points on X" and "all directions on L∞", these incidences force C = a + b in every configuration in which P ∉ X ∪ L∞ and A ≠ O. The computation is the one displayed.

**Multiplication gadget M(a, b; P) → a·b.**
- D₁ = direction of UP.
- Q = (line O P) ∩ (line A D₁). Solving gives Q = aP.
- D₂ = direction of PB.
- C = (line Q D₂) ∩ X. Solving gives C = ab.

New lines: {O, P, Q}, {U, P, D₁}, {A, Q, D₁}, {P, B, D₂}, {Q, C, D₂}. These force C = ab whenever P ∉ X ∪ L∞ and a ≠ 0.

The first computation: with Q = sP on OP, Q − A must be parallel to P − U, which gives s = a. The second: aP + t(B − P) has second coordinate 0 at t = a, and then first coordinate a·b. For addition: P + s(1, 0) = B + t·P gives t = 1, s = b; then Q + t(P − A) meets X at t = −1, at the point a + b.

Each use of a gadget has its own auxiliary point P. When the output C is required to be an already existing value point, the gadget's line {Q, C, D₂} uses that element. This is the only way in which the construction imposes equations.

## 3. The construction M_S

Let S be in normal form. Its unknowns are x_1, …, x_k, and in (N4) we treat each parameter occurrence through its own unknown w_i, with the equation w_i = v_i.

**Free value points.** For every unknown x (the w_i included) take three elements T_x, S_x, S′_x on X. For every equation g take one element ρ_g on X. For every parameter take the marked element V_i on X. In a realisation, read off

  x := c(T_x) − c(S_x) − c(S′_x).  (3.1)

Write σ_x = S_x + S′_x, so that T_x = x + σ_x. *Neither σ_x nor x is ever constructed as a point.*

**Chains.** Each equation g becomes two *chains* of additions and multiplications starting from ρ_g. Their two final points are made one element, as described in §2. Below, "+ W" means "apply A(current, W; P_fresh)", and products are built with M(·, ·; P_fresh). Every product needed by some chain is built exactly once and then shared (one element per product of two free value points).

- (N1) z = x + y. Left chain: ρ + T_x, + T_y, + S_z, + S′_z. Right chain: ρ + T_z, + S_x, + S′_x, + S_y, + S′_y. The final points agree iff ρ + x + σ_x + y + σ_y + σ_z = ρ + z + σ_z + σ_x + σ_y, that is iff x + y = z.
- (N2) z = x·y. Products: T_xT_y, S_xS_y, S_xS′_y, S′_xS_y, S′_xS′_y, S_xT_y, S′_xT_y, T_xS_y, T_xS′_y. Left chain: ρ + T_xT_y, + S_xS_y, + S_xS′_y, + S′_xS_y, + S′_xS′_y, + S_z, + S′_z. Right chain: ρ + T_z, + S_xT_y, + S′_xT_y, + T_xS_y, + T_xS′_y. The final points agree iff T_xT_y + σ_xσ_y + σ_z = T_z + σ_xT_y + T_xσ_y, that is iff (T_x − σ_x)(T_y − σ_y) = T_z − σ_z, that is iff xy = z.
- (N3) z = 1. Left: ρ + T_z. Right: ρ + U, + S_z, + S′_z. They agree iff z = 1.
- (N4) w_i = v_i. Left: ρ + T_{w_i}. Right: ρ + V_i, + S_{w_i}, + S′_{w_i}. They agree iff w_i = c(V_i).

M_S is the linear space on all elements so constructed, with lines: X (all value points and ∞_X), L∞ (all directions, ∞_X and ∞_Y), {U, E₁, ∞_Y}, and the five 3-point lines of every gadget use. Any two of these lines meet in at most one element. A gadget line meets X in exactly one element and L∞ in exactly one element, and two gadget lines share at most their common element (P, Q, D₁ or D₂), as one checks from the lists in §2. So M_S is a simple rank-3 matroid. It depends on S only.

## 4. Soundness

Let φ be a realisation of M_S over K with c(V_i) = v_i, normalised as in §0. Then X is y = 0 and L∞ is z = 0, because L∞ is the line through ∞_X, ∞_Y. In every gadget use, P ∉ X ∪ L∞, since {P, O, ∞_X} and {P, ∞_X, ∞_Y} are independent. Also A ≠ O in the addition gadget and a ≠ 0 in the multiplication gadget, because distinct elements go to distinct points. So by §2 every gadget computes its output correctly. Each chain therefore computes the displayed polynomial in the coordinates of the free value points, and the identification of final points gives the displayed identity. With x defined by (3.1), every equation of S holds, and w_i = v_i. So S(v; x) is solvable over K. ∎

## 5. Completeness: generic choices give exactly M_S

Fix an admissible v and a solution x ∈ K^k of S(v; x). We choose the free data: the values c(S_x), c(S′_x), c(ρ_g) ∈ K and the auxiliary points P (two coordinates each). Then T_x := x + S_x + S′_x, and the rest of the configuration is determined. Call these choices the *parameters*. Every constructed point has coordinates that are rational functions of the parameters with coefficients in K. We must show that some choice of parameters in K gives a configuration in which all elements are distinct and the only collinear triples are those inside lines of M_S. Each unwanted coincidence or collinearity is the vanishing of a rational function of the parameters. Since K is infinite, it suffices that none of these functions is *identically* zero (a finite union of proper hypersurfaces does not cover K^N). This is where the salts ρ_g and the split shifts σ_x = S_x + S′_x are used.

### 5.1 Value points on X

Write Π for the shift parameters S_x, S′_x, ρ_g. Every value point is a polynomial in Π whose coefficients are polynomials in the fixed solution x and in v. Each such polynomial has degree ≤ 2 in Π. The solution enters only through T_x = x + σ_x, so in every value point the solution appears only in terms of Π-degree strictly lower than that of the top-degree part of a factor.

**Criterion.** Two value points f ≠ g are distinct for generic Π if the highest-degree homogeneous component (in Π) of f − g that is nonzero contains a monomial whose coefficient is a nonzero constant, independent of x. This holds in particular if that component has degree 2, or has degree ≥ 1 and contains a variable of Π that occurs in neither f nor g multiplied by a solution coordinate.

We check all pairs of value points by type:

| Type | Points | Top component (constant coefficients) |
|---|---|---|
| (a) | O = 0, U = 1, V_i = v_i | constants, pairwise distinct by admissibility |
| (b) | S_x, S′_x, ρ_g | one variable of Π |
| (c) | T_x = x + σ_x | σ_x |
| (d) | products of two free value points (types b, c) | degree 2: σ_xσ_y, S_xσ_y, σ_xS_y, S_xS_y, … |
| (e) | chain points of equation g | contain ρ_g with coefficient 1 |

- (a) against anything else: every point of types (b)–(e) has nonzero Π-degree with a constant coefficient. ✓
- (b), (c) among themselves: T_x − S_x has S′_x with coefficient 1, T_x − T_y has S_x, and so on. ✓
- (d) against (b), (c): the product has a degree-2 top with coefficient 1. ✓
- (d) against (d): the degree-2 tops are products of two linear forms from {S_x, S′_x, σ_x}. They are distinct for distinct products by unique factorisation (no σ_x is proportional to an S_y). Products that are the same polynomial were built once. ✓
- (e) against (a)–(d), or against a chain point of another equation h ≠ g: the coefficient of ρ_g differs (1 against 0). ✓
- (e) against (e) in the same equation, other than the final pair. For (N1), the pure linear parts of the chain points are σ_x; σ_x+σ_y; σ_x+σ_y+S_z (left) and σ_z; σ_z+S_x; σ_z+σ_x; σ_z+σ_x+S_y (right), each plus ρ. Since z ∉ {x, y}, a left point contains S′_z only at the end, while every right point contains it, and within one side the sets differ. ✓ For (N2), the degree-2 tops are σσ; σσ+S_xS_y; σσ+S_xσ_y; σσ+S_xσ_y+S′_xS_y; 2σσ (left, then two further points that add S_z and then S′_z) and 0; S_xσ_y; σσ; σσ+σ_xS_y (right), where σσ := σ_xσ_y. Where two degree-2 tops agree (left 1 and right 3: both σσ), the degree-1 components differ by xσ_y − σ_z, which contains S_z with coefficient −1. S_z cannot be cancelled, since z ∉ {x, y} and no product in a chain involves S_z. Left points 5, 6 against right point 3 or 4 differ already in degree 2. Left 6 and left 7 against the right side differ in S_z, S′_z. ✓ (N3) and (N4) are immediate (ρ + σ_z against ρ + 1, ρ + 1 + S_z, ρ + v_i, …). ✓

So for generic Π all value points are distinct. In particular no value point equals 0, 1 or v_i, every input a of a multiplication gadget is nonzero, and every input A of an addition gadget differs from O.

### 5.2 Points off X

Each gadget use h has its own auxiliary point P_h, with two fresh parameters that occur nowhere else. All value coordinates are independent of the P-parameters. The other non-X points of gadget h are Q_h (equal to P_h + (b, 0) or a·P_h, so for fixed value coordinates it ranges over an open subset of the plane as P_h varies) and D₁_h, D₂_h (directions that vary with P_h). We check every triple of distinct elements that does not lie in a line of M_S. We order gadget uses by construction and argue for the newest gadget h involved in the triple.

1. *Two value points and a non-X point R.* The line is X. P_h and Q_h lie off X: P_h is generic, and Q_h = aP_h with a ≠ 0, or Q_h = P_h + (b, 0). Directions other than ∞_X lie off X: D₁_h is the direction of OP_h or UP_h and D₂_h that of AP_h or P_hB. None of these is horizontal, because p₂ ≠ 0. ✓
2. *Three directions.* They lie in L∞, a line of M_S. ✓
3. *A triple containing P_h together with two elements R, S not depending on P_h.* P_h avoids the finitely many lines RS (R ≠ S by induction). ✓
4. *A triple containing Q_h or a direction of gadget h, together with two elements R, S not depending on P_h.* As P_h varies, Q_h moves through an open set, so it avoids the line RS. A direction D of gadget h moves along L∞ (for instance D₂ = direction of AP_h takes every value but finitely many), so it equals the point RS ∩ L∞ only for finitely many P_h, unless RS = L∞, which is case 2. ✓
5. *A value point C together with two non-X points R, S, at least one of them from gadget h.* The line RS meets X in one point. If RS is a line of gadget h, that point is the element of M_S on it: O, U, A, B, ∞_X or C_h. Equality with C is then excluded by 5.1, or is the intended incidence. Otherwise the intercept depends nonconstantly on the coordinates of P_h. The reason is that one of R, S moves (in an open set, or along L∞ in a direction varying with P_h) while the other is fixed or moves differently. So the intercept is not identically equal to the coordinate of C, which does not depend on P_h. The remaining same-gadget pairs are {P_h, Q_h}, {P_h, D_i}, {Q_h, D_i} and {D₁, D₂}. They span gadget lines or the lines OP_h, AP_h, BD₁, QD₂, PQ, UP_h, L∞, all listed in §2, and meet X in O, A, B, C_h, ∞_X or U. ✓
6. *Three non-X points with at least one from gadget h, not covered above.* If two of them are from gadget h and span a gadget line ℓ, the third is either on ℓ (intended) or must avoid ℓ. A point of an earlier gadget avoids ℓ because ℓ moves with P_h. A frame point avoids ℓ for the same reason: ℓ passes through a fixed element of X or L∞ and through P_h or Q_h. The same-gadget triples not in a line are checked directly. For addition: (Q, D₁, P) would force B ∈ OP, i.e. b = 0. (Q, D₂, P) would force Q ∈ AP, i.e. b = 0. (Q, D₂, O) would force a + b = 0, i.e. C = O. (P, D₁, D₂) is impossible since P ∉ L∞. For multiplication: (Q, D₁, P) would force Q ∈ UP, hence a = 1 or Q = P. (Q, D₂, O) would force Q ∈ line through O parallel to PB, hence a = 0 or B = O. (P, Q, D₁) would force D₁ ∈ OP, hence U ∈ OP. Each of these is excluded by 5.1 (b ≠ 0, a ≠ 0, 1, a + b ≠ 0, a·b ≠ 0) or by genericity of P. If only one point is from gadget h, case 3 or 4 applies. ✓
7. *Frame points E₁, ∞_Y.* E₁ and ∞_Y are fixed. Every line through two other elements that moves with some P_h avoids them generically, and the fixed lines (X, L∞, {U, E₁, ∞_Y}) are lines of M_S. ✓

All conditions in 5.1–5.2 are finitely many non-identically-vanishing rational functions of the parameters. A common nonvanishing point exists in K^N because K is infinite. The resulting configuration realises M_S, and c(V_i) = v_i by construction. ∎

## 6. Proofs of the theorems and corollaries

*Theorem M′.* Soundness is §4 and completeness is §5. Realisability over ℚ: apply §5 with K = ℚ to a rational solution.

*Theorem M.* Apply Theorem M′ to S* of §1, with v = (e + 2, −(n + 2)).

*Corollary M.1.* Given a Diophantine D ⊆ K ∖ {0, 1}, defined by ∃x S(v; x) = 0 with one parameter, Theorem M′ with m = 1 gives Spec_K(M_S, V_1) = D. Conversely, Spec_K(M, V) is the projection of the K-points of the realisation space, which is defined by polynomial equations (collinearities) and inequations (non-collinearities and distinctness, each written ∃u: u·det = 1). So it is Diophantine over K, and it avoids 0 and 1 because V ≠ O, U. For K = ℚ and D = ℤ ∖ {0, 1}, which is Diophantine over ℚ by Bhargava–Burungale, this gives the stated matroid.

*Corollary M.2.* R_e = W_e by Theorem M. The index-set complexities are those of {e : W_e ∈ 𝒞} (Rogers, *Theory of recursive functions*, §14–15; the same table is in FixedObjectUniversalityForDecisionProblems, Cor 2.2). With one marked element, use the system for the halting set K₀: S(v; x) solvable iff v − 2 ∈ K₀. ∎

## 7. Remarks

**What the salts do.** Without the split shift σ_x = S_x + S′_x, the points T_x and S_x would differ by the bare solution value x and would coincide whenever x = 0. Without the per-equation salt ρ_g, the same partial sum could occur in two equations with different bare parts. In both cases the matroid would depend on the solution. This was the gap in the earlier appeal to Sturmfels' encoding (FixedObjectUniversalityForDecisionProblems, `Correction-5.5.md`). With σ split, no constructed point has σ_x as its top part except T_x itself.

**Characteristic.** §2 works in every characteristic and §5 uses only that K is infinite. The criterion of 5.1, though, uses that constants such as 2 (from x = y) and the v_i are nonzero, and that the v_i are distinct. In characteristic p the same proof goes through with admissible v adjusted. We state only characteristic 0.

**Oriented matroids.** Over ℝ, the same construction with oriented data does not give anything beyond Mnëv's theorem, since all instances are decidable by Tarski. The point of Theorem M is that rationality and a fixed combinatorial type already carry a universal answer set.
