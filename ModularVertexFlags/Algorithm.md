# Polynomial transport on the two trees

Fix a bound $b$ on relevant simple matrix sizes from [the flag construction](Flags.md). Write $S\simeq M_d(K)$ with $d\le b$. Regard the children of a node as a finite point set in the step quotient by using differences from a chosen child. Allow every affine bijection of the child sets induced by a translation and a unit of $S$.

## Computing local lists

Fix a source origin child and try every target origin. Greedily choose source differences from the origin, each strictly decreasing the left ideal of elements in $S$ annihilating the differences chosen so far. Stop when the ideal kills all differences. This takes at most $d$ choices, since the left regular module of $M_d(K)$ is a sum of $d$ simple modules. Guess images of these children. Solve for an element of $S$ realizing the chosen images by ground-field linear equations. Any solution determines all child images. Check bijectivity and solve also for an element reversing every prescribed difference.

These two linear solves suffice. In abstract matrix coordinates each difference is a list of columns of height $d$. The forward and reverse matrices are inverse on the spans of all indicated columns. The resulting isomorphism of spans extends to an invertible matrix on $K^d$. This proves existence without finding matrix coordinates. Thus the entire local permutation list takes polynomial time, including the one-child case. Nonempty lists are cosets, and permitted bijections compose and invert.

## Controlling the permutation groups

Choose an odd prime $s$ larger than both $b$ and the ground characteristic. Every $s$-subgroup of $\mathrm{GL}_d(K)$ is abelian of generator rank at most $d$. Over an algebraic closure in cross characteristic the representation is completely reducible, and irreducible degrees of an $s$-group are powers of $s$ by ordinary representation theory in nondividing characteristic. Thus all constituents are one-dimensional. The group embeds in a product of $d$ finite cyclic groups. The translation group has order prime to $s$, so the same bound holds for $s$-subgroups of the affine group. It passes to subgroup quotients by Sylow lifting.

Consequently no local permutation group has an alternating section of degree at least $s(b+1)$, since such a group contains $b+1$ disjoint independent $s$-cycles. Exclusion of these nonabelian simple sections is closed under subgroups, quotients and extensions. For extensions, map a subgroup onto a forbidden simple group and consider the image of its intersection with the normal kernel. This image is trivial or the whole simple group.

The same exclusion holds for the tree group by induction, since the kernel on children lies inside a product of subtree groups. It bounds dimensions of classical simple sections as well. In increasing dimension linear groups contain arbitrarily large alternating permutation matrices. The form-preserving classical families contain them by permuting hyperbolic pairs, whose number tends to infinity. These perfect subgroups survive restriction to derived groups and passage to central quotients.

Hence [Babai, Cameron and Pálfy](https://doi.org/10.1016/0021-8693(82)90323-4) give a uniform polynomial order bound on primitive permutation groups in this family. This is the bound used in [Luks's color algorithm](https://ix.cs.uoregon.edu/~luks/iso.pdf). On an intransitive domain process orbits successively. On a transitive domain with a maximal proper block system of $a$ blocks, try at most $a^c$ cosets of the block kernel, then process its orbits of size at most $n/a$. Singleton blocks are allowed. This gives polynomial work by induction with exponent greater than $c+1$ plus polynomial overhead. Combine successful subcosets by generators and representative ratios.

## Assembly

Work bottom up on all pairs of nodes at corresponding depths, including self-pairs. Keep precisely the listed child bijections admitting a subtree match at every paired child. Lift each surviving bijection using one stored witness per paired child. Independent child automorphism groups and ratios of these lifts generate the source subtree group whenever a match exists. Store a representative and generators, compressing by stabilizer chains. Polynomially many node pairs and polynomial local lists suffice.

At the root impose actual adjacency and labels by color transport on ordered pairs and vertices under the resulting leaf group. Every original permutation survived the relaxation. Every final survivor passes the graph tests. This recovers the full transporter, including generators on a self-comparison.
