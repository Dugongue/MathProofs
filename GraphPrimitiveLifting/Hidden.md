# Primitive actions on blocks and inside blocks, with the partition hidden

Let $X$ be a finite simple graph on $n$ vertices. Write $G=\operatorname{Aut}X$. For a group $H$ preserving a partition $\Pi$, write $H^\Pi$ for its action on the blocks and $H_{(\Pi)}$ for the kernel. A proper partition here has at least two blocks, each of size at least two. Consider the condition
$$
  H\text{ preserves }\Pi,\qquad H^\Pi\text{ is primitive},\qquad
  (H_{(\Pi)})^B\text{ is primitive for every }B\in\Pi. \tag{1}
$$
Primitivity includes transitivity. In particular (1) implies transitivity on vertices. The kernel may be much smaller than a setwise block stabilizer.

**Theorem.** Suppose $G$ satisfies (1) for some proper $\Pi$. There is an unambiguous polynomial-time procedure on this promise recovering $G$ and its order from $X$. On two such graphs it recovers the entire comparison coset, including emptiness. Thus GI on this domain is in promise $\mathsf{UP}\cap\mathsf{coUP}$. Neither the partition nor its dimensions nor any permutations are inputs. Both dimensions can grow without bound.

This uses [primitive lifting](Roots.md), [the refinement theorem using Ye, Chu and Zhang](Ye.md) and the [short list of conjugators of primitive groups](Rigid.md).

## 1. Completing a partition stabilizer

Given $H\le G$ and $\Pi$ satisfying (1) for $H$, we compute **the full group preserving the partition**, $M=G_{\{\Pi\}}$. The partition need not be invariant under all of $G$. For two such inputs we also compute all partition-preserving comparisons. Use one marker per block adjacent to its members, with a marker color distinct from original vertices. The marked structure has exactly this notion of comparison, and its marker permutations are the block maps.

Join two blocks by a link if the adjacency rectangle between them is nonconstant. On a link all rows are distinct and all columns are distinct. Indeed equality of rows is invariant under the kernel on the first block. If universal, every column is constant and these constants are identical by transitivity on the second block, a contradiction. Apply the same reasoning to columns. The link graph is connected or has no edges because $H^\Pi$ is primitive. In the connected case, individualizing all markers and all vertices of a single block makes color refinement discrete. Distinct columns propagate singleton colors down any spanning tree.

First compute $L=M_{(\Pi)}$ exactly, and all comparisons with blocks **individually named** for any prescribed block matching. For connected links use the vertices of one block as roots, with all markers individually named. The supplied kernel acts primitively on that block. The refinement just proved gives the strengthened restricted operation by [Ye, Theorem 1](Ye.md). Apply [Roots, Theorem 1](Roots.md). Without links, every block has primitive full internal group, with a supplied primitive subgroup. Apply [primitive completion](../GraphPrimitiveActions/README.md) separately. Check the constant cross rectangles. All internal choices are then independent.

Now take the markers as roots. We need the strengthened comparison operation for a given restricted coset $uP$ of marker bijections. Check first that the link cases agree.

