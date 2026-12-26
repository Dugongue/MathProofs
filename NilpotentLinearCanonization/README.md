# Polynomial canonization under nilpotent linear groups of arbitrary class

Let $F$ be a coordinatized field of order $q$ and characteristic $\ell$. Consider finite groups $G$ having a normal $\ell$-subgroup $P$ with nilpotent quotient $G/P$. Assume the prime-to-$\ell$ part of every element order divides $q^d-1$ for a supplied positive integer $d$. Neither $P$ nor a nilpotency class bound is required. The conditions pass to all subgroups and images, by intersecting with $P$ and taking its image.

**Theorem 1.** Given $G$ faithfully by matrix generators over $F$, the following tasks take deterministic time polynomial in $q^d$ and the input length.

- Canonize vectors under auxiliary affine actions, and linear subspaces under auxiliary linear actions, supplied by the actions of the generators.
- Process an ordered list of such constraints simultaneously, returning movements and generators of the full stabilizer.
- Canonize the behavior of arbitrary multilinear recursive tensor systems under this external group, attaining all minimum state and prescribed tree bond dimensions. Return a witnessing external movement and the full external stabilizer.

The auxiliary actions are given as representations of the original group, possibly with kernels. Canonization is relative to a common based action with a fixed ordered generating list. All polynomial exponents are absolute. For groups of bounded prime-to-$\ell$ exponent one can take $d$ bounded, since $q$ is a unit modulo that exponent. This gives polynomial time over a fixed field **for arbitrary nilpotency class**.

The large irreducible images in [optimal factor images, Theorem 3](../OptimalFactorImages/README.md) show why enumeration on a composition factor can already be superpolynomial at class three. We use balanced decompositions under subgroups, preserving all lifts through the faithful representation.

## 1. Linear preparations

Work over $E=\mathbb F_{q^d}$. One can construct it by enumerating monic polynomials and testing divisibility within the stated cost. Scalar extension of the matrices does not change the group. A vector or subspace from $F$ has orbit entirely defined over $F$, and extended subspaces determine the originals by intersection with $F$-coordinates. Thus all movements and final values descend.

Use the algorithm of [optimal factor images, Theorem 1](../OptimalFactorImages/README.md) on any linear representation under consideration. It gives a flag by powers of the radical of the generated algebra and isotypic components in the successive semisimple quotients. Each resulting factor is a direct sum of copies of one simple module.

On such a factor the group image $D$ is nilpotent of order prime to $\ell$. Indeed a normal $\ell$-subgroup acts trivially on a simple module because its fixed space is nonzero and invariant under the whole group. To see nonvanishing, count orbits on the finite vector set modulo $\ell$. Apply this first to $P$, then to the normal Sylow $\ell$-subgroup in the nilpotent quotient. All elements of $D$ have order dividing $|E|-1$ and hence are diagonalizable over $E$. In particular every central element is scalar on the factor. Its eigenspaces are invariant, and the same eigenvalue occurs on all isomorphic simple copies.

**Lemma 2.** If $D$ on such a factor of dimension $n$ is nonscalar, a deterministic procedure finds an integer $a\ge2$, a subgroup of index $a$ and a direct sum of $a$ invariant spaces for that subgroup, all of dimension $n/a$. It also obtains coset representatives and generators for the preimage subgroup in the original group.

*Proof.* Choose a nonscalar generator $x$. If some generator $g$ has nonscalar commutator $g x g^{-1}x^{-1}$ replace $x$ by this commutator and continue. Each replacement moves one term further down the lower central series. The nontrivial terms of a finite nilpotent group strictly decrease until they reach one, so the number of replacements is bounded by $\log_2|D|\le n^2\log_2|E|$.

At termination conjugation sends $x$ to $\chi(g)x$ for a scalar character $\chi$ of $D$. This character is nontrivial since central elements are scalar. Multiplication by its values acts freely on the nonzero eigenvalues of $x$ and permutes their eigenspaces up to the inverse convention. The sum of eigenspaces over any eigenvalue orbit is invariant. On one simple copy there is only one such orbit and the same eigenvalues occur on every copy. Thus the eigenspaces form exactly one orbit of size $a=|\chi(D)|$, with equal dimensions. Use the kernel of the action on that orbit. Its preimage is obtained by enumerating the scalar character values with lifts and using Schreier generators. $\square$

## 2. Faithful group operations

We explain why the necessary membership, generator reduction and normal closure operations cost polynomial time even when a factor has very large image order.

First put each isotypic factor of the faithful representation in a monomial basis. Apply Lemma 2 to the nonscalar case. For the chosen eigenspace recursively find a monomial basis for the subgroup preserving it. Carry this basis to all other eigenspaces by coset representatives. Every group element between two eigenspaces now acts monomially because conjugating the transport on the source and target by the chosen representatives leaves a stabilizer element. In the recursive call the group still has order prime to $\ell$. Its representation is semisimple by averaging projections over the group, so an isotypic flag can be split into invariant summands by solving the linear intertwining equations for sections. Use separate recursive calls for a proper isotypic decomposition. Scalar actions need no changes.

