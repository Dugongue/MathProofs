# Graph centralizers and an unambiguous recovery test

Here $G=\operatorname{Aut} X$ is unknown. The input is a finite simple graph, possibly vertex colored. All parameters are fixed integers. We give explicit tests sufficient to implement [Theorem 3](Recovery.md).

## 1. The refinement condition

On an explicitly colored vertex and pair structure use the following test with $h\ge0$ and $u\ge2$. After individualizing some ordered tuple of at most $h$ distinct points, alternate ordinary color refinement to stability with splitting every color class of size at most $u$ into singletons. Require a discrete result, stopping only after a whole cycle without change. In ordinary refinement retain the prior color and count other points by color and by both directed pair colors.

Under this condition the full comparison coset is a union of polynomially many computable cosets whose source groups have nonabelian composition factors of order at most $u!$. Fix a qualifying source tuple and try its images, skipping impossible target profiles. The induction in [Neuen, proof of Lemma 5.2](https://arxiv.org/pdf/2002.06997#page=43) gives a covering coset on each successive class set, using the trivial group on the pins. At discreteness every composition factor of the covering group embeds in $S_u$. Impose the original colors and prescribed pins exactly by string comparison. Only the existence of a covering coset is used before this last filter. No ordering of a small class prescribes how to match its elements.

## 2. The recursion used for lifting

For clarity we detail the [Luks recursion](https://ix.cs.uoregon.edu/~luks/iso.pdf) used here and in [Transport](Transport.md). Write $\mathcal C_D$ for groups with nonabelian composition factors of order at most $D$. This class is closed under subgroups, quotients and extensions. Intersect a composition series with a subgroup. Before refinement the factors embed in the original factors, so are cyclic or of order at most $D$. Refinement preserves the bound on nonabelian factors.

Start with a coset $fU$ and a $U$-invariant set of positions. The action on positions lies in $\mathcal C_D$, for fixed $D$. The full group $U$ on the original domain can be larger. At a position require that its local data be transported to the corresponding target data by the candidate map. These tests respect composition and inverse, so on an invariant set they give a coset if nonempty. Suppose the filter at a single fixed position returns that coset in polynomial time.

* Process multiple position orbits sequentially with the full surviving coset. Remaining orbits stay invariant under each smaller group.
* For a transitive set of $z>1$ positions, find a maximal proper invariant equivalence, allowing equality. Adjoin pairs from different classes, closing under equivalence and generators whenever the result stays proper. The action on its $q\ge2$ classes is primitive, so has order at most $q^e$ for fixed $e$ by [Babai, Cameron and Pálfy](https://doi.org/10.1016/0021-8693(82)90323-4). Enumerate the image with lifts. Branch over the cosets of its kernel and process the $q$ invariant pieces of size $z/q$ sequentially in each branch.
* To combine nonempty branches $f_j U_j$ whose union is a coset, take one $f_0$ and generate with all $U_j$ and $f_0^{-1}f_j$. These elements belong to the solution subgroup and suffice to include every branch. Compress generators throughout.

The leaf bound $z^{e+1}$ follows from $q^e q(z/q)^{e+1}=z^{e+1}$ and superadditivity for orbit splits. Depth and overhead per node are polynomial. Ordinary string comparison is the special case ending in a single color test. Throughout, use the original permutations, retaining kernels of induced actions. For a polynomial-order image one can enumerate it with representatives and use Schreier generators for its kernel. Thus a nonfaithful action on positions causes no loss.

## 3. Computing a centralizer without the full graph group

Take a proposal $H$ and one listed $J$. Write $L=L_J$ and $D=\prod_{i\in J}U_i$, so $D\le C_G(L)$ is known. Form the following structure on the $L$-orbits.

* Record sizes, vertex color histograms, internal and cross edge counts. Record as an additional pair color whether the two orbits are isomorphic as $L$-sets with the given $L$ acting on both.
* To test the latter condition, match one point to each possible image and propagate along each generator of $L$, checking consistency and bijectivity. This lists **all** equivariant bijections between any two orbits, at most $n$ per pair.

One can refine the pair and vertex colors by further invariants of the action, but this proof needs only the stated ones. The following optional preparation can be fixed as part of the test. Compute ordinary stable colors, using canonical ranks of signatures. Whenever a nonsingleton color class is a single orbit under the subgroup of $D$ fixing all earlier pins on the orbit set, take the first such class by color, individualize one member and repeat. The choice of that member is immaterial since the current known subgroup is transitive there. Require the resulting structure to pass Section 1. This is the **centralizer test**. Without the optional preparation simply apply Section 1 directly.

To see why preparation is sound, let $C=C_G(L)$. At each step the current stabilizer in $C$ has the same orbit of the chosen member as the current stabilizer in $D$, by invariance of stable colors and the orbit test. Thus $C$ is generated by $D$ and the final stabilizer in $C$. This step uses only known genuine symmetries.

Compute the comparison cosets of Section 1 for the prepared structure against itself. Within each branch filter by the actual $L$-set types as vertex colors on the orbits. The types can now be named in arbitrary order since we compare the same action with itself. For each quotient representative and source generator choose a listed equivariant bijection on every orbit, and adjoin all independent within-orbit equivariant permutations. This gives exactly the commuting lifts before imposing the graph. Any two lifts differ by independent within-orbit choices.

Impose adjacency with vertex colors on diagonal entries by Section 2 on positions given by ordered pairs of $L$-orbits. At a fixed position the residual subgroup fixes both orbits as sets and commutes with $L$. Its restriction to their union has order at most $n^2$ by propagation. Enumerate that image, impose the rectangle, and take the inverse image in the **current** group, restoring the kernel. For a repeated orbit use one copy. Combining branches and adjoining $D$ yields exactly $C_G(L)$. This allows repeated equivalent orbits, with no bound on their multiplicity.

## 4. The recovery theorem

**Theorem 4.** Suppose $G$ has trivial solvable radical. On the true socle require the centralizer test for every deletion set of fractional cost at most five. Then the individual nonabelian simple factors of the socle, as permutation groups on the actual vertices, have a unique successful polynomial-time recovery word. There is no type, rank, degree or multiplicity restriction on the factors. The test of Section 3 is a structural hypothesis on their actions.

Guess a sorted list of canonical tables for pairwise commuting, distinct, nonabelian simple subgroups of $G$, using the checks in the [overview](README.md). The empty list is possible. Compute the family from Lemma 2 on the proposal. Require every centralizer test and compute the groups above. Require the empty-deletion centralizer to be trivial and every centralizer generator to normalize the proposal's product by conjugating its generators and testing membership. By Theorem 3 exactly the true list survives. This is a promise argument. No part of the proof assumes that a group passing an individual centralizer test is already the socle.

The shorter families at the end of Theorem 3 give corresponding versions with only those tests under their additional hypotheses.
