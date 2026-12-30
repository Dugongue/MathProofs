# From module maps back to permutations

Assume the necessary dimension and full-support checks in [the decomposition](Support.md) have passed. On the phase-constant lines use the prescribed shift. On full support use the action forced by [rational roots](../PrimeShiftRoots/README.md). Check that these maps are isometries with the correct phase behavior and that the latter commutes with $\mathcal A$. Any failure proves exclusion.

## Local lists without guessing a global map

For each proper support $T$ let $F_T$ be its orthogonal projector. Seek isometries $h:M_T\to M_{T+1}$ intertwining $\mathcal A$, taking phase $i$ to $i+1$, and carrying the multiset

$$
\{F_T e_v:v\text{ in phase }i\}
$$

to its counterpart for $T+1$ and phase $i+1$, for every $i$. For genuine shifts these conditions follow by conjugating projectors. The list, if nonempty, is a coset under the analogous source self-maps with phases fixed.

Choose projected coordinate vectors generating $M_T$ under $\mathcal A$. For example take a basis in a smallest nonempty phase slice. Alternatively greedily add a vector outside the module generated so far, taking the span of its images under a basis of $\mathcal A$. Use the shorter list. Enumerate their images among the target projections from the required phases. With $b_T$ generators this takes at most $m^{b_T}$ trials. The images of all their algebra translates are then prescribed. Check that these give a well-defined linear map and test the list conditions exactly. Nonempty lists give their source groups by taking ratios.

There is a useful sharper bound. At each choice use only distinct target vectors satisfying the already prescribed linear relations and inner products on the generated submodule. This is polynomial work per trial by rational linear algebra. The total number of surviving prefixes, including the empty prefix, over all lists can replace the sum of the trial bounds up to polynomial factors. The procedure is deterministic given fixed orders and uses no bound on the dimension of full support.

## Combining lists

Use the fixed maps as singleton lists. With orthonormality understood for the ambient inner product, every direct sum of local choices is an orthogonal map $h$ of the whole space. Impose preservation of the two forms

$$
(x,y)\longmapsto x^\top A_X y,\qquad
(x,y,z)\longmapsto\sum_v x_v y_v z_v
$$

on every ordered pair and triple of summands, where $A_X$ is graph adjacency. Use rational bases, which need not be orthonormal. The tests cover both forms everywhere by multilinearity. The second form paired with the inner product defines coordinatewise multiplication, so $h(xy)=(hx)(hy)$. In particular the images of coordinate vectors are idempotents of squared norm one, hence coordinate vectors. Orthogonality gives a permutation. The first form then enforces adjacency. Phase behavior enforces translation. Conversely every order-$p$ shift passes all tests.

Start with the product of the cosets. For each test project the current source group onto the at most three distinct involved factors. Enumerate this image by generator traversal, keeping lifts. Its size is bounded by the cube of the maximum list size. Test each projected choice. If none succeeds reject. Otherwise use one successful lift as the new representative, and generate the new source group by the projection kernel and the ratios from that representative to every other successful lift. This is exact since the successful set for a transported form is a coset. The kernel is obtained by Schreier generators on the enumerated image. Use the disjoint union of regular actions of the original source groups for faithful permutation representations and ordinary stabilizer chains to keep generator lists polynomial. Thus no simultaneous enumeration of all lists is required.

A surviving representative is a shift. It need not have order $p$, which is immaterial to the decision. The procedure does not claim to enumerate all shifts when the forced action was selected using the order-$p$ requirement.
