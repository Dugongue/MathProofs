# Geometric phase diagrams for arithmetic constraints

What changes if one sees only the order of polynomial measurements, quantifies entire vectors, or works modulo a fixed integer? The three observation rules lead to different thresholds.

| Experiment | Deciding invariant | Transition |
|---|---|---|
| Compare positive homogeneous polynomial values on affine inputs | Singleton flattening rank of the symmetric coefficient tensor | Rank one gives Presburger arithmetic. Higher rank defines squaring with two comparisons. |
| Compare section counts of individual very ample products on a fixed smooth complex projective variety | Numerical rank of the allowed bundles | One direction is decidable. Two independent directions give arithmetic even in arbitrarily thin cones. |
| Quantify whole vectors with individual pairing tests | Rational matrix rank | Ranks through two are decidable for every prefix. Rank three gives the arithmetic hierarchy. |
| Wire integer quasipolynomial graphs by affine equations | Second differences on the full and period lattices | P, NP-complete or computably enumerable complete for existential systems |
| Reduce wired integer polynomials modulo $m$ | Second-difference gcd $g$ and the test $m\mid g$ | Linear strategy test or the polynomial hierarchy and PSPACE |

### Where to start

1. [Two comparisons and a general curvature criterion](Sections.md) gives the section-count proof and then the general homogeneous theorem. The key is a quadratic displacement of an equality boundary. Integer spacing converts a bounded approximation into an exact square.
2. [Games on whole vectors](Games.md) proves the rank threshold. A pair of primitive directions records a natural number independently of a frame chosen later in the game.
3. [Residue slices](Defects.md) separates finite choices from genuine arithmetic and gives equations for the locus of easy directions.
4. [Modular phases](Finite.md) computes all exceptional moduli at once. The same cubic is linear modulo 6, supports quantified Boolean computation modulo 7 and encodes integer arithmetic over the integers.

### Relation to Manin's Conjecture 7.2

[Ganz's theorem](https://hexagonmath.org/pdf/2612.00484v2#page=2) establishes enumerable completeness for every nonzero integral bilinear map when rows can combine values. In the whole-vector game each test sees a single scalar pairing. The rank threshold measures the effect of removing combinations even while allowing arbitrary quantifier alternation. In the polynomial comparisons the outputs can only be ordered, while the inputs admit affine substitutions. The observation rule is part of each theorem.

Completeness uses computable many-one reductions for arithmetical levels and polynomial-time reductions for finite complexity classes. Hierarchy statements use a fixed number of alternating blocks ending existentially with unrestricted block lengths. Hardness classifications do not assume separations of finite complexity classes.

**Status.** Informal proofs for review. Lean checked only the integer equivalence of the two raw polynomial inequalities in the split surface example. No independent peer review or priority claim is implied.