# Partial equations and arbitrary surviving coordinates

A complete presentation of adjacency by [linear systems](Span.md) is unnecessary. We give a reduction that applies when many coordinates remain free. It extends the [principal submatrix reduction](../SeeseMinimal/Critical.md) to spaces that need not have MSO membership tests.

**Theorem.** A fixed ordinary vertex-set MSO transduction of a host supplies selected simple graphs of unbounded clique-width, with adjacency matrix $A$ on $V$. Suppose a space $F$ on two copies of $V$ has a fixed description by the operations and generators of the span theorem and contains every $(x,Ax)$. Define
$$
 K=\{y:(0,y)\in F\}.
$$
For each graph choose any $R\subseteq V$ such that restriction maps $K$ isomorphically to the full coordinate space on $R$. If the principal graphs on these sets have uniformly bounded clique-width, the host MSO-transduces all finite graphs.

Neither the dimension of $K$ nor the size of $R$ is bounded. One can further replace the bounded-width hypothesis by the existence of a span-theorem description of the graph of the padded principal operator. It suffices to find one suitable choice per instance. No definable choice is required.

**Proof.** Assume nonuniversality. Use a unary mark for $R$ and write $P$ for its diagonal projection. Put $C=PAP$. In the bounded-width case the padded graphs of $C$ have bounded clique-width as well, since padding adds isolated vertices. They are MSO-transduced from the host with the mark. By the construction of [the equivalence theorem](Equivalence.md) the graph of $C$ therefore has the required description. The decomposition transduction on this selected graph is composed with the original one, so all new coordinate sorts are still available on boundedly many copies.

Define $B$ to send $x$ to the unique member of $K$ agreeing with $x$ on $R$. Its graph is expressible by the allowed operations. Restrict the first coordinate of $F$ to zero to obtain $K$ on the second, supply a free first coordinate, and intersect with equality on the marked coordinates. We have $BP=B$ and $PB=P$. Define $N$ by requiring $(x,Nx)\in F$ and $PNx=0$. Since the fiber of $F$ over $x$ is exactly $Ax+K$, existence and uniqueness hold and $N=A+BA$. Again only intersection with a coordinate subspace is required.

Now
$$
 A=N+B N^\top+B C B^\top .
$$
Indeed $A$ is symmetric, $B N^\top=BA+BAB^\top$ and $B C B^\top=BAB^\top$ by $BP=B$. All unwanted terms cancel. The graph of the transpose is the orthogonal complement with the slots exchanged. Graphs compose by intersecting their constraints on common intermediate coordinates and projecting. For addition the constraint $z=x+y$ is given by one three-coordinate equation at each position. Its equation family has the allowed description by ordered lists of at most three singletons. Moving a space to a fresh copy uses equality, free coordinates and projection. Thus the right hand side gives an allowed fixed description of the graph of $A$. The span theorem contradicts unbounded clique-width.

## A spanning criterion for deletion

For a concrete application suppose the graph admits generators $(u,v)$ on two tagged sorts, given in the format of the span theorem, satisfying $v=Au$. They can range over an unnamed family. Take $F$ to be the orthogonal complement of the span of the swapped pairs $(v,u)$. By symmetry it contains the graph of $A$. Now $K$ is the annihilator of the span of the $u$ vectors.

Make a matrix whose rows are all these $u$ vectors. Delete any set of positions indexing linearly independent columns of this matrix. If the remaining principal graphs have bounded clique-width, the host is universal. Indeed extend the deleted columns to a column basis. Arbitrary values on the positions outside that basis extend uniquely to a vector in the kernel by solving on the basis columns. Thus the outside positions form a valid $R$ and taking a further induced subgraph preserves the width bound.

For instance, let a definable graph on the vertices join pairs for which we supply the difference of their adjacency rows. Suppose the resulting difference words are constant on membership patterns of individually orderable lists from one stable family, as in [the span theorem](Span.md). The two-element source supports use singleton lists. In this case $K$ consists exactly of vectors constant on connected components. Any transversal of components is an information set. In particular a transversal inducing an edge-stable graph class suffices, since under nonuniversality its clique-width is bounded by [the stable theorem](../SeeseOverlap/Stable.md). Neither the number of components nor the number of distinct differences is restricted.

The reduction uses a fixed description of the equations on the original graph. A succession of tests available only after earlier deletions would require a separate justification if its length were unbounded.
