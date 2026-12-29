# Exact possibilities for rank-width and minimum fork load

Let $G$ be a finite nonempty simple graph. Write $\rho(X)$ for the binary rank of the adjacency matrix from $X$ to its complement. In a subcubic decomposition tree with leaves $V(G)$, an edge has the rank of its cut and a degree-three vertex has **load** equal to the sum of its three incident ranks. We use the rooted binary convention of [Kalampakas, Sections 6–7](https://arxiv.org/abs/2610.10800). This amounts to inserting a root on one edge and counting twice that edge's rank at the root. A single vertex has both parameters zero. Write $w(D),\ell(D)$ for the largest rank and load in a decomposition $D$, and set
$$
 k=\mathrm{rw}(G)=\min_D w(D),\quad L=\ell^\star(G)=\min_D\ell(D),
 \quad d^\star(G)=\min_D\max\{\ell(D)+1,2w(D)+2\}.
$$

**Theorem.** The complete list of possible pairs $(k,L)$ is
$$
 (0,0),\quad (1,2),\quad
 (k,2k+t)\ \ (k\ge1,\ 1\le t\le k),\quad
 (k,2k)\ \ (k\ge4\text{ even}).
$$
All positive-width pairs occur for connected graphs. For every pair on this list the examples below attain both minima in the same tree. In fact for every graph the optimized profile bound is $d^\star=2k+2$ if $L=2k$, and $d^\star=L+1$ if $L>2k$ and some load-minimizing tree has width at most $(L-1)/2$. The examples in the theorem satisfy these respective formulas.

The parameter $d^\star$ bounds the Weisfeiler–Leman dimension by the identification theorem of Kalampakas, who also proves the sandwich $2k\le L\le3k$, gives the rank-two classification and establishes profile inequalities. The classification here concerns decompositions. In particular $L=3k$ for arbitrarily large $k$ rules out reducing the upper coefficient in the fork-load estimate alone. It gives no corresponding lower bound on the actual dimension.

## 1. The endpoint forces a balanced junction

For disjoint $U,V$, row subadditivity gives $\rho(U\cup V)\le\rho(U)+\rho(V)$. Thus $2w(D)\le\ell(D)$, by looking at a fork incident to a widest edge, or at the root if necessary. Conversely $\ell(D)\le3w(D)$. One may suppress the root when there are at least three leaves, since the two other incident ranks at a neighbor sum to at least the rank of the suppressed edge.

Suppose $k\ge2$ and $L=2k$. Choose among trees of load $2k$ one minimizing the number of edges of rank $k$, after suppressing the root. Its width must be $k$. Both ends of a rank-$k$ edge are internal because a singleton has rank at most one. The four hanging trees have cut ranks
$$
 a\le b,\qquad c\le d,\qquad a+b=c+d=k
$$
by subadditivity and the load bound. Regroup the two smaller branches against the two larger ones. The new central rank $r$ is at most $a+c\le k$, and the two new loads are at most $2k$, since $b+d+r\le b+d+a+c$. All other edge ranks and loads at other vertices are unchanged. Thus $r=k$ by minimality. It follows that
$$
 a=b=c=d=k/2.
$$
The same argument shows that **all three** pairings of the four branches have rank $k$.

For $k=2$ each branch has rank one. On each branch take the unique nonzero vector spanning the column space of its external adjacency matrix. Every block between two branches $i,j$ is a scalar $s_{ij}=s_{ji}$ times the outer product of the corresponding vectors, including the possibility of zero. Thus each two-against-two cut has the rank of the associated two-by-two scalar matrix. Its determinant is the sum of two of the three quantities
$$
 s_{12}s_{34},\qquad s_{13}s_{24},\qquad s_{14}s_{23}.
$$
All three cuts being nonsingular would require three distinct elements of the binary field. This excludes $k=2$ and proves the necessary restrictions. The edgeless graph and a single edge give $(0,0)$ and $(1,2)$.

## 2. Three parts realize every positive excess

For $k\ge2$ and $1\le t\le k$ take three independent parts $A,B,C$. The first two each consist of all nonzero vectors of $\mathbf F_2^k$, the third of all nonzero vectors of $\mathbf F_2^t$. Embed the last space into the first $t$ coordinates of $\mathbf F_2^k$. Between different parts use dot product one for adjacency. The graph is connected, since the nonzero linear functionals in the first two parts have intersecting nonempty one-sets in the opposite part, and every vertex of the third part has a neighbor. For $k=t=1$ this construction gives a triangle, with the desired pair.

Join three rooted binary trees for the parts at one vertex. Within each part use a comb, with one singleton child at every fork. Every subset of a part has cut rank at most its ambient dimension. Thus the width is at most $k$, and the load is at most $2k+t$, including the internal comb loads of at most $2k+1$.

For the lower bounds take an arbitrary decomposition. For each part $P$ choose a centroid $v_P$ of its leaf set. This is a tree vertex such that each component on deleting it holds at most half the leaves of $P$. It exists by walking toward a strict majority while possible. The part sizes are odd. Consequently the side containing $v_P$ at any edge has more than half of $P$ and spans its full vector space. Here we use that a proper subspace in dimension $h$ has at most $2^{h-1}-1$ nonzero elements.

If $v_A=v_B$, delete that vertex, writing $A_i,B_i$ for the intersections with its three branches. In the cut of branch $i$ the opposite side spans both full spaces. Using only the first two parts, the crossing matrix therefore has rank at least
$$
 \dim\langle A_i\rangle+\dim\langle B_i\rangle .
$$
For either part the three sizes $n_i$ sum to $2^k-1$ and are each at most $u=2^{k-1}-1$. The product of $n_i+1$ is minimized at $(u,u,1)$ up to permutation, by transferring one unit from a smaller positive entry to a larger one below the cap. Since a span containing $n_i$ distinct nonzero vectors has dimension at least $\log_2(n_i+1)$, the three dimensions sum to at least $2k-1$. Thus the load is at least $4k-2\ge 2k+t$. For width, this implies width at least $k$ since $4k-2\ge3k$.

If $v_A\ne v_B$, every edge on their connecting path has rank at least $k$ using just $A,B$. Let $v$ be the median of the three centroids, the common vertex of their three pairwise paths. We show that its load is at least $2k+t$.

* Suppose $v=v_A$, allowing $v_C=v_A$. The branch toward $v_B$ has rank at least $k$. In each of the other two branches the rows from $A_i,C_i$ have rank $\dim\langle A_i\rangle+\dim\langle C_i\rangle$ on the opposite $A,B$ columns, since these span both spaces and the $A$ columns first detect the $C_i$ contribution. Together those two branches contain strict majorities of both $A$ and $C$. Their ranks sum to at least $k+t$. The case $v=v_B$ is identical after exchanging the first two parts.
* If $v$ differs from all centroids, its three directions contain the three centroids separately. The corresponding ranks are at least $k,k,t$, by testing one full part against another on the opposite side.
* Otherwise $v=v_C$ is interior to the path between $v_A,v_B$. The branch toward $v_A$ has rank at least $k+\dim\langle C_i\rangle$. Indeed test its $A,C_i$ rows against the opposite $B,C$ columns. On their spans the map is $(x,z)\mapsto(x+\iota z,\pi x)$, where $\iota$ is the embedding of the $t$-space and $\pi$ projects to its first $t$ coordinates. This is injective since $\pi\iota=1$. The branch toward $v_B$ has the symmetric bound. The third branch contributes at least $\dim\langle C_i\rangle$ by testing on $A$. The three $C_i$ spans together generate dimension $t$.

This proves the two minima exactly.

## 3. Four paths realize the remaining endpoint

Set $k=2h$ with $h\ge2$. Choose a binary $h$ by $h$ matrix $S$ such that $S$ and $I+S$ are nonsingular, for instance multiplication by an element outside the prime field in $\mathbf F_{2^h}$ expressed in a binary basis.

Take four disjoint paths $A_1,A_2,B_1,B_2$ of the same odd order $m$ with
$$
 m>4(2k+1)h.
$$
On each path label consecutive vertices by the $h$ standard unit vectors cyclically, starting with the first. Between $A_i$ and $B_j$ use the bilinear test $x^\top M_{ij} y=1$ for adjacency, where
$$
 (M_{ij})=
 \begin{pmatrix}
 I&I\\ I&S
 \end{pmatrix}.
$$
There are no other edges. This graph is connected. Every pairing of two whole paths against the other two has rank $2h$. For the displayed pairing subtract the first block row from the second and use invertibility of $I+S$. For the two mixed pairings use invertibility of each individual block. These conclusions hold also on subsets of the paths whenever each selected subset contains all basis labels.

Use the displayed pairing as central edge and a comb in consecutive path order for each path. Whole paths have rank $h$. At every cut inside a comb the path prefix has external rank at most $h$ outside the path and at most one across the single internal path edge. The comb loads are at most $2h+3\le4h$. At the two central forks the load is $4h$. Thus the width is at most $2h$ and the load at most $4h$.

To see why all decompositions have width at least $k$, we may assume width at most $k$. On any one path an edge cut changes sides at most $2k$ times along that path. Indeed the crossing path edges form a disjoint union of paths, with a matching of size at least half their edge count. The associated square submatrix is nonsingular since a forest has at most one perfect matching. This submatrix is taken only on the vertices of that one path. Thus each side occupies at most $2k+1$ intervals on the path. Whenever a side holds at least a quarter of its vertices, one such interval contains all $h$ basis labels.

Choose one centroid for each path. If some edge separates the four centroids two against two, each of the four majority subsets contains every label, giving rank at least $k$. Otherwise choose a centroid $v$ of the multiset of the four centroids, giving weight one to each occurrence. Every component after deleting $v$ contains at most one centroid, since two would give a two-against-two edge. Thus some path centroid is $v$ itself. Path centroids are internal tree vertices because $m>2$.

For a path centered at $v$, at least two branches there contain at least a quarter of that path, since none contains more than half. For a path centered elsewhere, mark only the branch toward its centroid, which contains a strict majority. Counting the branches just specified for all four paths gives at least five incidences on three branches. Choose a branch with at least two incidences, and two paths marked there, including the unique path centered strictly in that branch if there is one. In the other two paths the complement of this branch holds a strict majority. We have again found a cut with all basis labels present on the prescribed sides of a two-against-two pairing, hence of rank at least $k$. This proves the width lower bound. The general sandwich now gives minimum load $2k$.

## 4. Comparison with canonization

The deterministic canonization result for rank-width of [Siebertz, Theorem 1.1](https://doi.org/10.5281/zenodo.25768006) uses the binary rank of a cut as its parameter. The graphs above separate that parameter from the best fork load at exactly the same width, even on connected graphs. They illustrate why estimates on one cut and estimates using three simultaneously retained interfaces can give different numerical parameters. The examples do not impose a running-time lower bound on canonization.
