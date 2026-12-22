# Simultaneous orbit sums for the last query

Let an increasing Boolean predicate on a finite set of bits be evaluated by a correct deterministic decision tree. At a reached node, let $U$ be the nonempty set of remaining bits and $f$ the predicate after fixing the transcript. Identify an assignment with the subset of present bits. For graph properties these bits can be the unqueried pairs. No symmetry of the tree is needed.

Suppose a finite abelian group $A$ permutes $U$ preserving $f$. For $g\in A$ let $\mathcal O_g$ be the cycles of its permutation, including singletons. Define

$$
s(g)=\sum_{I\subseteq\mathcal O_g}(-1)^{|I|}
       f\left(\bigcup_{O\in I} O\right),
\qquad
c_\chi=\frac{1}{|A|}\sum_{g\in A}\overline{\chi(g)}s(g)
$$

for each homomorphism $\chi:A\to\mathbb C^\times$.

**Theorem.** All $c_\chi$ are integers. For each answer separately at least

$$
B=\sum_\chi |c_\chi|
$$

distinct assignments extending the transcript force queries to every original bit. This bound dominates $\max_g |s(g)|$. On disjoint blocks with independent group actions, $B$ multiplies for both conjunction and disjunction of the block predicates.

**Proof.** Write $D$ for the downward closed family of rejected subsets of $U$. Use the augmented simplicial chains over $\mathbb C$, indexed by face size. The empty face, when present, is in degree zero. A face is an oriented list, alternating under permutation, and the boundary deletes one entry at a time with alternating signs starting with plus. Two deletions in opposite orders cancel. Write $H_j$ for the homology in degree $j$.

We recall the evasive-face argument of Jonsson. After suppressing repeated queries and pruning nodes with constant answer, the number of full-query rejections of size $j$ is at least $\dim H_j(D)$. Indeed on zero bits this follows by inspection. On positive numbers of bits the constant cases are acyclic, since the void family has zero chains and a simplex contracts by prepending a fixed vertex, with repetitions read as zero. Otherwise the first query $v$ splits the problem into families $D_0,D_1$ on the remaining bits according as $v$ is absent or present. The chains avoiding $v$ form the chains of $D_0$, and the quotient, by writing $v$ first, is the chains of $D_1$ shifted up one degree with negated differential. Thus

$$
\dim H_j(D)\le \dim H_j(D_0)+\dim H_{j-1}(D_1).
$$

Indeed a cycle projecting to a boundary can be adjusted by the boundary of a lift to lie in the subcomplex. Induction gives the count since a present first bit adds one to the size. Each full rejection in the pruned tree has a distinct full acceptance as sibling, since its parent is nonconstant. The original tree queries at least these same bits on each such assignment.

On chains, $g$ acts by permuting the list entries. Its alternating trace is a sum over fixed faces. Each included cycle of length $l$ contributes $(-1)^l$ from degree and $(-1)^{l-1}$ from orientation, giving one minus sign per cycle. Since the unrestricted alternating sum over cycle choices vanishes, the trace with alternating signs on rejected faces equals $-s(g)$.

The commuting finite-order operators are simultaneously diagonalizable. Indeed each satisfies a polynomial $X^m-1$ with simple roots and the other operators preserve its eigenspaces, so successive decompositions suffice. Joint eigenvalues define characters. The boundary respects each character space. In its alternating dimension sum, the dimensions of boundaries cancel between adjacent degrees, leaving the alternating homology dimensions. Consequently

$$
-s(g)=\sum_\chi \chi(g)\sum_j(-1)^j\dim H_j(D)_\chi.
$$

A nontrivial character sums to zero by translating by an element where its value differs from one. Applying this to ratios of characters gives $-c_\chi=\sum_j(-1)^j\dim H_j(D)_\chi$. Taking absolute values and summing now gives $B\le\sum_j\dim H_j(D)$, while the displayed expansion gives $|s(g)|\le B$.

For conjunction the cycle choices split independently and their signed sums multiply. For disjunction use complementation of the conjunction of the complements, since each complement negates its signed sum on a nonempty block. Every character of a direct product factors into the characters of its factors. Thus the coefficients multiply up to a common sign and their absolute sums multiply. This proves the theorem.

## A sharp exponential separation

Fix a graph on six vertices consisting of disjoint cliques of sizes two and three and an additional vertex adjacent to all five. Query vertex membership in a set and accept if it contains both ends of some edge. Rotate the triangle by $C_3$, fixing the other vertices.

The rejected subsets are the empty set, six singletons and six pairs meeting both cliques once. Their signed sum at the identity is $1-6+6=1$. For either nonidentity rotation the invariant rejected sets are the empty set and three singletons, with sum $1-3=-2$. Thus $s$ has values $(-1,2,2)$, giving coefficients $1,-1,-1$ and bound $3$.

Take the disjoint union of $r\ge 1$ copies with independent rotations. Acceptance is disjunction, so at least $3^r$ inputs of each answer force all $6r$ queries. In contrast, even allowing the signed sum over orbits of **any subgroup** of the specified $C_3^r$, its magnitude is at most $2^r$. On each copy the subgroup projects trivially or onto $C_3$, and the orbits on the union are exactly the separate orbits of these projections. The disjunction formula therefore gives a product of magnitudes one or two.

For sharpness, first query the universal vertex of one copy. If present, test for any other present vertex, stopping at the first. This gives exactly one full rejection and one full acceptance on that branch. If absent, test the two-clique for both vertices present, stopping that test at the first absence. If both are present accept, otherwise test the triangle for at least two present vertices, stopping as soon as determined. To reach full depth on this branch the two-clique answers must be present then absent and the first two triangle answers must disagree. This gives two full inputs of each answer. Finally test the copies successively until acceptance. Every earlier copy must reject at full depth and the last must use full depth, giving exactly $3^r$ of each answer.

The example concerns membership queries on a fixed graph. The bound also applies directly to adjacency queries whenever the remaining pairs carry the indicated symmetries.
