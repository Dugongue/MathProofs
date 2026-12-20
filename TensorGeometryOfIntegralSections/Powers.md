# Partial observations on tensor powers

Let $T$ be a fixed nonzero integral multilinear form on finite free lattices at labelled sites. A partial observation prescribes one scalar value of $T$ on a tuple of list positions, one per site. Repeated positions share their vector. There are no named vectors in this language. Grouped powers collect the copies at each site, allowing arbitrary vectors in each resulting lattice.

## Two-copy dichotomy with a localization promise

If any singleton flattening has rational rank at least two, then **every grouped power of exponent at least two** admits one fixed observation pattern with just one varying prescription $Dn$, for a fixed positive integer $D$, satisfying the following.

* Its integral realizability set on natural inputs is computably enumerable complete.
* For every prime $p$ there is a simultaneous realization over $\mathbb Z[1/p]$ in which only one vector varies, affinely in $n$. Thus the full observed and unobserved array is an affine line with slope supported on one slice.
* For a tensor already admitting a pair of sites with a rank-at-least-three specialization the statement holds at exponent one as well.

If all singleton ranks are one, every power has decidable partial realizability. Thus a positive singleton cut price $\log_2\operatorname{rank}$ is the exact test for the promised universality at exponent two. This does not classify every single-copy case.

## Obtaining a pair

Factor the coordinate polynomial over $\mathbb Q$. Its irreducible factors use disjoint sets of variable blocks because the lowest and highest degrees in each block add in a product. If a singleton rank exceeds one, some factor meets at least two sites. Choose two of these sites. Over the fraction field of the remaining variables their coefficient matrix has rank at least two. Otherwise the factor splits into two linear forms there, and hence over the polynomial ring by Gauss's lemma since the irreducible factor is primitive in the two chosen blocks. The other factors multiply by a nonzero scalar in that field. A nonzero minor remains nonzero at some integral specialization of the remaining sites by density. Tensoring this specialization $k$ times gives pair rank at least $2^k$ by matrix rank multiplicativity.

## Pinning a frame without losing integrality

First remove the integral kernel of each singleton flattening. The kernels are saturated and the quotient lattices split, so every vector assignment lifts, including affine families. The resulting tensor has injective singleton maps over the rationals. Introduce one list of formal basis positions per site and prescribe the entire basis table. Writing $A_i$ for the matrices of these positions, the table says

$$
 T(A_1x_1,\ldots,A_sx_s)=T(x_1,\ldots,x_s).
$$

Each $A_i$ is invertible over the rationals by injectivity. For an integral solution $A_i^{-k}$ sends the lattice into the fixed lattice of rational vectors giving integral values against all other integral slots. Indeed move the inverse across the equality, applying $A_j^k$ at every other site. This larger lattice has finite index over the original one by a rational left inverse to the singleton map. Thus $|\det A_i|^k$ is bounded for every $k$, proving unimodularity. Normalize every position by $A_i^{-1}$. Additional fixed vectors can now be pinned by prescribing their pairings against all complementary basis tuples. For localized witnesses simply take the original basis.

## Handling elementary divisors

Fix all other slots to the specialization above. By integral changes of bases the remaining pairing is diagonal with first three positive elementary divisors $d_i$. Set $D=\operatorname{lcm}(d_1,d_2,d_3)$. Restrict to the first three coordinates by prescribing zeros against complementary basis tests in the diagonal pairing for every later nonzero diagonal position. Coordinates in the radicals of this pairing can be ignored.

Interpret an ordinary row as $x=(x_1,x_2,x_3)$ and a physical column $w$ as $y_i=d_i w_i/D$. The physical pairing equals $D x\cdot y$. Pin the three row basis vectors and the three column vectors $(D/d_i)e_i$. Translate the [rank-three construction](Completion.md) by multiplying every prescription by $D$. Necessity needs care because the decoded columns may initially be rational. Every master register is stored on a **row**, hence is integral after frame normalization. Over the rationals all copy and gate equations force exactly the circuit relations on those registers. In particular inverse witnesses are themselves integral row registers. This gives the required integral solution. Conversely all constructed columns for an integral solution lift by multiplying coordinate $i$ by $D/d_i$. The same forward construction works over every localization. Only the input row changes there.

## The rank-one case

If every singleton rank is one, the form is an integer content times a product of primitive unary forms by Gauss's lemma. Each unary value ranges over all integers by Bézout. Powers preserve this description. After dividing the prescribed values by the content when possible, choose which scalar variables vanish, checking every zero and nonzero product. Each variable occurring in a nonzero product must divide that prescribed integer, giving a finite search. All others require only the zero choice already made or can be set to one. This proves decidability.

The power threshold uses rational flattening ranks but the soundness argument uses integral frames and row registers. Merely identifying a rational minor would not justify the integral conclusion.