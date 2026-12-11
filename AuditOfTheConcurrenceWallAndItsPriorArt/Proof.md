# Audit of the concurrence wall — proofs

Written proof, not independently audited. K is an infinite field of any characteristic. Notation follows BoundedDegreeConcurrenceUniversality (BDCU): faithful realisation, frame value fv, ports, wires, multiplication lines, relays, value program Φ_F. A faithful realisation requires: declared incidences hold, no other point–line incidence among declared objects holds, declared points are distinct, declared lines are distinct.

## 1. What was audited

BDCU Theorem 1 rests on: Facts 0.1–0.4 (classical projective geometry of a line); relay soundness; Lemma 1.1 (relay constructibility); Lemmas 2.1–2.2 (value program); the degree count of §3; and the genericity argument of §4. We re-checked each.

- Facts 0.1–0.4, relay soundness, Lemma 2.1, the degree bookkeeping (wire points 1 + 3, A and B on a multiplication line 1 + 3, U, P, Q 1 + 2, relay points 3, centres 4; lines of size 3, 4, 5): **correct as written.**
- Lemma 2.2: correct. We checked the forbidden coincidences of every multiplication triple (β, α, γ): the five points 0, ∞, 1, β, γ are distinct iff β, α, γ ∉ {0, 1}. In Add(R, T) the triple (R, q, T) needs T ≠ R, which holds because R = τ_j + G is nonconstant in τ_j while T = ±μ(a) does not involve τ_j. The triple (R, m, s) needs q ≠ 0. In characteristic 2, Neg is the identity on values and its triple (1 − u, u/(u + 1), u) is still non-degenerate for u ∉ {0, 1}. Add is never applied with T = R. (The characteristic-2 doubling defect found in the Desargues-wall encoding does not occur in BDCU.)
- Lemma 1.1: the claim "Z_2 ranges over a dense open subset of P²" was justified only "by symmetry". A proof is in §2.
- §4, "Inside one relay": the internal non-incidences were asserted to "already fail in the explicit construction" with no check. A complete check is in §3.
- Size: the program expands f_j(a − b) and repeats Add |c_μ| times, which is exponential in the bit size of F. Repair in §4.

No statement of BDCU is false. After §§2–4 its Theorem 1 is fully proved, and the reduction is polynomial.

## 2. The relay family and its second centre

Fix distinct lines h, g with ports H = (H_1..H_4) ⊂ h and G = (G_1..G_4) ⊂ g, none of them equal to O := h ∩ g, and let σ : h → g be the projective isomorphism with σ(H_k) = G_k.

**Lemma 2.1 (parametrisation).** A triple (r, Z_1, Z_2) with r a line, Z_1 ∉ h ∪ r, Z_2 ∉ r ∪ g, is a relay from H to G (i.e. π_2 ∘ π_1 = σ, where π_1 : h → r is the perspectivity from Z_1 and π_2 : r → g that from Z_2) iff, writing P = r ∩ g, Z_1 lies on the line through P and σ^{-1}(P), and Z_2 is the centre of the perspectivity τ = σ ∘ π_1^{-1} : r → g.

*Proof.* τ is a perspectivity iff it fixes r ∩ g = P (BDCU Fact 0.4), i.e. iff π_1^{-1}(P) = σ^{-1}(P), i.e. iff Z_1, P, σ^{-1}(P) are collinear. ∎

