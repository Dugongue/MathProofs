# Balanced generalized flow and minimal linkage

For a simple graph with disjoint input and output sets $X,Y$ of size $k$, write $I$ for the other vertices. Its binary mixed matrix is
$$
 P=A[X\cup I,Y\cup I].
$$
Here the diagonal of $A$ is zero. For a separating cut $X\subseteq S\subseteq V\setminus Y$ take the binary rank of $A[S,V\setminus S]$, and let $\lambda(X,Y)$ be the minimum such rank. Call the linkage minimal of order $k$ if $\lambda=k$ and deleting any one member of $I$ lowers $\lambda$.

**Proposition.** Minimality is equivalent to existence of generalized flow in the ordinary XY-plane sense of measurement-based quantum computation on this open graph. It is also equivalent to invertibility of $P$ for every change of the internal diagonal.

The algebraic characterization of generalized flow is due to [Mhalla, Murao, Perdrix, Someya and Turner, Definition 3.5 and Theorem 3.3](https://arxiv.org/pdf/1006.2616). In this balanced setting it says that $P$ is invertible and its inverse, viewed as a correction map with arcs $u\to v$ for entry one in row $v$ and column $u$, is acyclic. Only the internal block can have cycles. The issue addressed here is its equivalence to deletion minimality for separation rank.

**Proof.** Add independent formal variables $z_i$ on the internal diagonal. The generic rank is $|I|+\lambda$. Indeed at a position carrying a fresh independent variable the generic rank is one plus the smaller rank obtained by deleting its row or its column. To see this reduce the block outside that row and column to rank normal form. A variable pivot increases its rank by one, and if the two borders separately increase rank then two independent pivots are available instead. The upper bound follows by deletion. Iterating deletes one side of each internal label and leaves precisely the minimizing cut.

Full separation rank therefore means the determinant polynomial is nonzero. The coefficient of $z_i$, as a polynomial in the other variables, is the generic determinant after deleting vertex $i$. Thus minimality is equivalent to the polynomial being constant one. Multilinearity makes this equivalent to being one on every Boolean diagonal.

For invertible $P$, write $N=P^{-1}[I,I]$. The polynomial is
$$
 \det(P)\det(1+\operatorname{diag}(z)N).
$$
It is constant one exactly when all nonempty principal minors of $N$ vanish. Acyclicity implies this by strict triangularity. Conversely a shortest directed cycle, allowing loops, induces just that cycle, since any extra arc would shorten it. Its principal determinant is one. This proves the claim. $\square$

## What the flow gives for free

An external path cover on open graphs with generalized flow was proved by [Miyazaki, Hajdušek and Murao, Theorem III.4](https://arxiv.org/pdf/1310.4043). In the balanced case a direct parity argument even counts the covers modulo two. Each determinant term corresponds to disjoint directed paths from the inputs to the outputs, possibly together with directed internal cycles. The sum of terms having any cycles is zero. Apply inclusion-exclusion over prescribed cycles. Each compatible nonempty collection removes a nonempty set of internal points and leaves a zero determinant by the constant polynomial above, taking the appropriate coefficient and setting remaining variables to zero. Thus the number of spanning directed path covers from the inputs to the outputs is odd.

The existence of a cover alone gives no uniform choice of its edges in ordinary MSO. The [block theorem](Blocks.md) avoids this choice by producing a different bijection which may ignore graph edges.

## An additional restriction under perturbation

Let $A_0$ be the internal adjacency and let $F$ agree off diagonal with $A_0+E$, where $E$ is symmetric of rank at most $r$. For $U\subseteq I$ and **any** diagonal on $F[U,U]$,
$$
 \operatorname{nullity} F[U,U]\le r+
    \operatorname{rk} A[U,(I\setminus U)\cup Y].
$$
Indeed the rows of $P$ indexed by $U$ are independent for any diagonal. Choose that diagonal so the desired internal block is obtained by adding $E[U,U]$. Deleting the other columns costs at most the displayed exterior rank, and the perturbation costs at most $r$.

Choosing the degree parity diagonal in the graph on $U$ makes every component indicator a kernel vector. In particular after removing any $S\subseteq I$ the number of components of the internal perturbed graph is at most $k+r+|S|$. This relates the linkage constraint to the component bounds studied in [Blumensath and Courcelle, Sections 4–5](https://arxiv.org/pdf/1310.8148). The additive term depends on the terminal order, and the estimate supplies no linear order by itself.
