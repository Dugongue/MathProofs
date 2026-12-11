# Desargues forcing and the concurrence wall at three — proofs

Status: informal, not independently audited. K denotes an infinite field of any characteristic unless stated otherwise.

## 0. Definitions and the input construction

**Line-schemes and faithful realisations.** A line-scheme S = (𝒫, ℒ, I) consists of finite sets of points and lines and an incidence relation I ⊆ 𝒫 × ℒ. A *faithful realisation* over K assigns a point x_p ∈ P²(K) to each p and a line y_ℓ ⊂ P²(K) to each ℓ such that:
- x_p ∈ y_ℓ ⟺ (p, ℓ) ∈ I;
- points are pairwise distinct;
- lines are pairwise distinct.

Faithfulness polices only the *declared* lines. Three declared points may be collinear on a line that is not declared. This notion is self-dual under projective duality. The point-degree is deg p = #{ℓ : (p, ℓ) ∈ I}. The size of a line is its number of declared points.

**Input (BoundedDegreeConcurrenceUniversality, Thm 1 and §§1–3).** For every finite F ⊂ ℤ[x_1, …, x_n] there is an explicitly constructed scheme S_F with the following property: for every infinite K, S_F is faithfully realisable over K iff F has a common zero in K^n. Its building blocks are:
- *wires*: lines with 4 declared points;
- *multiplication lines*: lines with 5 declared points A, B, U, P, Q, carrying ports β = (A,B,U,P), α = (A,B,P,Q), γ = (A,B,U,Q) and forcing γ = β·α;
- *relays*: from a port H on line h to a port G on line g. A relay consists of a relay line r with 4 points R_1..R_4, a centre Z_1 with four 3-point rays {Z_1, H_k, R_k}, and a centre Z_2 with four 3-point rays {Z_2, R_k, G_k}. It forces equality (up to a fixed anharmonic twist) of the frame values of H and G.

In S_F:
- every point lies on at most one line of size ≥ 4;
- every wire point lies on ≤ 3 rays;
- on a multiplication line, A and B lie on 3 rays each and U, P, Q on 2;
- every relay point R_k lies on 2 rays;
- every centre lies on 4 rays and on no other line.

We use exactly two facts from that package:
- the algebraic soundness and completeness of the value program (its Lemmas 2.1, 2.2);
- the relay construction lemma (its Lemma 1.1).

We do *not* reuse its faithfulness bookkeeping for lines of size ≥ 4, because those lines will no longer be declared. Soundness is re-proved in §2 below.

## 1. Desargues forcing

**Definition (Desargues gadget D(X, Y, Z)).** Let X, Y, Z be three declared points. The gadget adds:
- seven new points O, P, Q, R, P′, Q′, R′;
- nine declared lines, each with exactly three points:

  OPP′, OQQ′, ORR′, PQX, P′Q′X, QRY, Q′R′Y, RPZ, R′P′Z.

The line XYZ is **not** declared.

**Lemma 1.1 (soundness).** In every faithful realisation of a scheme containing D(X, Y, Z), the points X, Y, Z are collinear.

*Proof.* Write o, p, q, … for representative vectors in K³.

(i) P, Q, R are not collinear. Otherwise the declared lines PQX and QRY both contain P, Q and R and are equal, but they are distinct declared lines. In the same way P′, Q′, R′ are not collinear.

(ii) O lies on none of the lines PQ, QR, RP. If O ∈ PQ, then the declared lines OPP′ and PQX share the two points O and P and are equal, a contradiction. The other cases are the same. Hence o, p, q, r are pairwise independent and o, p, q are linearly independent (and similarly for the other pairs).

(iii) P′ ≠ O and P′ ≠ P, and P′ lies on the line OP. So p′ can be scaled to p′ = p + a·o with a ≠ 0. Similarly q′ = q + b·o and r′ = r + c·o with b, c ≠ 0.

(iv) X lies on the distinct declared lines PQX and P′Q′X, so X = PQ ∩ P′Q′. Write x = αp + βq = γp′ + δq′ = γp + δq + (γa + δb)o. Since o, p, q are independent, γa + δb = 0, with α = γ and β = δ. So x is proportional to bp − aq. Likewise y ∝ cq − br and z ∝ ar − cp.

(v) Now c(bp − aq) + a(cq − br) + b(ar − cp) = 0 is a nontrivial linear relation among representatives of the three distinct points X, Y, Z. So they span a 2-dimensional subspace, that is, they are collinear. ∎

