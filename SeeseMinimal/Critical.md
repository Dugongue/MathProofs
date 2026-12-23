# Deleting an arbitrary pivot complement in a minimal-witness search

All graphs are finite and simple. All matrices and vectors are binary. MSO is ordinary monadic logic of vertex sets, allowing fixed finite copying and finitely many unary parameters. Universality means MSO transduction of all nonempty finite simple graphs. We use [one-sided parity](../SeeseOneSided/Operators.md), including its common cut tree argument, and the definable decomposer of [Siebertz, Theorem 2.2](https://arxiv.org/abs/2611.36387).

## A reduction to a principal submatrix

Suppose a class admits a fixed MSO transduction producing selected graphs with adjacency matrices $A$ on $V$ of unbounded rank-width. The original graphs or induced subgraphs can be used. We may use the ambient structures, with unary parameters, for additional tests. Assume a fixed MSO test $F(x,y)$ on pairs of subsets of $V$ defines, on the selected assignments, a linear subspace containing every $(x,Ax)$. This is the enclosure condition of [the earlier defect criterion](../SeeseBoundaries/Logic.md). Put
$$
 K=\{y:F(0,y)\}.
$$
Choose **any** $R\subseteq V$ such that restriction maps $K$ isomorphically onto the full vector space on $R$. Such sets exist by taking independent coordinate rows of a basis matrix. The choice may depend on the graph, and the assignment need not be logically recognizable.

**Theorem.** If the selected principal graphs $A[R,R]$ have bounded rank-width, the original class is universal. In particular its ordinary MSO theory is undecidable. There is no bound on $\dim K$, on the fraction of positions in $R$, or on the weights of words in $K$.

Equivalently, in the absence of universality, for every fixed test and every fixed bound $t$, the ranks in the sense of rank-width of all selected graphs having even one such principal graph of rank-width at most $t$ are uniformly bounded. This follows by applying the theorem to that subfamily of assignments, always retaining the original ambient class for the conclusion.

## Proof

Use zero padding for matrices on subsets. Let $P$ be the diagonal projection to $R$ and $C=PAP$. Let $B$ be the linear operator sending $x$ to the unique member of $K$ agreeing with $x$ on $R$. Thus $BP=B$, $PB=P$. Put $N=(I+B)A$.

Both $B$ and $N$ have simultaneously MSO-testable graphs. For $Bx$ test membership in $K$ and agreement on $R$. For $Nx$ test $F(x,y)$ and zero on $R$. Indeed the fiber is precisely $Ax+K$ by linearity and containment, and its unique member vanishing on $R$ is $Ax+BAx$. Both tests use the same unary mark $R$.

Symmetry gives the identity
$$
 A=N+B N^\top+B C B^\top.
$$
To verify it, expand $N=A+BA$ and $B N^\top=BA+BAB^\top$, and use $BCB^\top=BAB^\top$. No test for a transpose or for multiplication by $C$ is presumed.

Assume nonuniversality. There is a common subcubic leaf tree on $V$ bounding both directional cut-ranks of $B,N,C$ by a uniform constant $w$. Here are details of the simultaneous assertion. Bounded rank-width implies bounded clique-width by Oum and Seymour, *Approximating clique-width and branch-width*, JCTB 96 (2006), 514–528. The graph of $C$ adds only isolated vertices to the chosen principal graph and is MSO-definable using the mark $R$. Use the cited decomposer to obtain bounded-width expression trees for these graphs, with leaf origins. On the enlarged domain retain unary syntax tags, the original vertices, the two operators extended by zero, and the directed relations from nodes to their parents and leaves to their origins. The added relations have outdegree at most one and so are MSO-testable as binary linear maps. All are on fixed finite copies.

By the common cut tree argument of the one-sided theorem, the directed structures thus obtained are MSO images of finitely labeled trees. Otherwise the input already transduces all graphs. In particular any fixed MSO graph interpretation of them has bounded clique-width. The graph of $C$ is recoverable from the expression trees by MSO evaluation. For a pair of leaves, track their presence, construction colors and adjacency bit at every node using finitely many states, checking transitions locally. Their origins identify the desired pair of original vertices.

To see explicitly that this gives a common cut tree, interpret an undirected graph with seven copies of $V$, one central copy and a row and column copy for each of the three matrices. Join each peripheral copy of each vertex to its central copy. Between the corresponding row and column copies put the entries of each matrix. This is an MSO interpretation, hence has bounded rank-width, say at most $q$. Restrict a rank decomposition to the central leaves, suppressing degree-two nodes. Every resulting cut extends to one of the original cuts. For any particular peripheral copy, at most $q$ positions on each side have their counterpart across the original cut, since these edges between that copy and the center form an identity submatrix. Thus a directed matrix cut between the central sides is, after removing at most $q$ rows and $q$ columns, a submatrix of an original cut. Its rank is at most $3q$, in either direction. This proves the simultaneous assertion. Domains of size below two are immaterial.

For any split $S,T$ and matrices $U,W$, the block $(UW)[S,T]$ is
$$
 U[S,S]W[S,T]+U[S,T]W[T,T].
$$
Its rank is bounded by the sum of the two corresponding directed cut-ranks. Transposing exchanges directions. The identity for $A$ now bounds its rank on each cut of the common tree by $w+2w+3w=6w$, contradicting unbounded rank-width. This proves the theorem. The undecidability implication uses finite satisfiability as in the one-sided theorem. No transfer of decidability to an arbitrary subfamily is used.

## Concrete deletion rules

For a definable family of pairs $(u,Au)$, impose all tests $u^\top y=(Au)^\top x$. These are available when both supports admit local MSO orders using fixed formulas with fresh unary parameters for each support. Verify each order and alternate bits along the selected positions. Then $K$ is the annihilator of the span of the first coordinates. It suffices that the columns outside $R$ give a basis of the column space of the matrix whose rows are the checks $u^\top$. Indeed one can solve uniquely for all those outside coordinates given the values on $R$. More generally any independent collection of such columns may be deleted if the remaining principal graph has bounded rank-width. Extend the collection to a column basis and take a further induced subgraph, using monotonicity of rank-width under deleting vertices.

In particular, join two vertices whenever the symmetric difference of their neighborhoods is locally orderable by a fixed formula. Take checks $u=e_i+e_j$ on these pairs. Membership in $K$ means being constant on every connected component of this auxiliary graph. Thus one may keep exactly one arbitrary vertex per component, even for unboundedly many components. Bounded rank-width on the retained graph suffices for universality of the ambient class.

A further application permits simultaneous deletion by a triangular system. For each deleted vertex $v$ suppose an available check contains $v$ and every other deleted vertex it contains comes later in some common order of the deleted vertices. The corresponding square restriction is unit triangular, proving independence. Neither that order nor the chosen list of checks has to be named in the logic. Only the common family and its tests must be definable. The checks refer to the original witness throughout. A difference small only after earlier deletions need not be testable there.

These rules preserve unbounded width under nonuniversality for each fixed reduction. They do not give a bound uniform over an unbounded iteration of different tests, or show that all high-width witnesses admit a reduction to a bounded-width principal graph.
