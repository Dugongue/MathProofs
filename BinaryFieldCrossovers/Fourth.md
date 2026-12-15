# Four extensions of the binary-field and elliptic constructions

The [first arguments](README.md) separate algebraic reductions from logarithm queries. The [second set](Further.md) builds completion patterns, code comparisons and free tensor reductions. The [elliptic arguments](Elliptic.md) add arithmetic orbits, multiplicities and evaluation codes. Here we develop four consequences and combine the two completion results below.

| Starting question | Result |
| --- | --- |
| Can a small pattern prescribe the exact first extension degree? | [Field constructions](FourthFields.md) give binary rank-two patterns of optimal logarithmic side for all degrees supported on a fixed finite set of primes. The full completion algebra is the field. |
| What does one linear observation of many blocks retain? | [Coupled certificates](FourthPC.md) give an exact support theorem for finite algebras. On elliptic double points the dynamic degree saturates at the characteristic for fixed block size, while static degree grows linearly in total size. |
| Can the curve and point labels be removed from the input? | [Code recognition](FourthCodes.md) recovers them from a generator matrix over a binary field when dimension and codimension are both at least five, including half rate. It also gives a polynomial list of candidate permutations. |
| Can all three tensor factors have relations? | [Presented modules](FourthModules.md) reduce to one free comparison over the same finite commutative ring. Every free witness gives an original witness. The count conversion also works with prescribed output determinants. |

## Many independent copies with the same first degree

Take $r$ copies of the field pattern for $N$ and share just the two anchors as in the coupled construction. Use independent marks $z_i$ and one equation $\sum_i\lambda_i z_i=t$ over the rational function field in these parameters. The following conclusions hold in characteristic two with all free matrix entries and all three-by-three minors.

* Without the extra equation the first extension degree is still $N$. There are $N^r$ geometric points in $N^{r-1}$ orbits of length $N$.
* The marked multiplier needs exactly $N^r$ monomials. Static degree is $\Theta_S(r\log N)$, attained up to constants at that support.
* Dynamic Polynomial Calculus degree is at most $O_S(\log N)$, independent of $r$.

Indeed the unmarked algebra is the tensor product of the fields. The orbit count follows by taking ordered tuples of embeddings. Each mark generates a separable factor. All local multiplicities in the [support formula](FourthPC.md) are one, so every point contributes one. The anchor monomial count gives the degree lower bound. The product of the binary monomial bases from [the field proof](FourthFields.md) gives the matching upper bound by reducing one block at a time, carrying at most $O_S(r\log N)$ factors. Expanding the inverse on this basis attains minimum support.

For the dynamic upper bound, start with the marked equation. Square the line by multiplying it by its own monomials and adding. In characteristic two this gives a sum of separate squares. Reduce each block on its own to the chosen binary monomial basis and repeat. More explicitly, the square of a basis monomial minus its binary basis representative has a static identity of degree $O_S(\log N)$ by Section 4 of the field proof. Both sides reduce to the same normal form over the splitting field and the linear coefficient equations descend. Such identities can be used as Polynomial Calculus derivations within the same degree. Cross-block products disappear on squaring, so the cap stays independent of the number of blocks. After $N$ squarings each mark has returned to itself in the unmarked algebra. More generally the $j$th reduced line is a vector over $\mathbb F_2(\lambda_1,\ldots,\lambda_r)$ in a space of dimension at most $1+rN$, minus $t^{2^j}$. A nontrivial dependence of the vectors leaves a nonzero scalar by transcendence of $t$. This is a degree bound only.

For example, fixing $N=6$ gives $6^{r-1}$ orbits, each appearing first in degree six. A single generic observation requires exactly $6^r$ terms in its static multiplier despite a constant dynamic degree bound.

## Scope

The connections to earlier work are binary rank-two universality and arithmetic extension thresholds, finite-field point counts, sparse Polynomial Calculus, equivalence of codes over nonprime fields, tensor universality over rings and determinant normalization by padding. The module result strengthens the output guarantees of the reduction. It leaves the running time of solving arbitrary free comparisons open.

These are written proofs with no priority claim. They use neither proposed discrete logarithm runtime bound. Recognition and counting for monomial equations on codes are unconditional. The more general subgroup-coset algorithm specifies its binary-field order and logarithm queries separately. The formal checks described in the earlier reviews concern the exported preprint statements. They do not verify the arguments here.