**Lemma 1.2 (completion).** Let X, Y, Z be distinct collinear points of P²(K), and let 𝒪 be any finite set of points and lines. Then the gadget can be completed over K so that all of the following hold:
- all nine declared incidences hold, and no other incidence holds among the gadget's 10 points and 9 lines;
- the new points avoid every line of 𝒪 and every point of 𝒪;
- the new lines avoid every point of 𝒪 other than X, Y, Z, and are different from every line of 𝒪;
- X, Y and Z each lie on exactly two of the new lines.

*Proof.* Construction:
1. Choose O and P in P².
2. Choose Q on the line PX.
3. Put R = QY ∩ PZ.
4. Choose P′ on OP.
5. Put Q′ = P′X ∩ OQ and R′ = Q′Y ∩ OR.

With p′ = p + a·o, the construction gives q′ = q + b·o with x ∝ bp − aq, and r′ = r + c·o with y ∝ cq − br. The point Z̃ := R′P′ ∩ RP is ar − cp. By the relation in Lemma 1.1(v), Z̃ lies on the line XY. Since R ∈ PZ, the point Z also lies on RP. When RP ≠ XY, the lines RP and XY meet in one point, so Z̃ = Z and R′, P′, Z are collinear.

The parameter space consists of (O, P) in an open subset of P² × P², then Q on a line, then P′ on a line. It is an irreducible rational variety, so its K-points are Zariski dense. Each requirement in the statement is a condition "polynomial ≠ 0". It therefore suffices to show that no such condition vanishes identically.

*External conditions.*
- P is generic in P², so the lines PX and PZ are generic lines through X and Z. Neither contains any other point of 𝒪 or equals any line of 𝒪.
- Q is generic on PX, so QY is a generic line through Y.
- R moves along PZ as Q moves along PX. This is the perspectivity from Y, since Y ∉ PX ∪ PZ for P off the line XY. So R avoids any given point, and it avoids any line of 𝒪 other than PZ.
- O is generic, so the lines OP, OQ, OR are generic through P, Q, R, and O avoids 𝒪.
- P′ is generic on OP. Q′ and R′ move with P′ (perspectivities from X and from Y). The lines P′X, Q′Y and R′P′ are generic through X, Y and Z.

*Internal conditions.* These are invariant under PGL₃(K), and PGL₃(K) acts transitively on triples of distinct collinear points. So it suffices to exhibit one completion with every internal condition satisfied. Take o = (0,0,1), p = (1,0,0), q = (0,1,0), r = (1,1,1), and p′ = p + a·o, q′ = q + b·o, r′ = r + c·o. Then x = (b, −a, 0), y = (b, b−c, b) and z = (a−c, a, a). The nine lines are:

| line | equation | extra conditions for exactness (none of the other 7 points on it) |
|---|---|---|
| OPP′ | Y = 0 | a ≠ 0, b ≠ c |
| OQQ′ | X = 0 | b ≠ 0, a ≠ c |
| ORR′ | X = Y | a + b ≠ 0, c ≠ 0 |
| PQX | Z = 0 | a, b ≠ 0, c ≠ −1 |
| P′Q′X | Z = aX + bY | a + b ≠ 1, a + b ≠ 1 + c, and a + b − c ≠ 1 (twice) |
| QRY | X = Z | a ≠ 1, b ≠ 0, c ≠ 0 |
| Q′R′Y | Z = bY + (1+c−b)X | b ≠ 0, b ≠ 1+c, a ≠ 1+c−b, c ≠ 0, and a ≠ ab + (1+c−b)(a−c) |
| RPZ | Y = Z | b ≠ 1, a ≠ 0, c ≠ 0 |
| R′P′Z | Z = aX + (1+c−a)Y | a ≠ 0, a ≠ 1+c, b ≠ 1+c−a, c ≠ 0, and b ≠ ab + (1+c−a)(b−c) |

Pairwise distinctness of the ten points gives finitely many further conditions of the same kind. Every condition has the form f(a, b, c) ≠ 0, where f ∈ ℤ[a, b, c] has a coefficient ±1. So f is nonzero modulo every prime, and generic a, b, c ∈ K satisfy all the conditions in every characteristic. For each pair (point, line) not in the gadget, the table entry was obtained by substituting the point into the line equation. ∎

