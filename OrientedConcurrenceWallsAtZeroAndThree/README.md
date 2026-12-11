# Oriented concurrence walls at zero and three

Status: informal, not independently audited.

## Question

The Desargues Δ = 3 theorem (DesarguesForcingAndTheConcurrenceWallAtThree) says: for every infinite field K, faithful realisability of point–line schemes with every point on 3 lines is equivalent to Th_∃⁰(K), while point-degree ≤ 2 is linear. What is the analogue for an **ordered field** (K, <) and its existential theory Th_∃⁰(K, <)? The natural extra data are orientations of point triples (order types, chirotopes) or betweenness on lines. Is the wall still 3? Does order data let it drop?

## Answer

The wall **splits in two**. Order data move the wall for the *open* part of the theory down to 0 (orientations) or 2 (betweenness). That open part is the same for every ordered field, namely ∃ℝ. The *closed* (equational) part still needs point-degree 3, and there the full Th_∃⁰(K, <) appears.

An **oriented scheme** is a line-scheme together with prescribed signs χ(p, q, r) ∈ {+1, −1} on some ordered triples of points. It is realised faithfully in the affine plane K²: incidences are exact, points and lines are distinct, and the sign of the orientation determinant is the prescribed one. Point-degree counts lines only.

| | Statement | Status |
|---|---|---|
| Lemma 1 | **Open transfer.** A strict existential sentence (only `g > 0` atoms, integer coefficients) holds in one ordered field iff it holds in ℝ. | proved (Tarski transfer + density of ℚ) |
| Thm 1 | **Open wall at 0.** For point-degree ≤ 2, oriented realisability is the *same set of schemes* over every ordered field. It is ∃ℝ-complete, and already at point-degree 0 (no lines at all: simple order types). | proved; hardness is Mnëv–Shor |
| Thm 1′ | **Betweenness variant.** With betweenness data on collinear triples instead of orientations: point-degree ≤ 1 is a purely combinatorial problem, independent of the field (in NP; linear for total-order data). Point-degree 2 is ∃ℝ-complete (simple stretchability). Point-degree ≤ 2 is again the same set over every ordered field. | proved; hardness is Mnëv–Shor |
| Thm 2 | **Closed wall at 3.** For every ordered field (K, <), oriented realisability with every point on ≤ 3 lines (lines ≤ 9 points) is polynomial-time many-one equivalent to Th_∃⁰(K, <), by reductions that do not depend on K. The same holds for schemes whose declared lines all have exactly 3 points (points on ≤ 8 lines). | proved, using the Desargues Δ = 3 construction (unaudited) as input; the steps used are re-checked |
| Cor 1 | Over ℚ (and every ordered field whose ∃-theory differs from that of ℝ): point-degree ≤ 2 oriented realisability is decidable (it equals the ℝ problem); point-degree 3 is Σ⁰₁-complete over ℚ (Bhargava–Burungale). | proved |
| Cor 2 | Over every real closed field, including non-archimedean ones, the wall for Th_∃⁰(K, <) is at 0: simple order types already capture it. | proved |
| Cor 3 | For ordered fields K, L: Real^or_{≤3}(K) ⊆ Real^or_{≤3}(L) ⟺ Th_∃⁰(K,<) ⊆ Th_∃⁰(L,<), whereas Real^or_{≤2}(K) = Real^or_{≤2}(L) always. | proved |

**The gadgets.** Collinearity is forced, as before, by the Desargues gadget. Positivity is forced by an **orientation pin**. Write g > 0 as ∃w (w(1+g) = g ∧ 0 < w < 1). Then let w be the frame value of a port (A, B, U, V) on one wire. One extra point Ω, lying on no line, with χ(Ω,A,V) = χ(Ω,V,U) = χ(Ω,U,B) = +1, forces the affine order A < V < U < B along the wire. That order gives 0 < w < 1. In the point-degree-3 (dual) form, a transversal line cuts the dual pencil in four points of degree 2, and Ω pins those.

**Why Δ ≤ 2 sees only the open part.** At point-degree ≤ 2 the realisation space is freely parametrised: lines are free, degree-2 points are cross products of lines, and degree-1 points are ℓ × μ for a free auxiliary μ. Every remaining condition is strict (distinctness becomes a sum of squares > 0). So realisability is a strict existential sentence, and Lemma 1 applies.

## Relation to the Desargues Δ = 3 theorem

- Thm 2 is the ordered-field analogue of its Theorem B, with the same wall 3 for equational content.
- Thm 1 is new behaviour with no analogue for pure fields. Without orientation data, point-degree ≤ 2 is trivially linear. With it, point-degree ≤ 2 is ∃ℝ-hard but still blind to everything that is not open.
- In one line: **order data lower the wall only for the open fragment, and the open fragment is the same for all ordered fields.**

## Prior art

- Mnëv's universality theorem and Shor's proof: simple order types and simple pseudoline stretchability are ∃ℝ-complete. Cited via the ∃ℝ compendium of Schaefer–Cardinal–Miltzow (arXiv 2407.18006, opened: entries CG1, CG9). Strict ETR is ∃ℝ-complete (Schaefer–Štefankovič, cited there).
- Goodman–Pollack–Sturmfels: simple order types realisable over ℝ have integer realisations (via the compendium). Lemma 1 is the soft, field-general version of this.
- Richter-Gebert's normal forms for oriented-matroid universality.
- The input constructions: BoundedDegreeConcurrenceUniversality (degree 4) and DesarguesForcingAndTheConcurrenceWallAtThree (degree 3), both unaudited. The steps used here are re-checked in Proof.md §0.

## Open questions

1. Is there an ordered field whose order is not existentially definable in the field language, so that Thm 2 is strictly stronger than the unoriented theorem over K? (Over ℚ, Lagrange's four squares define the order, so orientation adds nothing at Δ = 3.)
2. Oriented bidegree (3, 3): oriented geometric 3-configurations.
3. The segment version with orientations.

## Credits

N. Mnëv; P. Shor; J. Richter-Gebert; J. Goodman, R. Pollack, B. Sturmfels; M. Schaefer, J. Cardinal, T. Miltzow; M. Schaefer, D. Štefankovič; A. Tarski; M. Bhargava, A. Burungale; G. Desargues.
