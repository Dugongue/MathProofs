# Continuous sections of curve families with infinite monodromy

**Status: written proof, not independently audited.** Partial result: the decision problem stays open; this folder
narrows it and places it next to two 2026 papers on sections of Lefschetz fibrations.

Question: given an algebraic family f : V → S of curves over a projective curve, does it have a continuous section?
The folder `SectionsWithFiniteMonodromyOverCurves` decided this when the monodromy on the fibre's fundamental group is
finite. Here the monodromy is infinite.

## Results

| statement | status |
|---|---|
| Remark 0: over an affine base the problem is purely local (no global relation), so only projective bases matter | PROVED |
| Prop 1: every local monodromy of an algebraic family has Teichmüller translation length 0, hence is periodic or reducible, never pseudo-Anosov (Royden + Bers) | PROVED (written; classical in spirit) |
| Cor 1.1: convex cocompact monodromy over P¹ forces every local monodromy to be periodic; families with a Lefschetz node, or any infinite-order local monodromy, never have convex cocompact monodromy | PROVED |
| Prop 2 (orbifold Liouville): if the base orbifold, with cone order = order of the local monodromy, has χ^orb ≥ 0, the monodromy is finite. Infinite monodromy forces a hyperbolic base orbifold | PROVED (written) |
| Thm 3: a meridian obstruction μ, central in a finitely presented group G_κ computed from the local tube data; a continuous section forces μ = 1. For nodal families it is the point-pushing obstruction of Baykur–Hamada; here it is extended to continuous sections, arbitrary degenerations and punctured fibres | PROVED (written) |
| Prop 4: a two-sided semi-algorithm, correct when it halts, halting except on instances where μ is trivial in every finite quotient but no section exists | PROVED (written) |
| Sufficiency of μ = 1; decidability for convex cocompact monodromy | OPEN |

## Context in the literature

- R. İ. Baykur and N. Hamada (arXiv 2610.01776) show that not every symplectic Lefschetz fibration over S² has a
  smooth section, using a central point-pushing obstruction in π₁ of the complement of a fibre whose abelianisation
  vanishes in their examples. Their argument also rules out continuous sections (Remark 3.1 here).
- J. A. Hillman and R. Pedrotti (arXiv 2604.10943, Thm 3.19) give an exact twisted-conjugacy criterion for a boundary
  loop to extend to a continuous (any twist exponents) or smooth (exponents 0 or 1) section over a disc. In the nodal
  case it is the one-equation reduction of the earlier folder. Neither paper addresses decidability.

## Open questions

1. Is μ = 1 sufficient for a continuous section, at least for nodal algebraic families over P¹?
2. Decide the section equation when every local monodromy is periodic and the monodromy group is convex cocompact.
   Farb–Mosher hyperbolicity and Mj–Rafi quasiconvexity are available; the conjugators are constrained to the
   fibre group, which is not quasi-isometrically embedded.
3. Fibre types (0,4) and (1,1): for (1,1) the question is whether a Weierstrass elliptic surface over P¹ has a
   continuous section disjoint from the zero section.
4. Does some algebraic family over P¹ have μ ≠ 1 with vanishing homological obstruction?

## Credits

R. İ. Baykur and N. Hamada (point-pushing obstruction); J. A. Hillman and R. Pedrotti (section criterion over the
disc); H. Royden, C. Earle, I. Kra, F. Gardiner (Kobayashi = Teichmüller metric); L. Bers (classification by
translation length); Y. Imayoshi, C. Earle and P. Sipe, H. Shiga and H. Tanigawa (monodromy of families over the
punctured disc); B. Farb and L. Mosher (convex cocompact subgroups); M. Mj and K. Rafi (quasiconvexity in surface
group extensions); F. Dahmani and V. Guirardel (equations in hyperbolic groups); W. Thurston and P. Scott (orbifolds).
Earlier folders: `SectionsWithFiniteMonodromyOverCurves`, `SectionsOverTheSphereWithTwoDegenerations`,
`SectionsOverTheSphereWithOneDegeneration`, `ContinuousSectionsOverCurves`.

Full proofs: [Proof.md](Proof.md).
