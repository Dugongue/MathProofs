# Continuous sections avoiding a curve in P¹ × P¹

**Status: written proof, not independently audited.** See [Proof.md](Proof.md).

## Question

A reduced curve D ⊂ P¹ × P¹ over Q̄ with no vertical component defines a family of punctured spheres V = P¹ × P¹ ∖ D → P¹. Does it have a continuous section, that is, a continuous map s: P¹ → P¹ with s(t) ∉ D_t for all t? This is the genus-0 case of the open question on continuous sections of algebraic curve families over P¹ with three or more atypical values and infinite monodromy.

## Results

Write [D] = mB + eA, where m is the number of points in a general fibre and e is the degree of the projection of D to the second factor.

| # | Statement | Status |
|---|---|---|
| 1 | A continuous section exists only if m divides e. Every section then has degree −e/m, so none is holomorphic when e > 0. The same holds in Hirzebruch surfaces. | Proved |
| 2 | If D contains a horizontal line, a section exists iff D is a union of horizontal lines. | Proved |
| 3 | Legendre family P¹ ∖ {0, 1, ∞, t}: three atypical values, infinite monodromy, no continuous section. | Proved |
| 4 | If D is the union of the graphs of rotations R_i ∈ PSU(2), none of them a half-turn, then the antipodal map y ↦ −1/ȳ is a continuous (real-algebraic) section, and there is no holomorphic one. | Proved |
| 5 | Explicit instance (identity and three quarter-turns): four punctures, at least four atypical values, infinite monodromy, a continuous section but no holomorphic one. | Proved |
| — | Decidability for curves in P¹ × P¹ with m = 4, 4 \| e | Open |

## Takeaways

Over P¹ with three or more degenerations and infinite monodromy, both answers occur in genus 0. The negative cases here are decided by homology. The positive ones need non-holomorphic sections, here antiholomorphic ones. This parallels nodal Weierstrass elliptic surfaces, whose sections disjoint from the zero section are non-holomorphic when the Mordell–Weil group is trivial. The general decidability question stays open. Its first unsettled genus-0 case is m = 4, 4 | e, no horizontal component.

## Open questions

1. With m = 4 and 4 | e, do m | e and the vanishing of the meridian (point-pushing) obstruction suffice?
2. Is section existence decidable for curves in P¹ × P¹?
3. If a section exists, is there always a real-algebraic one?

## Credits

J. Birman (Birman exact sequence); R. İ. Baykur and N. Hamada (point-pushing obstruction); J. A. Hillman and R. Pedrotti (local criterion at nodes). Earlier packages in this series: `SectionsOfCurveFamiliesWithInfiniteMonodromy`, `SectionsOverTheSphereWithTwoDegenerations`, `SecondSectionsOfNodalEllipticSurfaces`, `SectionsThroughCuspidalFibres`.
