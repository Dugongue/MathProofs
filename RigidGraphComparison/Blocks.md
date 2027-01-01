# String comparison with movable blocks of arbitrary size

Throughout, use right actions. A complete transporter specifies all allowed maps carrying one input to another, by emptiness or by one representative and generators of the source stabilizer. A block here means one part of a supplied invariant partition. No transitivity is required.

Use $\mathcal D_{r,h}(t)$ as in [the fixed series theorem](../GraphOrbitDescent/Tower.md). Briefly, there are $r$ lower layers in $\widehat\Gamma_t$, the groups all of whose composition factors embed in $S_t$. On each lower layer the action of that layer on any of its own chief factors has order at most $2^{t^2}$. Above them are $h$ nilpotent layers with unrestricted primes, then a quotient in $\widehat\Gamma_t$. All series terms are normal in the ambient group. We assume the lower series supplied. This class is closed under sections and products. Fix $r,h$ and allow $t\ge5$.

**Theorem 1.** Let $U\le\operatorname{Sym}(\Omega)$ be given by generators. Suppose it permutes the blocks $\Delta$ of a partition $\mathcal B$. Assume the following actions belong to $\mathcal D_{r,h}(t)$.

* The action on $\mathcal B$.
* For each $\Delta$, the induced action $U_\Delta^\Delta$ of its set stabilizer on $\Delta$.

Then complete string transport on $\Omega$ and on every fixed power of $\Omega$ takes deterministic time
$$
                      2^{O_{r,h}(\log^2(t+2))}L^{O_{r,h}(1)}
$$
for explicit input size $L$, with constants also allowed to depend on the power. The same bound applies to intersection of two cosets of arbitrary subgroups of $U$. Also it applies to complete transport of tables with arbitrary coset records, provided the pointwise kernel on the block names fixes the row names.

In particular, over an action on block names involving large primes we may place independent arbitrary groups from $\widehat\Gamma_t$ on the blocks, with a consistent choice of coordinates for each type of block. Their chief factors can be permuted in arbitrarily large families by the local groups. No bound on their conjugation image orders within a block is needed in this case. Subgroups creating correlations among blocks are also allowed.

## 1. Initial restrictions and the abelian step

Let $K$ be the kernel on $\mathcal B$. We use [the small-orbit argument](../GraphOrbitDescent/Cells.md) and [the link comparison](../GraphOrbitExtensions/Links.md). We give the replacement for each operation using a bound on the original block size. As in those arguments the preprint inputs include [Ye, Chapters 2, 18 and 19](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf).

During string comparison pull back each new target through the current representative. Write $B\le U$ for the current source group, $C=B\cap K$, and $P_\Delta$ for the pointwise kernel of $C$ on the original block $\Delta$. The groups $P_\Delta$ are permuted by $B$, normal in $C$ and have trivial intersection. There is an embedding
$$
             B_\Delta/P_\Delta\hookrightarrow
                    B/C\times U_\Delta^\Delta .
$$
Thus this quotient and $B/C$ have the required series. At a restart use one record per original block for the restriction of the string with its block name. Compare any two named restrictions by moving the blocks together and using the fixed series algorithm on the block in this quotient. This supplies the pairwise transporters needed for the record encoding in [Tables, Section 2](../GraphOrbitDescent/Tables.md). No arbitrary subgroup intersection has been used.

As in Cells, a single search either rejects, finishes at the root, or returns a strict restriction retaining every solution. It uses successive table features in $G=B/R$ with $R\trianglelefteq B$, $R\le C$, and row names fixed by $H=C/R$. If $H=1$ compare the table by the fixed series theorem in $B/C$.


When $H$ has nontrivial solvable radical use the abelian step of [Local, Sections 2–3](../GraphOrbitExtensions/Local.md). Its separation argument holds with the present $P_\Delta$. Indeed, filtering by successive pointwise kernels on the original blocks, commutation with $P_\Delta$ sends a term into the next one when $\Delta$ is the next block. This filtration passes to the elementary section, its copies over rows fixed by $C$ and the simple linear subquotient. The difference spaces therefore have trivial intersection, by simplicity and invariance of the family of kernels. The offset argument uses only normality and the socle of the linear image of $C$. One uses affine transport in $B/C$ for an action factoring through the top, and in $B_\Delta/P_\Delta$ for the separated coordinates. The permutation source still consists of copies of the section on the original cover, as in Local. These calculations are within the fixed series theorem.

## 2. Restricting a vertex test to a single block

Let $H\ne1$ have trivial solvable radical. A vertex in the link comparison is a minimal nontrivial normal subgroup $D$ of $H$ maximizing $|H/C_D|$, where $C_D=C_H(D)$. Write $S$ for the product of the selected vertices. The issue here is that the number of simple factors of one $D$ need not be bounded in terms of $t$.

