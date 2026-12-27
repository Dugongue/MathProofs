# Frobenius marking and exact tensor comparison

Nine research notes over $\mathbb F_3$. The unrestricted reduction of three-slot special-linear tensor isomorphism to ordinary tensor isomorphism remains open. The main advances are a universal degree bound on enlarged data and a deterministic algorithm for exact comparison in matrix algebras with an arbitrary radical and controlled simple factors.

## Why determinant recovery suffices

For a nonempty comparison the three determinant signs, written as bits with zero for $+1$, form an affine space $v+S$ over $\mathbb F_2$. Here $S$ is the image of the source automorphisms. An all-special-linear comparison exists exactly when zero belongs to this affine space. Reversal tests determine which linear forms annihilate $S$. On each such form the comparison sign is fixed. If all source automorphisms are identities, a positive ordinary comparison determines a unique map and the remaining task is to read its sign.

We use named diagrams of pins, linear maps and bilinear maps. An ordinary tensor fits by dualizing two slots. Over the ternary field the sign of the dual action is unchanged. Independent three-slot tensors on nonzero spaces always have a scalar kernel, so literal rigidity refers to diagrams. Whenever ordinary decisions are used, the named constraints can be packed into ordinary TI as explained in [the adaptive comparison proof](twenty-flags.md).

## Degree and evaluation

* [Frobenius marking](twenty-frobenius.md) preserves every rational comparison and gives a polynomial-degree separating equation for **every fixed sign** on the enlarged data. In the rigid case the same formula gives all entries of the unique comparison. The formula calls for an extraction in a polynomial quotient with $3^a$ basis monomials for $a$ matrix entries. Efficient evaluation is unresolved.
* [A rigid obstruction](twenty-obstruction.md) shows why the extra data matter. On the original presentation a single growing even-dimensional vertex has exponential geometric separating degree. Low-degree comparison equations admit every permutation on its sum-zero representation, hence both signs and a full matrix factor. Reading the individual multiplication tables still recovers the unique map.
* [Quadratic characters of circuit values](twenty-geometry.md) recovers every detectable square-class relation for a supplied list of short circuits, even with exponential formal degrees. A randomized construction finds all signs covered by the stated open-orbit tests on expressions built from bounded tensor operations.
* [Gate compression](twenty-algebra.md) replaces degree by intermediate matrix ranks for circuits on comparison entries. It handles the earlier sparse parity example with constant rank. Polynomial intermediate ranks and a sufficiently small final rank are conditions on the method.

## Exact counting, moments and search

* [Field multipliers](twenty-arithmetic.md) solves coupled field equations across arbitrarily many different extension degrees. It also constructs a scalar family exhibiting both earlier degree barriers.
* [Arbitrary radicals](twenty-radical.md) handles every algebra with commutative semisimple quotient. The proof normalizes all unipotent layers without choosing a field solution. It gives a direct algorithm for comparison in a specified coset of $1+J$ for any nilpotent matrix algebra $J$.
* [Mixed field and matrix factors](twenty-mixed.md) handles arbitrary fields together with any number of noncommutative simple factors whose individual unit groups have polynomial size. It counts comparisons with prescribed determinant products and recovers a unique witness in deterministic polynomial time without an oracle.
* [Exact spans](twenty-exact.md) gives all polynomial identities through any fixed degree, including on nonunique fibers. A separate extension treats circuits under a bound on the ranks of their representations on actual comparisons.
* [Adaptive comparison](twenty-flags.md) uses ordinary TI to extend counting and exact moments to short lists of feasible refinements, including the case of polynomial-size natural spaces in the noncommutative factors. The proof filters moments by arbitrarily many sign bits without enumerating their joint image.

The algebra results apply inside an available reference coset containing the desired comparisons. The linear part of the input and the bounded-degree comparison equations give two sources of such cosets. The rigid obstruction rules out a uniform small-factor guarantee for the latter in the original variables. No argument here guarantees a useful refinement, an efficiently evaluable separating equation or a successful circuit construction for every input.
