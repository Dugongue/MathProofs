# Rational-point closures on rigid sections and related results

The central construction separates two isomorphism questions. In one Lefschetz pencil, two smooth rational members are isomorphic precisely when their parameters agree. For the Zariski closures of their rational points, isomorphism can encode every computably enumerable equivalence relation. This conclusion depends on the proposed Vojta height bound. All arguments in this collection are informal and have not been independently formalized or peer reviewed.

## Linear sections and isomorphism

1. [Prescribing points on linear sections](Sections.md) starts with an arbitrary projective morphism to projective space. One smooth hypersurface with a linear projection retains exactly the specified points over every field of bounded degree over a rational function field, including the number fields in the range. It also separates the geometric isomorphism classes of all smooth members. The exclusion of extra points uses the Vojta height bound.
2. [The Hilbert property](Hilbert.md) strengthens the geometric family underlying the isomorphism construction. One common dense open has the Hilbert property over every finitely generated extension of the rationals. The proof uses classical results and the included companion arguments, with no conjectural arithmetic input.
3. [Universal isomorphism on rational-point closures](Transfer.md) combines the first two results. The closures are simply connected and birational to one fixed product of K3 surfaces. They have isomorphic rational Chow motives and the same point counts at all good primes of a common model. Their ordinary isomorphism relation is universal.
4. [Independent variation of the first new closed point](Independent.md) uses a second parameter to vary the first field where points outside the rational closure appear. A nonthin set supplies mutually independent alternating-group extensions. This uses the height input and weak Bombieri–Lang for surfaces.
5. [Independent solubility predicates](Spectra.md) allows separate computably enumerable sets over finitely many specified fields in a degree range while excluding all other fields in the range. It uses the height bound and integer definability over number fields.

## Specializations, logic and tensors

6. [Independent specializations along whole elliptic orbits](Geometry.md) strengthens the earlier construction of elliptic curves of rational rank at least 18. For a regular perfect Galois group it gives joint independence in every arity over the compositum of a chosen number field and the maximal solvable extension of the rationals, assuming weak Bombieri–Lang for surfaces. For a general group the arity is fixed in advance, with the corresponding dimension bound in the hypothesis.
7. [Algebraic roots along semiabelian orbits](Logic.md) treats quantification over actual choices of algebraic roots, with simultaneous Galois tests and infinite-sequence quantifiers. The decision algorithm assumes effective non-density for integral points of log general type. Allowing the field values of one genuine nonsimple recurrence already gives undecidability, unconditionally.
8. [Tensor networks on a fixed graph](Tensors.md) gives a graph of maximum degree four for any number of sites, and three for a power of two. The simultaneous upper bounds on bond dimensions are unconditional. The lower bound for cuts with many nonproduct gates assumes Euclidean prices.

## Earlier arguments included for verification

The isomorphism application uses substantial earlier work. Five companion texts are included to give the geometric and group-theoretic proofs in full. They are not additional discoveries in this collection.

* [Two prescribed conics on a K3 surface](OrbitLattice.md) and [encoding by blowups](OrbitSurfaces.md)
* [Group operations](OrbitGroups.md) and [ordinary projective isomorphism](Ordinary.md)
* [A simply connected family over the projective line](SimplyConnected.md)

## External preprint inputs

The precise versions of the OpenAI manuscripts used here are [Vojta’s conjecture and strong Bombieri–Lang](https://raw.githubusercontent.com/openai/math/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf), Theorems A and B, [Euclidean geometry in the asymptotic spectrum of tensors](https://raw.githubusercontent.com/openai/math/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/paper.pdf), Euclidean prices, and [rank equality over the rationals](https://raw.githubusercontent.com/openai/math/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/paper.pdf), Theorem 1.1 for the separate analytic-rank consequence. The [Tate manuscript](https://raw.githubusercontent.com/openai/math/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Tate-conjecture-for-divisors-in-positive-characteristic-December-19-2026/paper.pdf), §2, supplies the rectangle method used in the network estimates. The separate solubility application cites [Jaswal and Ryan](https://hexagonmath.org/pdf/2612.01489v1) and its number-field abc input. The papers specify where each hypothesis enters.