**Corollary 1.3 (virtual lines).** Let W_1, …, W_k (k ≥ 3) be declared points. Impose D(W_1, W_2, W_3), D(W_2, W_3, W_4), …, D(W_{k−2}, W_{k−1}, W_k). In every faithful realisation all W_i are collinear, since consecutive triples share two distinct points. Conversely, whenever the W_i are distinct and collinear, the gadgets can be added generically by Lemma 1.2. The line through the W_i is not declared and is called a *virtual line*. The cost is two declared lines at each of W_1 and W_k, four at W_2 and W_{k−1}, and six at each interior point (for k = 4, the loads are 2, 4, 4, 2).

## 2. The scheme T_F and its soundness

**Construction.** Start from S_F.
- Keep every ray (3 points) as a declared line.
- Undeclare every line of size ≥ 4: wires, relay lines and multiplication lines. Replace each by a virtual line (Cor. 1.3) on the same points.
- On a multiplication line, order the points (A, U, P, Q, B). The loads are then 2, 4, 6, 4, 2, so the load-6 point is P, which carries only 2 rays.

Degrees in T_F:
- wire points: ≤ 3 + 4 = 7;
- relay points: 2 + 4 = 6;
- A, B: 3 + 2 = 5; U, Q: 2 + 4 = 6; P: 2 + 6 = 8;
- centres: 4;
- gadget points: 3.

**Every declared line of T_F has exactly 3 points and every point lies on ≤ 8 declared lines.**

T_F is a partial linear space (two declared lines share at most one point):
- rays at a centre share only the centre;
- rays of different relays share at most one port point;
- each gadget line contains two new points of its own gadget.

T_F is computable in time polynomial in |S_F|.

**Lemma 2.1 (soundness).** If T_F is faithfully realisable over K, then F has a common zero in K^n.

*Proof.* Take a faithful realisation.
1. By Cor. 1.3, every virtual line is a genuine line containing its (distinct) points. So every port of a wire or multiplication line is an ordered quadruple of distinct collinear points with frame value in K ∖ {0,1}, and every multiplication line forces γ = β·α (BoundedDegreeConcurrenceUniversality, Fact 0.3).
2. Consider a relay from port H on the virtual line h, through the virtual line r, to port G on the virtual line g.
   - Z_1 ∉ h. If Z_1 ∈ h, the ray through Z_1 and H_k would be h for every k, so the four declared rays would coincide.
   - In the same way Z_1 ∉ r.
   - h ≠ r. If h = r, the ray {Z_1, H_k, R_k} would meet the line h in the two distinct points H_k and R_k, although Z_1 ∉ h.

   Hence R_k = (Z_1H_k) ∩ r is the image of H_k under the perspectivity h → r with centre Z_1, and likewise G_k is the image of R_k from Z_2. Frame values are preserved by perspectivities.
3. So the port values satisfy the value program Φ_F, and Lemma 2.1 of BoundedDegreeConcurrenceUniversality gives a zero of F. ∎

**Lemma 2.2 (completeness).** If F has a common zero in K^n, then T_F is faithfully realisable over K.

*Proof.* By BoundedDegreeConcurrenceUniversality, Thm 1, S_F has a faithful realisation. Forget the declarations of the lines of size ≥ 4. Every incidence and non-incidence between the remaining declared objects (points and rays) is unchanged, so this is a faithful realisation of the old part of T_F, in which every virtual line is collinear. Now add the Desargues gadgets one at a time by Lemma 1.2, each generic with respect to everything placed before it. ∎

## 3. The theorems

**Theorem A (rank-3 lines).** For every infinite field K, the following are many-one equivalent by polynomial-time reductions that do not depend on K:
- faithful realisability of line-schemes in which every declared line has exactly 3 points and every point lies on at most 8 lines;
- Th_∃⁰(K), the existential theory of K in the language of rings without parameters.

*Proof.* The upper bound is that a faithful realisation is an existential sentence with integer coefficients (incidences are bilinear equations; distinctness and non-incidence are inequations, removed by Rabinowitsch). For the lower bound, an existential sentence becomes one system F over ℤ (as in BoundedDegreeConcurrenceUniversality, Cor. 2), and then F ↦ T_F by Lemmas 2.1 and 2.2. On reduction size: S_F as written repeats Add |c| times. For binary coefficients, replace this by doubling. With a fresh free offset τ′, the chain τ′ + μ, τ′ + 2μ, (τ′ + 2μ) − τ′ computes 2μ. Add never meets its forbidden cases T = ±R, because every intermediate value is nonconstant in its own offset, and the genericity argument of that package's Lemma 2.2 applies verbatim. ∎

