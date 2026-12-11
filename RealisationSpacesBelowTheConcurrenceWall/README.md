# Realisation spaces below the concurrence wall: what fails at degree 2, and what does not

Status: informal, not independently audited.

## Question

At point-degree 3, configurations are universal for decision problems (DesarguesForcingAndTheConcurrenceWallAtThree), for singularities (MurphysLawAtPointDegreeThree), and in the strict matroid model too (ConcurrenceWallForMatroidsAndArrangements). What exactly fails at degree ≤ 2? Are the realisation spaces rational, smooth, contractible? And is Mnëv's *semialgebraic* universality also a degree-3 phenomenon?

## Answer

Below the wall the realisation spaces are as tame as possible **algebraically**: smooth over ℤ, irreducible and rational. That holds in both the faithful and the strict model. Over ℂ they are connected. **Real topology does not see the wall at all.** Already at degree 0 (strict) and at degree 2 (faithful) the real realisation spaces contain unions of connected components that are stably equivalent to an arbitrary primary basic semialgebraic set. The concurrence wall is therefore a wall for unoriented incidence algebra (decision problems, scheme structure, number of complex components). It is not a wall for orientation, where all the real-topological complexity already lives at degree 0.

| | Statement | Status |
|---|---|---|
| Thm A | **Faithful, degree ≤ 2.** R(S) is isomorphic to an open subscheme of a product of copies of P², P²* and P¹-bundles over P²*. So it is smooth over ℤ, with geometrically irreducible rational fibres. Over an infinite field it is nonempty iff no two points lie on the same two lines. Every point is smooth: only the trivial singularity type occurs. | proved |
| Thm B | **Strict (matroid), degree ≤ 2.** Every simple rank-3 matroid in which every element lies on ≤ 2 lines is realisable over every infinite field. Its realisation scheme is open dense in a product of P²*'s, P¹-bundles and P²'s, so it is smooth, irreducible and rational. Its thin Schubert cell is smooth, irreducible and unirational. | proved |
| Thm C | **Real topology is universal below the wall.** For every primary basic semialgebraic set V defined over ℤ there is an n such that a union of connected components of the normalised space of n points in ℝ² with no three collinear (strict, every element of degree 0) is stably equivalent to V. Dually, the same holds for the faithful realisation space of the complete scheme K_n (n lines, all pairwise intersections declared, every point of degree 2). | proved modulo Mnëv's universality theorem for planar order types in general position (cited by name) |
| Thm D | **Complement topology.** For a line arrangement in which every line passes through ≤ 2 points of multiplicity ≥ 3, the complex moduli space is irreducible, so the diffeomorphism type of the complement (hence π₁ and the Milnor fibre) is determined by the intersection lattice. At exactly 3 the moduli space can have any number of Galois-conjugate components (ConcurrenceWallForMatroidsAndArrangements, Cor S.2) and any singularity type. | irreducibility: proved here, and it also follows from Nazir–Yoshinaga's Lemma 3.2 iterated (excerpt read); topology: Randell's lattice-isotopy theorem, cited by name |

## The wall in one table

| invariant | degree ≤ 2 | degree 3 |
|---|---|---|
| decision (faithful), any infinite K | linear time | ≡ Th_∃⁰(K) |
| decision (strict matroid) | always realisable | ≡ Th_∃⁰(K) |
| scheme structure | smooth, irreducible, rational over ℤ | Murphy's law (every singularity type) |
| complex components | one | any number, Galois-conjugate |
| complement topology | determined by the lattice | moduli disconnected; lattice-determinacy open |
| real topology (strict degree 0 / faithful degree 2) | **already Mnëv-universal** | universal |
| oriented decision (order types, simple stretchability) | **already ∃ℝ-complete** (Mnëv, Shor) | ∃ℝ-complete |

So the right reading of "the wall is at 3" is that the first point-degree at which *unoriented incidence* creates a field is 3. Orientation creates the reals at degree 0.

## Known results recovered

- LineSchemeRecognitionDichotomy (linear-time recognition at degree ≤ 2) is the nonemptiness half of Thm A.
- Nazir–Yoshinaga (arXiv 1009.0202, Lemma 3.2, read from an excerpt): adding a line through ≤ 2 multiple points preserves irreducibility of the complex realisation space. Iterated, this gives the complex irreducibility in Thm D. Thm A/B adds the scheme structure over ℤ (smooth, rational, every characteristic). The class is the "reductive" condition of arXiv 2208.12293 (excerpt read), applied to every line.
- Mnëv's universality theorem for uniform (simple) order types; Shor's ∃ℝ-completeness of simple stretchability; Panina's remark that generic arrangements are universal. These are the inputs of Thm C.

## New corollaries

1. The degree threshold is invisible to real topology but visible to complex topology. Over ℂ, below the wall, there is one component; at the wall, arbitrarily many.
2. Murphy's law cannot be obtained at degree ≤ 2 by any other construction: every point of every such realisation space is smooth.

## Open questions

1. Order types with every point on **exactly** 3 lines: are their realisation spaces Mnëv-universal? (Expected yes; the difficulty is to make the degree-raising decorations stable projections.)
2. Is the complement topology of exact-degree-3 arrangements determined by the lattice? (Rybnikov's counterexample is built from MacLane-type pieces; whether it can be placed in the exact-degree-3 class is not checked.)
3. Finite fields: the least q over which a degree-≤ 2 matroid is realisable, as a function of its size.

## Credits

N. Mnëv; P. Shor; J. Richter-Gebert; G. Panina; S. Nazir and M. Yoshinaga; R. Randell; G. Rybnikov; our packages LineSchemeRecognitionDichotomy, DesarguesForcingAndTheConcurrenceWallAtThree, MurphysLawAtPointDegreeThree, ConcurrenceWallForMatroidsAndArrangements.