* Without links, decorate each marker by the comparison type of its internal graph, obtained by the pairwise deterministic tests above. Record the uniform rectangles as pair colors. Apply the restricted string algorithm of [Ye, Section 1](Ye.md) on the markers and ordered pairs. Lift a resulting representative and generators using internal comparisons and adjoin the internal kernel.
* In the connected case fix one source block $B$. Try every image block $B'$. Any successful map on $B$ conjugates $L^B$ onto $(L')^{B'}$. By [Rigid, Lemma 2](Rigid.md) try a polynomial list of these bijections modulo the target group $(L')^{B'}$. A change by this group lifts to an element of $L'$ and therefore does not change the marker map. For each listed bijection require it pointwise by matched singleton colors on the two blocks. With markers as roots we now have full closure by propagation. Apply [Ye, Theorem 1](Ye.md) with $uP$ on the markers. Keep representatives and generators of the nonempty answers.

The answers after pinning are only pieces of the desired coset. Take one representative $f$ overall, include the differences $f^{-1}f_i$ for all other representatives and the right groups in each answer, and adjoin $L$ on the source. This gives exactly the desired right group. Indeed every comparison in the original restriction differs on the left from some listed comparison by an element of $L'$, which transports back to $L$. Conversely every generator lies in the right group of that original intersection, itself a single coset when nonempty. Handle an empty list by reporting emptiness.

This supplies the strengthened operation for the primitive action on markers. [Roots, Theorem 1](Roots.md) computes $M$ and the comparison coset. The number of nested uses of primitive lifting is bounded by an absolute constant.

## 2. What a false proposal can see

Suppose (1) holds for $H,\Pi$. Any **other** proper $H$-invariant partition $\Delta$ meets $\Pi$ in a Cartesian grid. That is, each block of $\Delta$ meets each block of $\Pi$ in exactly one point. Moreover $H^\Delta$ is primitive.

Indeed the common refinement inside each $\Pi$-block is discrete or universal by (1), with the same case throughout by transitivity. In the universal case $\Delta$ coarsens $\Pi$, impossible by primitivity on $\Pi$. In the discrete case let $K=H_{(\Pi)}$. Every block of $\Delta$ meets each row of $\Pi$ in at most one point. Its support is the set of rows it meets. The $K$-orbit of such a block consists of blocks with identical support, and covers every row of that support by transitivity within each row. Hence the different supports partition $\Pi$ invariantly. Each has size at least two. By primitivity it is all of $\Pi$, giving the grid. On the columns $\Delta$, the group induced by $K$ identifies with its primitive action on any one row. This proves the assertion.

In particular **all** proper $H$-systems can be found by generating the least $H$-invariant equivalence identifying each pair of different vertices, discarding the universal one and removing duplicates. In fact the setwise stabilizer of any column acts primitively on its points because it induces the whole primitive row action there, by using $K$ to restore that column after a given row motion. Thus the column system, like the row system, has no proper nontrivial invariant refinement. This proves completeness of pair generation. There is no need for the more general enumeration in [Maximal](Maximal.md).

## 3. The kernel in the other direction

Fix an alternative system $\Delta$ from Section 2. We must detect a larger group preserving $\Delta$ if this is the true system in the theorem. It would be circular to assume that $H_{(\Delta)}$ already acts primitively on a column. Instead use the following test, valid even for a false proposal.

Form the link graph on columns. Again it is connected or edgeless by $H^\Delta$. If a link has repeated rows or columns then the full partition stabilizer cannot satisfy (1) on $\Delta$, by the proof of Section 1. We need not test that system further. Otherwise we compute
$$
                    L=G_{(\Delta)}
$$
exactly. Without links use independent internal completion on the columns, possible since the setwise column stabilizers in $H$ induce primitive groups there.

Suppose there are links. Put $A=H^\Delta$, $B=K^\Delta$ where $K=H_{(\Pi)}$. Then $B$ is primitive and normal in $A$, and $K$ realizes it without moving rows. The index $[A:B]$ is polynomial by [Guralnick, Maróti and Pyber, Theorem 1.1](https://www.renyi.hu/~maroti/pyber19.pdf#page=2), including the bounded exceptions. Fix a column $j$. Let $A_j,B_j$ be the point stabilizers on columns. The index $[A_j:B_j]$ is the same by transitivity. Enumerate the cosets $rB_j$ in $A_j$ by generators and membership.

Consider the subgroup
$$
          W=\{g\in G:g\Delta=\Delta,\ g^\Delta\in A_j\}.
$$
Its induced action on the **points of column $j$** contains the primitive group induced by the setwise stabilizer of $j$ in $H$. We implement strengthened restricted comparison for this action. One can view $W$ as acting on the graph with column markers constrained to the permitted column group $A_j$. Only self-comparisons are used.

Given any allowed coset on the points of $j$, try the listed representatives as prescribed maps of all column markers. Matching markers are individually named. With the points of $j$ as roots, [Ye, Theorem 1](Ye.md) applies since the link graph is connected and linked rectangles have distinct rows and columns. Every omitted column map can be restored by right multiplication by a lift of $B_j$ in $K$. These lifts fix **each point** of column $j$, since they fix that column and preserve every row. Thus the prescribed root restriction is unchanged. Combine the resulting cosets as in Section 1, adjoining on the right the lifts in $K$ fixing $j$. Consequently the complete intersection with $W$ is obtained.

[Roots, Theorem 1](Roots.md) now recovers $W$. Taking its kernel on columns gives exactly $L$, since the identity on columns belongs to $A_j$. This calculation did not require that any element of $G$ outside $H$ respect the row system.

Check the projections of $L$ on columns. If primitive, use $\langle H,L\rangle$ and $\Delta$ as the inputs of Section 1 to obtain $G_{\{\Delta\}}$. Otherwise the full partition stabilizer fails (1) for $\Delta$, and we skip it. In particular we never skip a system satisfying (1) for the actual full group.

## 4. Verification and comparison

Guess only a canonical subgroup table for $H$, using the [prefix convention](../GraphPrimitiveActions/README.md). Check $H\le G$ and transitivity. Test all pair-generated proper systems for (1) with $H$. Require at least one and choose the first passing $\Pi$ deterministically. Compute the partition stabilizer for it and the stabilizers indicated in Section 3 for every other proper system of $H$. Require every computed group to equal $H$.

On the promise, some true system for $G$ occurs among these systems of $H$. For that system the calculation returns $G$. Thus only the table of $G$ can pass. Conversely its canonical table passes, since every returned stabilizer contains $H$ and lies in $G$. Having recovered both full groups, choose a passing system on the source and try every passing system on the target. Use Section 1 on each matching pair. A genuine comparison transports the chosen system to one of those tried. One success gives the whole coset by the source group, and complete failure proves nonisomorphism. All these steps are deterministic after group verification.

The promise is used to ensure that at least one system belongs to the full group and satisfies (1) for it. If a polynomial-time invariant pair coloring is fixed and we require a system as in (1) whose equivalence is a union of its color classes, the corresponding recognition and both in-domain comparison predicates are in ordinary $\mathsf{UP}$. Indeed test this condition on the pair-generated candidate systems and choose such a system. Its invariance forces the first stabilizer computation alone to return $G$, on arbitrary inputs. This proves the variant. $\square$
