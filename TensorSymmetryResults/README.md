# Tensor symmetry research results

Working proofs for review. These are informal mathematical arguments. No claim of formal verification, independent validation or priority is made.

## Counting

* [Balanced formats](Balanced.md) bounds the first moment of excess stabilizer size, including unbounded tensor order. It uses elementary group orders and the pointwise stabilizer formula.
* [All orders and permutations](AllOrders.md) combines this with the earlier Gram count. A single estimate covers arbitrary side lengths at least two, including permutations of equal factors. It distinguishes uniform tensor sampling from uniform orbit sampling.
* [Matrix subspaces](Spaces.md) allows arbitrary changes of basis inside a random matrix subspace. The conclusion covers dimensions two through codimension two, with or without transposition. The actions on rows and columns remain isometries.

## Geometry

* [Projective schemes](Universal.md) prescribes any finite list of projective schemes by rank inside one linear section of a trace fiber. The proof retains nilpotents and gives exact counts over field extensions.
* [Characteristic two](Fibers.md) classifies geometric orbits via an augmented kernel and calculates the purely inseparable degree between trace and rational invariant fields.
* [Closed orbit families](Closed.md) gives whole fibers of pairwise distinct closed orbits with identical polynomial invariants, in arbitrarily large dimensions. An additional construction realizes affine schemes using fixed Gram equations in linear sections.

## Probability

* [Spectral laws](Spectra.md) gives a conditional Poisson–Dirichlet dichotomy by form type, with doubled parts for alternating forms. It combines the counting estimates with the spectral coupling to compare both sampling laws. This line depends on the specified intermediate counts of [Ganz](https://hexagonmath.org/2612.03146v1) and the [earlier spectral argument](../TensorOrbitCounts/TensorOrbits.md). The geometric and counting proofs above do not assume those spectral estimates.

## Connections to the December portfolio

The prescription questions in entries 6 and 31 lead to the projective construction. The imposed equations concern a linear section, so neither the scheme of lines nor the Hilbert scheme assertions are needed. Entries 3 and 12 motivate distinguishing polynomial invariants, rational invariants and actual orbits. The counting question uses the arbitrary labeled orders of entry 21 and the symmetry perspective of entry 30. Entry 26 motivated the matrix subspace calculation. The distribution and group restrictions in entries 10, 26 and 35 preclude inferring their algorithmic bounds from these arguments. No claim about running time or worst-case classification follows from the asymmetry estimates.
