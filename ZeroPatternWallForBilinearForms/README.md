# The zero-pattern wall for bilinear forms

Status: informal, not independently audited.

## Question

Several "decidable versus universal" thresholds in this collection are thresholds for bilinear interfaces:
- the concurrence wall for point–line incidences;
- rank 2 versus rank 3 for one-term systems of an integral bilinear form;
- symplectic rank 2 versus 4 for prescribed commutators (H₃ versus H₅).

Is there one invariant and one theorem behind them? For *valued* systems over ℤ this is out of reach. There the decidable side is arithmetic (virtually free groups, the unit group of the ring), and several ring cells are open. This package proves the theorem for the **homogeneous shadow** of the interface: exact zero patterns. Zero patterns are scale-invariant, so units drop out and the wall becomes purely dimensional.

## Main theorem

A *zero pattern* for a nondegenerate bilinear form B of rank r is a bipartite graph. A realisation consists of nonzero vectors u_i and v_j, pairwise nonproportional on each side, with B(u_i, v_j) = 0 exactly along the edges. Let d bound the row degrees.

**Theorem (zero-pattern wall).** Over every infinite field K:

| | d ≤ r − 2 | d = 2 (only r = 3) | d ≥ d*(r) = max(3, r − 1) |
|---|---|---|---|
| r ≤ 2 | linear-time, combinatorial | — | linear-time, combinatorial |
| r = 3 | always realisable | linear-time (partial linear space) | **≡ Th_∃⁰(K)** |
| r ≥ 4 | always realisable | — | **≡ Th_∃⁰(K)** |

The reductions are polynomial-time and the same for every K. Over every domain R the answer equals the answer over Frac R. So the problem is Σ⁰₁-complete over ℤ and ℚ for r ≥ 3 and d ≥ d*(r), and ∃ℝ-complete over ℝ.

| | Statement | Status |
|---|---|---|
| Lemma 0.1 | The problem does not depend on B, only on r. It equals point–hyperplane realisability in P^{r−1}. | proved |
| Thm 1 | Point-degree ≤ n − 1 in P^n: always realisable. | proved |
| Thm 3 | **P³: points on exactly 3 planes are universal.** Two planes through a line force collinearity, so the planar Desargues scheme lifts. | proved |
| Thm 4 | P^n, n ≥ 3: point-degree n is universal (cutting hyperplanes plus witness points). | proved |
| Thm 5 | Rank ≤ 2: combinatorial at every degree. | proved |
| Thm 8 | **Commuting graphs.** Recognising which graphs are commuting graphs of finite subsets of H₃(R) takes linear time. For H_{2m+1}(R), m ≥ 2, it is ≡ Th_∃⁰(Frac R). For H₅(ℤ) it is Σ⁰₁-complete. | proved (ℤ via Bhargava–Burungale) |
| Thm 9 | **Faithful orthogonality graphs** in ℝ³ are ∃ℝ-complete, and in ℚ³ Σ⁰₁-complete. This already holds for bipartite design graphs with one side of degree 3 and the other ≤ 8. | proved |
| Prop 10 | Scale invariance: the zero-pattern problem over R is the problem over Frac R. Units never enter. | proved |

## Which results become corollaries

| Result | What the theorem gives |
|---|---|
| Concurrence wall, Hexagon 00860 + EXT (Δ ≤ 2 linear, Δ ≤ 4 universal, 3 open) | the case r = 3: **d* = 3 exactly** (via the companion package DesarguesForcingAndTheConcurrenceWallAtThree) |
| Rank law for integral bilinear forms (one-term values: rank ≤ 2 decidable, ≥ 3 universal) | its exact zero-pattern analogue: rank ≤ 2 decidable, rank ≥ 3 universal, over ℤ and every field. This is an analogue, not the theorem itself (see below). |
| One-commutator systems (H₃(ℤ) decidable, H₅(ℤ) universal; symplectic 2 vs 4) | its commuting-graph analogue: H₃ linear-time, H₅(ℤ) Σ⁰₁-complete. Again an analogue. |

**New corollaries.**
1. In P^n the wall sits at point-degree n for n ≥ 3, and at 3 for n = 2. In particular, in space, points on 3 planes are already universal.
2. Commuting-graph recognition in H₅(ℤ) is undecidable.
3. Faithful orthogonality graphs in ℝ³ are ∃ℝ-complete.

None of the antecedents gives these.

**What does not follow.** The valued theorems themselves (prescribed nonzero values) are not consequences. Over ℚ, valued rank 2 is universal (via units) while zero-pattern rank 2 is trivial. Over ℤ, valued rank 2 is decidable for arithmetic reasons. Nor does this package say anything about Manin 7.2, fixed-object universality or few-unknown systems. **A single law covering valued and homogeneous interfaces was not obtained.** The honest structural statement is the dichotomy of Prop 10: homogeneous interfaces have a dimensional wall, and valued interfaces have an arithmetic wall controlled by units.

## Prior art

- Mnëv–Sturmfels universality, and von Staudt arithmetic. Both need unbounded degrees.
- The ∃ℝ compendium (Schaefer–Cardinal–Miltzow, arXiv 2407.18006, opened) lists:
  - CG-Open16 as open: representing graphs by distinct orthogonal vectors in ℝ³ with *no* condition on non-adjacent pairs. That is a different, non-faithful problem, and it is not settled here.
  - CG34: linear-hypergraph realisability.
- Lovász–Saks–Schrijver general-position orthogonal representations (by name). Commuting graphs of groups are studied widely. We found no statement on the decidability of recognising commuting graphs of finite subsets of Heisenberg groups.

## Open

1. Bounded degree on both sides (the planar case is bidegree (3, 3)).
2. Valued one-term systems with a row-degree bound over fields.
3. The non-faithful orthogonality problem CG-Open16.

## Credits

N. Mnëv; B. Sturmfels; G. Desargues; M. Bhargava and A. Burungale; M. Schaefer, J. Cardinal, T. Miltzow; L. Lovász, M. Saks, A. Schrijver.
