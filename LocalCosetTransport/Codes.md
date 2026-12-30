# Canonical code recognition through a large permutation kernel

Use row spaces over a fixed finite field $F$, represented by their unique reduced row echelon matrices. Consider either coordinate permutations or monomial equivalence, meaning permutations together with independent nonzero coordinate scalings. There are no field automorphisms in the action.

## Theorem 1

For each of these two actions the following are equivalent.

* A UP language meets every graph isomorphism class in exactly one labeled graph.
* On the invariant family specified below there is a UP recognition predicate accepting exactly one code per orbit.

Thus even a deterministic polynomial test recognizing one code per orbit on that family would imply GI in UP and coUP. The predicate need not select a unique group element. The permutation part of the kernel may have order $(n!)^n$.

### The family and its groups

Use connected simple graphs $X$ on $n\ge 2$ vertices. Form the row space of the matrix with $n$ copies of each $e_i$ and one $e_i+e_j$ per edge. Take the union of the full code orbits. Arbitrary graph comparisons can be made connected with a group-preserving construction. Add a universal root to the old vertices and attach a private path longer than the old order to the root. For old order at least two the root has unique maximum degree, and after deleting it the path is the unique largest component. Handle smaller orders separately.

Every matrix has rank $n$. An equivalence between two standard codes corresponds to a column operation of the specified kind and an invertible row map, uniquely determined by the column operation. Inspect the projective lines of columns. The lines of multiplicity $n$ are exactly the vertex axes, so the row map is monomial and its permutation preserves edge supports. In the permutation problem the vertex columns force all row scalars to equal one. In the monomial problem the two endpoint coefficients on each edge must be equal, forcing one common row scalar by connectivity. Consequently the permutation stabilizer consists exactly of lifts of graph automorphisms together with arbitrary independent permutations of the identical columns. The monomial stabilizer additionally has the common scalar factor. Conversely every listed operation preserves the code. This proves the orbit equivalence and gives generators for the full code stabilizer from generators for the graph group.

### From codes to graphs

With the full source graph group supplied, guess the recognized code, its unique certificate and a coordinate map to it. For the permutation action check the lexicographically least map in the coset of the known source stabilizer by successive point orbits. For the monomial action first minimize the underlying permutation by the same method. Among maps with that permutation only a common scalar remains. Require the multiplier at the first source coordinate to equal one. Existence and uniqueness follow from the stabilizer description. Equality of row spaces after the proposed map is directly checked. Use unique encodings throughout.

An accepted target can be in an arbitrary coordinate order. There is no need for an independent test that it belongs to the promise since the map proves this. The two unambiguous computations decide each comparison with the graph groups supplied. By the [two-pin construction and final comparison](../CanonicalSeedOrbits/README.md) one can now recover each graph group unambiguously, and then obtain the unique accepted code on the connected encoding of the original graph.

To turn that code into a canonical graph, order its repeated projective lines deterministically using normalized vectors from its reduced row echelon matrix. Expand the remaining columns in that ordered basis. The two-element supports recover the edges. Delete the distinguished root and path and renumber the surviving vertices in the recovered order. The result is an isomorphic graph determined by the orbit alone. Testing whether it equals the input gives the required UP language.

### From graphs to codes

On the promised family recover the graph up to labeling by the preceding projective procedure. Guess a graph in the recognized graph language with its unique certificate and check that its standard code, with a fixed ordering of vertex and edge columns, is **equal** to the input row space. Equality implies the correct graph class by the orbit argument. The single recognized graph in that class provides exactly one accepted code and one computation on that code.

The large stabilizer causes ambiguity for an unrestricted guess of a coordinate map. Here knowing its generators at the correct stage suffices to eliminate that ambiguity. This argument makes no assumption of an unrestricted code canonization algorithm.
