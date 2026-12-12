# Negative corner entries of two zero-one matrices and rank gaps on tensor orbits

For each computably enumerable set of positive integers, a pair of generators realizes exactly its negatives among the negative upper right entries of group elements. Includes a guide to six collections.

- [The negative corner entries of two fixed zero-one matrices](Branches.md)
- [Sharp order of the loss in entropy winding capacity](Entropy.md)
- [Rank-one decoding in any associative algebra with identity](Arithmetic.md)
- [An undecidable tensor rank gap along two fixed unipotent generators](Geometry.md)

## How the methods moved between problems

The starting points are the [Euclidean](https://github.com/openai/math/blob/main/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/README.md) and [arithmetic](https://github.com/openai/math/blob/main/preprints/Arithmetic-tensor-geometry-December-11-2026/README.md) tensor manuscripts and the [proof outline for Schanuel](https://github.com/openai/math/blob/main/preprints/Schanuels-conjecture-December-11-2026/build/main.tex). The numerical value of the matrix multiplication exponent is never a premise.

| Starting idea | What survives in the transfer | Result |
|---|---|---|
| Costs under independent linear maps | A weighted partial permutation acts on a pair of slots. Grouping actual basis rows controls the number of such operations. | [Row histogram bound](../TensorMethodsApplications/Geometry.md) and [recursive label bound](../TensorMethodsExtensions/Geometry.md) |
| Euclidean geometry of independent indices | Fuse two pairs of indices at a time for the upper bound and assign orthogonal directions for the lower bound. | [Multi-pair exponent and succinct threshold](../TensorMethodsIntegerOrbits/Geometry.md), conditional on the crossing and price results |
| Simultaneous approximation at different places | A single determinant has a real upper bound and prime-power divisibility lower bounds. Its residual ambiguity is a shortest-vector problem. | [Sharp radius](../TensorMethodsBranches/Arithmetic.md), [Pell formula](../TensorMethodsRefinements/Arithmetic.md), [counting](../TensorMethodsApplications/Arithmetic.md) |
| Compare several tests on one object | A commutator removes every possible multiplication map simultaneously, constraining the image and row spaces of the unknown error. | [Local lists](../TensorMethodsExtensions/Arithmetic.md), [quotients](../TensorMethodsIntegerOrbits/Arithmetic.md), [general decoder](Arithmetic.md) |
| Path integrals, residues and monodromy | Loop increments expose the independent logarithms of rational probabilities. At rational specializations, prime valuations play the role of residues. | [Sparse source](../TensorMethodsBranches/Entropy.md), [rational values](../TensorMethodsRefinements/Entropy.md), [short certificates](../TensorMethodsApplications/Entropy.md) |
| From a symmetry group to constraints on relations | Integer increments retain divisibility information lost by taking a complex span. The attainable lattice is computed by Smith normal form. | [Balanced marginals](../TensorMethodsExtensions/Entropy.md), [integer criterion](../TensorMethodsIntegerOrbits/Entropy.md), [capacity](Entropy.md) |
| Orders of vanishing and Taylor coefficients | High contact separates bilinear equations into distinct Taylor slots. Restricting the loops instead restricts integer variables to binary ones. | [Fixed germ](../TensorMethodsBranches/Branches.md) and [convex loops](../TensorMethodsRefinements/Branches.md) |
| Recover a direction from a first nonzero term | In an ordered word algebra, the first nonzero coefficient retains integral information. Commutators isolate the required directions. | [Two generators](../TensorMethodsIntegerOrbits/Branches.md), [one corner](Branches.md) and [tensor rank gaps](Geometry.md) |

The [scalar disk test](../TensorMethodsApplications/Branches.md) and the [two-pole theorem](../TensorMethodsExtensions/Branches.md) show where finite observation precision still suffices. These analytic and group constructions use classical integer Diophantine representation. The bilinear interface is related to [Ganz's theorem on Manin's conjecture](https://hexagonmath.org/pdf/2612.00484v2), but the fixed integer constructions give their own encodings. The transfers involving commutators and Taylor coefficients are analogies with direct proofs. They do not require an extension of the general adelic comparison or period theorem.


These are informal mathematical proofs. The individual notes identify external inputs and distinguish unconditional results from consequences of preprints. No claim of priority is intended.

[First collection](../TensorMethodsBranches/README.md)