**Theorem B (point-degree three: the wall is at 3).** Dualise T_F. For every infinite field K, faithful realisability of line-schemes with **every point on exactly 3 lines** and every line carrying at most 8 points is many-one equivalent, uniformly and in polynomial time, to Th_∃⁰(K).

Together with the linear-time algorithm for point-degree ≤ 2 (LineSchemeRecognitionDichotomy, 3efa3e5), this gives:

  **Real_{Δ≤2}(K) is decidable in linear time, uniformly in K, while Real_{Δ≤3}(K) ≡ Th_∃⁰(K).**

The least hard point-degree d* equals 3 for every infinite K whose Th_∃⁰ is not decidable in linear time.

*Proof.* Theorem A plus self-duality of faithful realisation. ∎

## 4. Corollaries

1. **ℚ and number fields.** Real_{Δ≤3}(ℚ) is Σ⁰₁-complete, by Bhargava–Burungale (ℤ is Diophantine in ℚ). The same holds over every totally real number field. Over every domain R the problem equals Real_{Δ≤3}(Frac R), by clearing denominators of projective coordinates.
2. **ℝ.** Real_{Δ≤3}(ℝ), and rank-3 linear-hypergraph realisability with full lines, are ∃ℝ-complete. This answers, for realisations by full lines, the bounded-rank question that the ∃ℝ compendium (Schaefer–Cardinal–Miltzow, arXiv 2407.18006, entry CG34, opened) attributes to Dobler–Kobourov–Lenhart–Mchedlidze–Nöllenburg–Symvonis (EuroCG 2024; paper not opened). Their version asks for straight segments that contain no further vertex. That version is weaker, because a vertex may lie on the extension of a segment, and Lemma 2.1 uses distinctness of declared lines, which segments do not provide. **The segment version stays open.**
   *Correction (2026-12-10).* The full-line statement over ℝ with unbounded degree is already Theorem 2 of Dobler–Kobourov–Mondal–Nöllenburg, arXiv 2411.13985 (journal version DMTCS 2026), which also proves the point-degree-3 dual with unbounded line size (Cor. 1) and uses a Pappus forcing gadget (Def. 1, Thm 1). What this corollary adds is rank 3 together with point-degree ≤ 8. The segment version is settled for these instances in RankThreeSegmentRepresentationsAtDegreeEight.
3. **Relative walls.** Every field-by-field statement proved earlier at point-degree ≤ 4 transfers to point-degree ≤ 3. Examples:
   - Real_{≤3}(K) ⊆ Real_{≤3}(L) ⟺ Th_∃⁰(K) ⊆ Th_∃⁰(L);
   - no wall over algebraically closed, real closed and p-adic fields, F_q((t)), or ℚ^tr;
   - characteristic sets.

   These statements are inherited from the earlier relative-wall package, unaudited, and are not re-proved here.
4. **Gödelian configurations at point-degree 3.** For every consistent c.e. theory T ⊇ ZFC there is an explicit scheme C_T, with every point on exactly 3 lines, that is non-realisable over ℚ iff Con(T). Proof: apply Theorem B to a polynomial system that is solvable over ℚ iff T is inconsistent (MRDP for ℤ, then Bhargava–Burungale for ℚ).
5. **Bounded concurrence complexity is not the obstruction.** Earlier work shows that a bounded number τ of points on ≥ 3 lines gives a finite table (Sturmfels-type). Theorem B shows that point-degree exactly 3 with unbounded τ is already universal. So every hard family must have unbounded τ, and that is the only resource it needs.

## 5. What remains open

- **Bidegree (3, 3):** every point on 3 lines and every line with 3 points, i.e. geometric 3-configurations (question of Pisanski, compendium CG-Open15). Desargues forcing trades line size for point degree, and its dual trades point degree for line size. No balanced gadget is known.
- **The segment version over ℝ** (Cor. 2). *Settled for these instances: RankThreeSegmentRepresentationsAtDegreeEight.* Bidegree (3,3) outside connected (n₃) components: BidegreeThreeConfigurationsHaveOneClosingEquation.
- **The least line size at point-degree 3.** We get ≤ 8. The best possible value is unknown; 3 would be the bidegree-(3, 3) question.