This recursion is polynomial even before group membership is available. When splitting into isotypic summands, the generator list is simply restricted. A character step with index $a$ needs at most $2a$ times the old list length by Schreier generators and goes to dimension $n/a$. Products of these list growth factors along a branch are bounded by the square of the starting dimension. The number of proper decomposition and character steps is polynomial by dimension decrease and additivity over disjoint summands.

In the resulting bases the action on each full isotypic factor is faithful as an action of its image on the coordinate vectors and their nonzero scalar multiples. Use the disjoint union of these sets over the flag factors. This permutation representation of the simultaneous diagonal image has degree at most $(|E|-1)$ times the faithful dimension. Its kernel in the original group is unitriangular in flag coordinates.

The proof of [small-image matrix actions, Lemma 1](../LocalAlgebrasWithoutIndex/README.md) now applies with this permutation representation replacing the regular actions used there. To recall the details, keep matrix lifts in permutation stabilizer chains. The relations rewriting a generator times a transversal as a transversal times a word in the next stabilizer, and the discrepancies for original generator lifts, normally generate the permutation kernel. Indeed the resulting normal forms have at most the size of the permutation group. Close these defects under conjugation inside the unitriangular kernel, using entry pivots in increasing superdiagonal order and prime-field coordinates for subgroup membership there. Every strict enlargement at least doubles the subgroup. This gives membership with product lifts in the full group by sifting first on the permutation image and then on the kernel. It also gives generator reduction and normal closure by the same enlargement bound. These operations apply to all subsequent subgroups by keeping the original faithful matrices and permutation action. Additional representations can be carried along by products.

## 3. Affine vector canonization

Keep a fixed deterministic choice rule for all bases, orderings and generating lists in a call. We require the returned generating list of the **target** stabilizer to depend only on the fixed call data and the canonical target, even when transporters differ. The transporter itself can depend on the input point.

On an affine space of dimension $n$ take the isotypic flag of the linear part. If it has multiple factors, process the quotient by the penultimate space first, then the preceding factor, and so on. Once the later coordinates are normalized the next coordinates transform affinely under their stabilizer with a translation determined by the fixed later coordinates. Apply the algorithm recursively in the smaller dimensions. After each movement carry the remaining data along. The deterministic target stabilizer requirement ensures that equivalent inputs encounter identical next actions. The final list is the last target stabilizer list.

Suppose the flag has just one factor. If the linear image is scalar, it has order at most $|E|-1$. Enumerate it with lifts, and use Schreier generators for the linear kernel. The latter acts by translations forming an additive prime-field subspace, found by elimination with lifts. For each linear image representative move the input by it and reduce modulo that common translation space. Select the least value. This accounts for all possible movements. To recover all winners, the subgroup of zero translations inside the linear kernel is normally generated there by the discrepancies between the generators and their products of translation basis lifts, together with commutators and $\ell$th powers of those lifts. The quotient by these relations has order at most the size of the translation space and maps onto it. Thus Section 2 gives the required kernel. Each winning representative with a translation correction gives a full coset of this kernel. After moving one winner to the identity, the union of the cosets is the stabilizer. Rerun this scalar procedure on the target itself to fix its generator choices, without any further rerun inside that pass.

If the image is nonscalar, use Lemma 2 on its linear part and write $G$ as the union of cosets $K t$ of the preimage subgroup. For each representative $t$, move by $t$ and canonize under $K$ using the ordered decomposition into $a$ invariant blocks. The affine translations project to these blocks, so process them one by one with the current stabilizer. This uses $a$ recursive calls of dimension $n/a$ per representative. Take the least of the $a$ canonical results in common coordinates. The set of candidate $K$-orbits is invariant on the full orbit.

For each winning branch we have a transporter $u_i$ to the common target and its full $K$-stabilizer there. Adjoin the differences $u_i u_1^{-1}$ to that stabilizer. They generate the full target stabilizer, since every transporter belongs to one of those winning cosets. Fix the returned list by performing the branch procedure on the target a second time using the very same top decomposition, with no second rerun at that level. Child calls still obey their own fixed-list rule. This proves the required independence inductively. Dimension zero is trivial.


## 4. Subspace canonization

Again take the isotypic flag on the ambient linear space. We first detail the rule for a decomposition with at least two successive layers. Use fixed splittings as vector spaces. Suppose an already normalized quotient has coordinates $A$ and the next invariant layer is $B$, giving the action
$$
 (x,y)\longmapsto (a x,b y+c x)
$$
on $A\oplus B$ for each current group element. Let $S$ be the projection of the input subspace to this stage. Its image $U$ on $A$ is fixed. Normalize the kernel $L=S\cap B$ recursively in dimension $\dim B$, moving all pending data and passing to the target stabilizer. Now $S$ corresponds exactly to a map
$$
 f:U\longrightarrow B/L,\qquad f(x)=y+L\quad\text{for }(x,y)\in S.
