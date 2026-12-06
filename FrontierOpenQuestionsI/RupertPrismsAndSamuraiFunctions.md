# Rupert prisms, polar duality and samurai functions


## Results

| Rank | Result | Status | Source question | Headline? |
|---|---|---|---|---|
| 1 | **Theorem B.** Exact Nieuwland numbers of all long prisms and of their polar duals. The polar-duality question holds on this family. Long cylinders are not Rupert. | PROVED (family) / PARTIAL for the duality question | Satheeskumar–Benoit, arXiv 2608.14912 §5 | No. It is a family-level confirmation, not a resolution. |
| 2 | **Theorem A.** Samurai functions are complete: nu(P) = min over samurai s of sup s/inf s. P is non-Rupert iff some samurai function is constant on its projections. Hence YES for the Noperthedron; for RID the question is equivalent to RID being non-Rupert. | PROVED | Steininger–Yurkevich, arXiv 2609.10788 §3 (last bullet) | No. It answers the question as literally posed, but by a tautological construction. |
| 3 | Hexagonal circle packing reciprocity obstruction (local-global) | PARKED (plan only) | Shi–Shi–Whitehead–Williams-Tracy–Zhang 2510.21702 §1 | No. It would be a 7th instance of an already-disproved conjecture. |
| 4 | u(5)=6/11 (min over O(5) of max abs entry) | PARKED: the upper bound circulant (2,-6,6,3,6)/11 checks; the lower bound needs case computation | SY 2609.10788 §3 | Off-lane (W4) |
| — | Viterbo Q1–Q3 and Rem 1.7, unknotting Q4.2–4.4, slicing, Kervaire 126, Klartag packing, sofa | KILLED | see LOG | — |

---

## Theorem A (completeness of samurai functions)