So the relay family Π_rel is: r in the open set of lines avoiding the eight port points and O; Z_1 on the line P σ^{-1}(P) minus finitely many points (BDCU's construction with X = P). It is an open subset of a P¹-bundle over an open set of the dual plane, hence irreducible and rational of dimension 3.

**Lemma 2.2.** The map Π_rel → P², (r, Z_1) ↦ Z_2, is dominant. So is (r, Z_1) ↦ Z_1.

*Proof.* For Z_1: as r varies, P runs over g, and the lines P σ^{-1}(P) (P ≠ O, so σ^{-1}(P) ∉ g and the line is not g) meet g in the single point P, so different P give different lines; there are infinitely many. Z_1 runs over an open part of each, so its image is dense.

For Z_2: let Q = r ∩ h. Since π_1 fixes Q, τ(Q) = σ(Q), so Z_2 lies on the line Q σ(Q). Fix r. If Z_2 were constant as Z_1 moves on its line, then τ would be constant, hence π_1 = τ^{-1} ∘ σ would be constant, hence its centre Z_1 would be constant: a contradiction. So Z_2 moves along the line Q σ(Q). As r varies, Q runs over h and these lines are infinitely many distinct lines (they meet h at different points Q, once σ(Q) ∉ h, i.e. Q ≠ σ^{-1}(O)). Hence the image of Z_2 is dense. ∎

## 3. Internal conditions of one relay

With r, Z_1, Z_2 as above, R_k = π_1(H_k). We show that each internal faithfulness condition fails only on a proper closed subset of Π_rel. Since Π_rel is irreducible, all hold simultaneously on a dense open set.

| condition | reason it is proper |
|---|---|
| R_k distinct | π_1 injective |
| R_k ∉ h | the ray Z_1H_k meets h only at H_k (Z_1 ∉ h); R_k = H_k would put H_k on r, excluded by choice of r |
| R_k ∉ g | R_k ∈ g ⇒ R_k = P, i.e. H_k = σ^{-1}(P) ⇒ G_k = P ∈ r, excluded |
| R_k ≠ H_j, G_j | the same two arguments |
| Z_1 ∉ g | Z_1 ∈ g ∩ (line P σ^{-1}(P)) = {P}, excluded |
| Z_2 ∉ h | Z_2 ∈ h ∩ (line Q σ(Q)) = {Q} unless σ(Q) ∈ h; but Z_2 = Q ∈ r is impossible; σ(Q) ∈ h means Q = σ^{-1}(O), one value of r ∩ h, a proper condition |
| Z_1 ≠ Z_2 | if equal, H_k, R_k, G_k are collinear with Z_1 for all k, so Z_1 lies on the fixed line H_1G_1: proper by Lemma 2.2 |
| ray Z_1H_k ≠ ray Z_2G_j | equality puts Z_1 on the fixed line H_kG_j: proper by Lemma 2.2 |
| G_j ∉ ray Z_1H_k | Z_1 on the fixed line H_kG_j: proper |
| H_j ∉ ray Z_2G_k | Z_2 on the fixed line H_jG_k: proper by Lemma 2.2 |
| R_j ∉ ray Z_1H_k, R_j ∉ ray Z_2G_k (j ≠ k) | each ray meets r in exactly one point, R_k |
| r ≠ any ray, r ≠ h, g | r contains neither centre; r avoids the port points |

The external conditions (relay objects versus everything placed earlier) are as in BDCU §4: a new centre avoids any given point or line because it is dominant (Lemma 2.2); a new ray through a port point avoids any other given point because its centre is dominant; R_k avoids a given line ℓ ≠ ray, because with Z_1 and P fixed, rotating r about P moves R_k along the ray. The node placements (independent generic elements of PGL_3(K) applied to standard models) and the value parameters complete an irreducible rational parameter space, whose K-points are Zariski dense since K is infinite. This finishes the proof of BDCU Theorem 1.

## 4. Polynomial size

First rewrite F as a system E of atoms of three kinds: x + y = z, x · y = z, x = 1 (one fresh variable per subterm; integer constants built by repeated doubling from 1; negative coefficients moved across). This is polynomial in the bit size of F and preserves solvability in every field. Each atom gives one polynomial f_j(x) whose expansion f_j(a − b) has at most 6 monomials, all with coefficients ±1, of degree ≤ 2:

- x + y − z gives a_x − b_x + a_y − b_y − a_z + b_z;
- x y − z gives a_x a_y − a_x b_y − b_x a_y + b_x b_y − a_z + b_z;
- x − 1 gives a_x − b_x with c_0 = −1.

The program Φ_E then has O(|E|) triples and twists, every running sum still has the form τ_j + G(a) with G free of τ_j, and BDCU Lemma 2.2 applies verbatim. So S_E is computed in polynomial time, which is what the Th_∃⁰(K)-equivalences of BDCU Cor. 2 and of 9365f5c need.

## 5. Prior art (opened)

**Dobler–Kobourov–Mondal–Nöllenburg, arXiv 2411.13985v3.** A line representation of a hypergraph is an injective map of vertices to points and of hyperedges to lines of ℝ² with v ∈ e ⟺ ρ(v) ∈ ρ(e) (§2). This is the faithful realisation of the corresponding line-scheme. Theorem 5: line representability of rank-3 linear hypergraphs is ∃ℝ-hard (reduction from rank-3 matroid representability, Kim–de Mesmay–Miltzow, using Pappus gadgets whose anchors have degree 2). Corollary 6: by point–line duality, the same holds for hypergraphs of maximum degree 3. Observation 7: linear hypergraphs of maximum degree 2 always have a line representation. So, over ℝ, both sides of the "wall at 3" predate our packages. Their instances have unbounded line size at degree 3.

**Roy, arXiv 2612.08355v1 (4 Dec 2026).** Theorem 1: a linear-time transformation from signed collinearity on n points to a named incidence system in which every line has exactly 3 points and every point lies on exactly 5 lines; for every infinite field the source is realisable iff the output is strictly realisable. Strict representation is our faithful realisation. Dualising: point-degree exactly 3 and lines of exactly 5 points, over every infinite field. Since signed collinearity over K is equivalent to Th_∃⁰(K) by von Staudt coordinatisation, this contains our Theorem B of 9365f5c with a better line size (5 against our 7). Roy also proves (Theorem 4) that triple-line schemes of maximum degree 3 are local complete intersections with square-zero nilradical in characteristic 0, and (Cor. 3) scheme universality at maximum degree 5. The latter, dualised, overlaps our package MurphysLawAtPointDegreeThree (which is characteristic-free over ℤ but has lines of up to 7 points).

Our gadget (Desargues, 7 new points, 9 lines) and theirs (Pappus, 6 new points, 8 lines) both force three anchors, each of degree 2 in the gadget, onto an undeclared line.

## 6. Proposition C: capacity of pencil ports

Setting: every declared line has exactly 3 points, every point lies on ≤ 4 declared lines. A *pencil port* is a point Z on exactly 4 declared lines; its value is the cross-ratio of the four lines in a chosen order.

**Direct link.** Pencil ports Z ≠ Z′ with lines ℓ_1..ℓ_4 and ℓ′_1..ℓ′_4, where ℓ_1 = ℓ′_1 is the line ZZ′, and declared points R_k ∈ ℓ_k ∩ ℓ′_k (k = 2, 3, 4) lying on a declared line r.

**Lemma 6.1.** In a faithful realisation a direct link forces cr(ℓ_1..ℓ_4) = cr(ℓ′_1..ℓ′_4).

*Proof.* Z ∉ r and Z′ ∉ r (undeclared incidences). Cutting the pencil at Z by r gives the points M = ℓ_1 ∩ r, R_2, R_3, R_4, which are distinct since the four lines through Z are distinct and Z ∉ r. The pencil at Z′ cut by r gives the same four points, because ℓ′_1 = ℓ_1 and ℓ′_k ∩ r = R_k. The cross-ratio of a pencil equals that of its section by any line not through the centre. ∎

**Proposition 6.2.** A pencil port has direct links to at most two other pencil ports.

*Proof.* Each line through Z has exactly two declared points besides Z ("places"), so Z has 8 places. A direct link to Z′ occupies one place on each of the four lines through Z: Z′ on ZZ′, and R_k on ℓ_k. If two links occupy no common place, three links would need 12 > 8 places. Suppose links to Z′ and Z″ share a place R on a line ℓ through Z. Then R lies on ℓ, on a line through Z′, on a line through Z″, and on the link lines r′ and r″. Degree ≤ 4 forces r′ = r″ =: r. Both links then have their three R-points on r, which has only 3 points, so they have the same R-points and use the same three lines through Z for them. Hence the common lines ZZ′ and ZZ″ are both the fourth line through Z, so Z, Z′, Z″ lie on one declared line m, which is then full. A third link would need a place on m, either for its partner or for one of its R-points. ∎

The multiplication identity fv(A,B,U;Q) = fv(A,B,U;P)·fv(A,B,P;Q) needs five collinear points, dually five concurrent lines, i.e. degree 5. So the transport-and-multiply calculus of BDCU cannot be run at (triple lines, degree 4): it has no fan-out (Prop. 6.2) and no multiplication. This is a no-go for that method only. Roy's question for triple lines and degree 3 or 4 stays open.
