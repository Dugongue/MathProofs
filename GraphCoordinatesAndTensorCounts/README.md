# Affine graph coordinates and exact tensor counts

These are informal mathematical proofs for independent review. The graph results use the specified string and primitive-action algorithms. The tensor proofs list their earlier algebraic and geometric inputs. No priority or unrestricted complexity-class placement is claimed.

## Graphs

* [Six-pair sums](Planes.md) removes the generating-seed condition from the quadratic family of binary strongly regular graphs. The sum on an affine plane cancels arbitrary choices of origins inside the fibers. Differencing the result recovers a trilinear form that identifies the hidden coordinate axes. The same argument allows a broader class of perturbations through a centroid decomposition. Polynomial-time canonical labeling uses the indicated preprint theorem on strings.
* [Cartesian coordinates](Closure.md) gives a polynomial-time test for a transitive permutation group to have a Cartesian representation with primitive successive kernel projections. On that domain one obtains polynomial-time closure in every fixed arity at least two. For graph comparison the partitions may be permuted. With hidden partitions, a further nonregularity condition and a known or recoverable coordinate count suffice for promise $\mathsf{UP}\cap\mathsf{coUP}$. The proof uses earlier classification-dependent primitive-action results.

## Three-tensors over explicitly represented finite fields

* [Characteristic two](Slices.md) incorporates quadratic shear constraints into a central extension of a category with involution. It yields deterministic polynomial-time exact counts on the specified subspace and radical tests. Section 9 treats arbitrarily large fixed matrix factors with a Hermitian lift at the first radical layer. Bounded slice rank alone is not the hypothesis here.
* [One unipotent slot](Components.md) gives exact counts in total $\mathsf{FUP}$ with one slot restricted to a supplied coset of a $p$-subgroup in characteristic $p$, also allowing common scalars. The field and the other slots are unrestricted. A test on raw input needs no supplied group. Separately, the fixed-component order formula needs a suitable flag on only one mode. Its approximation consequence is conditional.
* [Source tests and recursive counts](Assembly.md) combines the two tensor results with earlier terminals, including hidden frames and odd-characteristic slice rank. The algorithm returns the full rational determinant coset and exact counts with simultaneous determinant equations. The restricted decision problems have both unambiguous polarities. There is also a coarser radical filtration test.

The results do not settle unrestricted graph or tensor isomorphism in $\mathsf{UP}\cap\mathsf{coUP}$, general special-linear to ordinary tensor comparison, or polynomial-time 2-closure of all solvable groups.