**Setting** (as in [SY26] = Steininger–Yurkevich, *The Nieuwland number of the Octahedron*, arXiv:2609.10788, https://arxiv.org/abs/2609.10788).

- For a convex body P in R^3, a projection is pi_M(P) = M·P with M in R^{2x3} and MM^T = I.
- P is **Rupert** if pi_1(P) + tau lies in int pi_2(P) for some pi_1, pi_2 and some translation tau.
- The Nieuwland number is nu(P) = sup{ lambda : pi_1(lambda P) + tau lies in int pi_2(P) }. One always has nu(P) >= 1, and nu(P) > 1 iff P is Rupert.
- A **samurai function** (Def. 7 of [SY26]) is s : Polygons -> R_{>=0} that is
  - invariant under direct isometries,
  - positively 1-homogeneous, and
  - strictly monotone: P contained in int Q implies s(P) < s(Q).
- The containment glyph is lost in the PDF text. It must be interior containment, because the listed examples (diameter, inradius) are not strictly monotone under mere proper inclusion. Proposition 8 of [SY26] uses it in this form.

**Prop. 8 of [SY26]:** if a <= s(pi(P)) <= b for all pi, then nu(P) <= b/a.

**Question ([SY26], §3, last bullet):** "decide whether there exists a samurai function s for which s(pi(P)) = const for the Noperthedron or Rhombicosidodecahedron P for any orthogonal projection (possibly dropping the linearity condition)."

**Theorem A.** Let P be a convex body in R^3.
1. There is a samurai function s_P, positively homogeneous so the linearity condition is kept, with inf_pi s_P(pi P) = 1 and sup_pi s_P(pi P) = nu(P). So Prop. 8 is sharp:
   nu(P) = min over samurai s of ( sup_pi s(pi P) / inf_pi s(pi P) ), and the minimum is attained.
2. P is non-Rupert iff some samurai function is constant on the projections of P. In particular:
   - such a function exists for the Noperthedron, by [SY25, Thm 1];
   - for the Rhombicosidodecahedron, existence is *equivalent* to RID being non-Rupert, which is [SY23, Conj. 2], still open.

**Proof.** Let F be the family of all images g(pi(P)), where pi ranges over projections and g over direct isometries of R^2. Every A in F is a compact convex set with nonempty interior. Every A in F lies in a disc of radius D = diam P around any of its points. For a compact set K in R^2 (a polygon), put

  s_P(K) = sup{ lambda >= 0 : lambda·A + t is contained in K for some A in F and some t in R^2 }.

Taking lambda = 0 shows the set is nonempty. It is bounded because each A has interior and K is bounded.

*Invariance and homogeneity.* F is closed under direct isometries, and mu(lambda A + t) = (mu lambda) A + mu t. So s_P(gK) = s_P(K) and s_P(mu K) = mu s_P(K).

*Strict monotonicity.* Let K be contained in int Q, both compact. Then K + epsilon·B lies in Q for some epsilon > 0, where B is the unit disc.
- If s_P(K) = 0: Q has interior, so it contains a small homothet of some A, and s_P(Q) > 0.
- Otherwise: take lambda in (0, s_P(K)] with lambda A + t contained in K, and fix c in A. Since A - c lies in D·B,
  (lambda + delta)(A - c) + lambda c + t is contained in lambda A + t + delta D B, which is contained in K + delta D B.
  This lies in Q for delta = epsilon/D. Hence s_P(Q) >= lambda + epsilon/D for every such lambda, so s_P(Q) >= s_P(K) + epsilon/D > s_P(K).
- So s_P is a samurai function. It is defined on arbitrary compact sets, so on all polygons, convex or not.

*Values on projections.*
- For A in F, lambda = 1 is admissible, so s_P(A) >= 1.
- Let A, A' be in F. If lambda A' + t lies in A with lambda > 0, then for every lambda' < lambda some translate of lambda' A' lies in int A. Take c in int A'. Then lambda'(A' - c) lies in int(lambda(A' - c)) by convexity and lambda' < lambda.
- Hence sup_{A in F} s_P(A) equals the closed-containment Nieuwland number, which equals nu(P). By Prop. 8 the ratio sup/inf is at least nu(P), so inf = 1. This proves (1).
- For (2): if P is non-Rupert then nu(P) = 1, so s_P is identically 1 on F. Conversely, a constant samurai function gives nu(P) <= 1 by Prop. 8, so P is non-Rupert. ∎

**Reading.** The construction is the gauge of the projection family itself. So it gives no *new* proof that the Noperthedron is non-Rupert. [SY26] hoped a samurai function would give one, and Theorem A shows that hope cannot be met by existence alone. Any useful samurai certificate must come from a restricted, computable class. Theorem A pins the question down exactly: the samurai method loses nothing in principle; all the difficulty lies in finding an explicit certificate.

---

## Theorem B (long prisms and their polars)

**Source question ([SB26] = Satheeskumar–Benoit, *On Nieuwland numbers and polar duality*, arXiv:2608.14912, §5, https://arxiv.org/abs/2608.14912):** "Do all point-symmetric convex polytopes have the same Nieuwland number as their polar dual?" Background: [SB26] and [SY26] proved nu(cube) = nu(octahedron) = 3·sqrt(2)/4.

**Notation.** Q is a convex body in R^2 with diameter diam Q and minimal width w(Q). If Q is centrally symmetric about 0, write R(Q) = max_{x in Q} |x| and r(Q) = min_{|u|=1} h_Q(u). Then diam Q = 2R(Q), w(Q) = 2r(Q), R(Q°) = 1/r(Q) and r(Q°) = 1/R(Q).

**Theorem B.**
1. For every planar convex body Q and every L >= w(Q)/2,
   nu(Q × [-L, L]) <= diam Q / w(Q),
   with equality as soon as L > (diam Q)^2 / (2 w(Q)).
2. If Q is centrally symmetric and L > R(Q)^2 / r(Q), then
   nu(Q × [-L, L]) = nu( (Q × [-L, L])° ) = R(Q)/r(Q),
   where (Q × [-L, L])° = conv( Q° × {0}, ±e_3/L ) is a flat bipyramid. So the polar-duality question has a positive answer on the infinite family of long prisms over symmetric convex polygons, together with their bipyramid polars.
3. Corollaries:
   - Every long prism over a polygon is Rupert, since diam > w for polygons.
   - A right circular cylinder whose height is at least its diameter is **not** Rupert: nu = 1. The same holds for any prism over a planar body of constant width.
   - Long boxes with half-edges a <= b <= c have nu = sqrt(1 + (b/a)^2).

**Proof of (1), upper bound.**
- Suppose lambda·pi_1(P) + tau lies in int pi_2(P), where pi_i(x) = M_i x.
- For a unit vector u in R^2, the width of pi_2(P) in direction u is w_P(M_2^T u). The width of lambda·pi_1(P) is lambda·w_P(M_1^T u). Compact-in-open containment forces strict inequality: lambda·w_P(M_1^T u) < w_P(M_2^T u).
- The row space of M_2 is a plane in R^3, so it contains a horizontal unit vector e. Take u = M_2 e, so M_2^T u = e. Then w_P(e) = w_Q(e) <= diam Q.
- For a unit f = (f_h, f_z): w_P(f) = w_Q(f_h) + 2L|f_z| >= |f_h|·w(Q) + 2L|f_z| >= min(w(Q), 2L) = w(Q).
- Hence lambda < diam Q / w(Q).

**Proof of (1), lower bound.**
- Outer projection: project along a horizontal v orthogonal to a diameter of Q. The image is an open rectangle (-diam Q/2, diam Q/2) × (-L, L).
- Inner projection: project along e_3, then rotate so that a minimal-width direction of Q is horizontal. For lambda < diam Q / w(Q), the set lambda·Q has horizontal extent lambda·w(Q) < diam Q and vertical extent at most lambda·diam Q < 2L.
- So a translate of it lies inside the open rectangle.

**Proof of (2).**
- The prism side is (1), since diam/w = R/r and (diam Q)^2/(2 w(Q)) = R^2/r.
- For the polar D = conv(Q° × {0}, ±h e_3) with h = 1/L, write R' = R(Q°) and r' = r(Q°).
- *Upper bound.* For h <= R', every pair of extreme points of D is at distance at most 2R', so diam D = 2R'. Any projection plane contains a horizontal unit e, so diam(pi_1 D) >= w_D(e) >= w_{Q°}(e) >= 2r'. From lambda·diam(pi_1 D) < diam(pi_2 D) <= 2R' we get lambda < R'/r' = R(Q)/r(Q).
- *Lower bound.* Let u_0 be a horizontal unit vector with h_{Q°}(u_0) = r', and project D along the horizontal vector orthogonal to u_0. By symmetry the image is the rhombus with half-diagonals r' (horizontal) and h (vertical).
- The outer projection is the top view, which is Q° itself. Q° contains ±p with |p| = R' and contains the disc r'B. So it contains the rhombus with half-diagonals R' along p and r' orthogonal to p.
- Two coaxial rhombi: the inner one lies in the open outer one iff each inner half-diagonal is strictly shorter. So lambda·r' < R' and lambda·h < r'. For every lambda < R'/r', this holds once h < r'^2/R' = r(Q)/R(Q)^2, i.e. L > R(Q)^2/r(Q).
- The thresholds on the two sides coincide. ∎

**Why B is not a counterexample, and where one might hide.**
- On this family both nu(P) and nu(P°) reduce to the planar ratio R/r. That ratio is polar-invariant, since R(Q°)/r(Q°) = R(Q)/r(Q).
- The dual pair "long bipyramid over Q" / "thin plate Q° × [-h, h]" is different. Both values tend to R/r, but each falls short by a first-order deficit in h that depends on the corner geometry of Q, respectively Q°: blunt-ended inner rectangles meet pointed diameter endpoints.
- That pair is the natural place to look for a counterexample to the duality question. The exact values need a genuine optimization, not attempted here.

---

## Remarks and no-gos

- **Completeness pattern (Theorem A):** whenever a paper asks "is there a monotone / homogeneous invariant certifying X?", first try the gauge of the defining family. It often gives an equivalence that kills or reframes the question. The same idea applies, for example, to the symplectic-capacity question Q3 of Haim-Kislev–Ostrover: abstract capacities such as min(c_Z, c_vol), or sup{c_Z(Y) : Y in S, Y embeds in X}, are normalized capacities. What blocks a proof that there are infinitely many distinct ones is *computing Gromov widths of non-toric convex domains*, not constructing capacities.
- **Width/diameter samurai bounds:** for any convex body, nu(P) <= diam P / min_pi diam(pi P). For symmetric P the polar exchanges projections and sections: (pi_E P)° = P° ∩ E. This is the mechanism behind every polar-duality coincidence found so far.
- **No-gos:**
  - Unknotting-number follow-ups are saturated (more than 30 papers in 2025–26).
  - Viterbo Q2 is already Theta(n) on the log scale.
  - Local-global reciprocity is now 6 packing types deep, and is proved true in 3D for Soddy and orthoplicial packings.
  - Rupert computational questions need C++ interval search over 5-dimensional boxes.

