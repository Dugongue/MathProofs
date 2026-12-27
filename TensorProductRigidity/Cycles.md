# Trees characterized by finite subrank and an exact cyclic family

Let $G$ be a finite connected simple graph on at least two vertices. Give each edge a positive integer dimension, place a diagonal two-leg tensor on it and group legs by vertex. Work over the complex numbers. The cut value is the product of the dimensions crossing that cut.

**Theorem.** Subrank equals the minimum cut for every assignment if and only if $G$ is a tree. The same characterization holds for border subrank. On every graph containing a cycle there is a single assignment, with all dimensions greater than one, for which equality fails at every positive power. The ratio to the minimum cut can tend to $3/4$ while the asymptotic subrank still equals the minimum cut.

For a tree, a smallest edge gives an upper bound even for border subrank by flattening. Restrict all edges to that size and keep equal incident labels at every vertex. This realizes the diagonal by connectivity.

For a cycle split its vertices into three nonempty consecutive arcs, and attach remaining vertices one by one to neighboring blocks until exhausted. The three blocks are connected, with edges between each pair. If there are $p$ edges between a given pair, assign positive powers of two with product $q=2^m$, taking $m$ at least the maximum such $p$ over the three pairs. Give each internal spanning-tree edge dimension $q^4$ and other internal edges dimension two. At power $N$ the minimum cut is $q^{2N}$ since a cut splitting a block already crosses an internal tree edge.

Grouping by the three blocks gives the matrix multiplication tensor of side $q^N$ up to nonzero local vectors. By [Kopparty, Moshkovitz and Zuiddam, Theorems 5.1 and 6.1](https://sites.math.rutgers.edu/~sk1233/GR-tensor.pdf), subrank and border subrank there are $\lceil3q^{2N}/4\rceil$. This is an upper bound before grouping, since a grouped diagonal of the same size is obtained from any diagonal by local projections on the grouped legs. The next argument proves sharpness. In particular the strict loss also holds as an upper bound on a simple cycle with every dimension equal to the same $q\ge2$, by grouping arcs without changing internal dimensions.

## Simulation inside a connected block

More generally let the products between pairs be $a,b,c$ and let $M=\max(ab,bc,ca)$. Internal tree dimensions at least $M^2$ suffice. Any grouped restriction to diagonal size $r$ has $r\le M$. For each block carry a pair on every internal tree edge consisting of the entire external input tuple of that block and the intended output label in $[r]$. This fits by the dimension bound. Every vertex enforces agreement of incident tree labels, checks the external coordinates it sees and outputs the proposed label. A designated root also multiplies by the coefficient of the grouped local map for the proposed input and output. In a singleton block apply the grouped map directly. Discard extra internal edges by fixing both ends to one label. For fixed external inputs and a common output within the block there is precisely one consistent internal assignment, carrying the desired coefficient. Thus all grouped diagonal restrictions lift. The bound on tree dimensions persists under multiplication of assignments on the same partition and internal trees.

## Direct sums and polynomial correction

Take finitely many assignments indexed by $i$ with this common partition and common internal trees. For each word $w$ of length $N$, sort the three products $\prod_j a_{w_j},\prod_j b_{w_j},\prod_j c_{w_j}$ as $e_w\le h_w\le l_w$. For the direct sum $T$ the exact answer is
$$
Q(T^{\otimes N})=\underline Q(T^{\otimes N})
=\sum_w\left(e_wh_w-\left\lfloor\frac{(e_w+h_w-l_w)_+^2}{4}\right\rfloor\right).
$$
Indeed each grouped word attains the displayed rectangular subrank by the same theorem and lifts separately. The grouped geometric rank is additive by Lemma 4.3 of that paper and bounds border subrank. Grouping multiple vertices retains a direct sum on the used equal-label subspaces, with other coordinates unused.

Each summand lies between $3e_wh_w/4$ and $e_wh_w$. Thus the smallest-face estimate of *The polynomial correction to tree subrank* applies with columns
$$
(\log(a_i b_i))_i,\quad(\log(b_i c_i))_i,\quad(\log(c_i a_i))_i.
$$
In detail, the sum of $e_wh_w$ is exactly the finite subrank sum for a three-edge path with these log bond columns. If $x$ minimizes $\sum_i\exp x_i$ over their convex hull, $Z=\sum_i\exp x_i$ and $r$ is the dimension of its minimal face, both ranks are $\Theta(Z^N N^{-r/2})$. No claim is made that every assignment on a cyclic graph has this correction.