$$
Its movement is affine, given by $f\mapsto(\bar b f+\bar c)a^{-1}$ on $U$, with bars denoting projection to the quotient. Normalize this map by Section 3. This also covers the first layer with $A=0$. After all layers, the resulting subspace and full target stabilizer are canonical, with the generator rule inherited from the smaller calls.

For a single isotypic factor with scalar image every subspace is fixed. In the nonscalar case use Lemma 2 and the same coset branching, least target selection and winning coset combination as in Section 3. Under the subgroup preserving the $a$ summands process the successive partial direct sums by the rule just given. This uses $a$ recursive subspace calls of dimension $n/a$ per branch plus affine vector operations in dimensions at most $n^2$. Again rerun the whole branch step on the canonical target to make its returned list deterministic. Only equal-size branching steps need this doubling. Never repeat the whole pass through an unequal flag for the sake of generator choices.

## 5. Running time and recursive systems

Here is an explicit recursion bound. For vector calls at dimension $n$ the recursive children either have positive dimensions summing to $n$ with at least two terms, or number at most $2a^2$ at dimension $n/a$ with $a\ge2$. A bound by $n^4$ on the number of calls including the root follows for $n\ge1$ by induction, since $2a^2(n/a)^4\le n^4/2$ and a proper split has sum of fourth powers strictly below $n^4$. Zero-dimensional tests can be handled locally. The same bound holds for subspace calls when counting only their subspace descendants. Each may invoke polynomially many vector algorithms of polynomial dimension, and these do not call the subspace algorithm.

All intermediate generator lists are shortened by membership, using at most the logarithm of the size of the original faithful ambient matrix group in retained generators. Transversal products can be tracked by straight-line programs or by multiplying the auxiliary matrices as required. Local operations therefore have cost polynomial in the original size and $q^d$. Lists of constraints use the same deterministic target stabilizer convention and require only successive calls. This proves the first two assertions of Theorem 1.

For the last assertion the recursive systems have a finite ordered signature of multilinear operations with one state output, child state inputs and external inputs in the prescribed spaces or their duals. Ground trees are observed by specified linear functionals. The same group movement must work for every finite ground tree with arbitrary external arguments. Operations may be specified by explicit local arrays on binary trees of their slots.

Apply the construction of [canonical recursive tensors through reachable images](../ReachableImageRealizations/README.md), replacing **every** vector and subspace call by Sections 3 and 4. The reason this substitution works is worth spelling out. After ordinary reachability and context reduction, maintain based partial reachable spaces, initially zero. For a transition restricted to the current arguments, present the enlarged target by the sum map from the old target plus the tensor product of the argument spaces. Its dual image records all equalities with the old target. Across the operation tree the contraction supports of this dual image can first be normalized in leaf spaces and then in products of two already normalized child supports. Finally the image is normalized in the sum of the old dual target and the root support. Its dual is the new reached space, with a forced action of the stabilizer. Every step uses only linear subspaces on explicitly written spaces of polynomial size. The support contractions use the local arrays and boundary spans, so no formal tensor power is needed. The generator conventions of Sections 3 and 4 suffice because each new representation is fixed by the already normalized data.

A complete pass without dimension growth presents every operation on the full reduced states. Normalize the observations under the residual group. The unique state identification by ground terms and contexts gives the full behavior stabilizer. The reduced networks attain simultaneously minimal dimensions by the slotwise reductions and support bases in the cited construction. The number of passes is at most one plus the sum of the reduced state dimensions. All current groups are subgroups of the original group, with the original faithful representation retained, so the number and costs of the calls remain polynomial. This finishes Theorem 1. $\square$

## 6. Consequence for algebra tables

In the shallow quotient setting of [commutator image flags, Theorem 3](../CommutatorImageFlags/README.md), suppose a canonical quotient by $J^k$, $k\ge2$, and its group are available at cost $T_0$. Here $J$ is the radical of the split basic algebra. Suppose the simultaneous image on vertices and arrows meets the hypotheses of Theorem 1. Canonical multiplication with witnesses and full automorphism generators then takes
$$
 T_0+(q^d N)^{O(1)}
$$
for explicit input length $N$ and polynomial-size quotient group data.

Indeed after aligning the quotient use Section 4 successively on the kernels of the product maps from the preceding radical layer tensored with the arrow space onto the next radical layer. The actions on the normalized quotients are forced. Finally adjoin the strictly filtration-raising endpoint corrections to this diagonal group. They form a normal $\ell$-group and the resulting group still satisfies the hypotheses. To see this, take the preimage of the original normal $\ell$-subgroup, an extension of $\ell$-groups, and observe that passing through an $\ell$-kernel does not change the prime-to-$\ell$ part of any element order. The multiplication tensor is a vector in an explicit auxiliary linear representation, so Section 3 applies. Restoring the inner adjustments for the vertex system gives the claim by the shallow quotient argument.

The hypotheses concern the actual group after quotient preparation. There is no assertion that general linear groups satisfy them.