There is some original block $\Delta$ such that the surjection
$$
                         C\longrightarrow H/C_D
$$
kills $P_\Delta$. To see this, the image of $D$ is the unique minimal nontrivial normal subgroup of $H/C_D$. Every normal subgroup disjoint from it centralizes it and hence is trivial by the faithful conjugation action on the centerless group $D$. If every $P_\Delta$ had nontrivial image, each image would contain this perfect minimal normal subgroup. Successive commutators of all the $P_\Delta$ would still map onto at least this subgroup. This contradicts the trivial intersection. Find a suitable block by testing the generators of each $P_\Delta$.

Now $G_D/C_D$ acts on the original blocks since $C_D\le H$. For the block just found let $V$ be its stabilizer in $G_D/C_D$. The map from $B$ to $G$ gives a surjection
$$
                         B_{D,\Delta}/P_\Delta
                            \longrightarrow V .
$$
Here $B_{D,\Delta}$ means the preimage stabilizing both the vertex and the block. This proves
$$
           V\in\mathcal D_{r,h}(t),\qquad
           [G_D/C_D:V]\le|\mathcal B|.
$$
The first assertion follows by taking sections in the embedding of Section 1. The second follows by orbit traversal. One block thus suffices for the entire test at that vertex. There is no simultaneous enumeration of a tuple of blocks.

The local comparisons at $D$ take place in $G_D/C_D$ as in [Cells, Section 2](../GraphOrbitDescent/Cells.md). Split that group into the displayed cosets. In each coset pull the target back through the representative. For the comparison of independent $C_D$-orbits of the named row contents, restrict their pairwise transporters to $V$ by the point constraint on $\Delta$. Apply the fixed series table algorithm. For rooted propagation use the same split, imposing the successive binary relations on incoming letters in subgroups of $V$ by the fixed series string algorithm. For each test combine all successful cosets using the constituent stabilizers and differences of representatives. The union is a transporter by the rooted comparison and orbit criteria in [Links, Sections 3–5](../GraphOrbitExtensions/Links.md).


The compact letter construction used here applies even if $K$ has large cyclic composition factors. In fact $K$ embeds into the product of the local groups. All its nonabelian simple composition factors, and those in its sections, embed into $S_t$ by intersecting and projecting the local series. Thus every $D=T^a$ and $S$ itself belong to $\widehat\Gamma_t$. Use the explicitly presented quotient $D$ for Ye's compact action on its simple factors, with common models across isomorphic copies. The number of letters is at most $3at\log_2 t$ per vertex, with $a\le\log_2|U|$. Local propagation needs only polynomially many letters. Final inner corrections use the table algorithm in $S$ as in Cells. These steps do not require $G_D/C_D$ itself to have the indicated series.

All descent and restart bounds of Cells persist. Each search has one child per descent with strictly increasing denominator. A strict restriction restarts from the original strings under a smaller group. The new coset lists have length at most the number of blocks, and all additional tests are sequential on polynomial-size data in $t+L$. We keep group presentations on the original cover, with the quotient and normal intersection operations of [Kantor and Luks](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf). This proves the time bound.

## 3. Powers, intersections and tables

For $\Omega^j$ take the blocks $\Delta_1\times\cdots\times\Delta_j$. The group on their names is an image of the old top. The set stabilizer acts on a block through a subgroup of the product of the $j$ local groups. Retain the original domain as a separate sort with constant string. Thus the same proof works for fixed $j$.

For two cosets of subgroups of $U$ take the two subgroups independently on two copies of the domain. The combined block system has top and local actions in the same class. Requiring transport of the diagonal relation to itself imposes equality of the two maps. Project to the first copy to obtain their full intersection.

For an initial table with row names fixed by $K$, the descent uses the original blocks as before. To rebuild the records at every strict restart restrict the pairwise transporters of the original records to $B$ by the intersection algorithm just proved. This finishes Theorem 1. $\square$

**Corollary 2.** Allow polynomially many possibly overlapping nonempty sets of points with a supplied comparison coset on their names and full local comparison cosets on the sets. Assume compatible maps on the names only match sets of the same local type, and use local coordinates within each type. Suppose the name group and all local groups have the series of Theorem 1. Then arbitrary relations of fixed arity on the union can be imposed within the same time bound, as can equality on overlaps.

Indeed first separate the occurrences as a disjoint union. The full group on names with independent local groups meets both hypotheses. Impose equality of occurrences of the same point as a binary relation, and pull every given relation back to occurrences. Use the theorem on the resulting tagged powers and project to points. Preserving equality in both directions gives a bijection on the union. For unambiguous graph comparison, require that all graph isomorphisms lift to the allowed name and local maps. If the structures and cosets are available in unambiguous polynomial time and $\log^2(t+2)=O(\log(L+2))$, the complete comparison including emptiness then has one polynomial transcript, since the remaining tests are deterministic.

