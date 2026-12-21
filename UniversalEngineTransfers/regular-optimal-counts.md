# Counting maximum codes on regular bipartite graphs of prescribed girth

**Theorem.** Fix integers $d\ge3$ and $g\ge3$. For a connected simple $d$-regular bipartite graph $X$ of girth at least $g$, a largest independent set of the strong product $P_4\boxtimes X$ has exactly $|V(X)|$ vertices. Counting these largest sets is #P-complete under polynomial-time Turing reductions. More specifically, counting all independent sets of an arbitrary finite simple graph reduces to a *single* such count and polynomial-time arithmetic.

The proof also gives the same single-count reduction to counting all independent sets of $X$ alone. We write $i(H)$ for the number of independent sets of $H$, including the empty set. Counting independent sets is #P-complete even on bipartite graphs, by complementation of vertex covers and the theorem of [Provan and Ball](https://epubs.siam.org/doi/10.1137/0212053).

## From optimal codes to all independent sets

Write $l$ for the size of either side of $X$. Hall's theorem and repeated removal of perfect matchings decompose its edges into perfect matchings. In the strong product, an independent set has independent fibers in the path. Fibers over adjacent vertices of $X$ must be disjoint and anticomplete, hence together have at most two elements. Summing over a perfect matching gives the bound $2l$, attained by putting a fixed nonedge of the path over one whole side of $X$. Maximum size is equivalent to equality on every edge, since every edge lies in a perfect matching.

Form a target graph on the independent subsets of $P_4$ with edges joining disjoint anticomplete sets with combined size two. This is the disjoint union of a star with three leaves and another $P_4$. Indeed the empty set pairs with the three maximum pairs and singletons induce the complementary path. Maximum codes correspond bijectively to homomorphisms from $X$ to this target. The star contributes $2\cdot3^l$. In either orientation of the path target, only one pair across the sides is forbidden. The vertices assigned one of the two labels of this forbidden pair form an arbitrary independent set, which determines the assignment. Thus the count is

$$
2\cdot3^l+2i(X).
$$

Membership in #P follows by checking a guessed subset against the explicit optimum and the edge condition.

## A graph with two deficient vertices

Choose a finite connected simple $d$-regular bipartite graph of girth at least $g$ with an automorphism reversing a marked edge. For completeness start with $K_{d,d}$. From a graph $B$ construct the cover on $(v,s)$ with $s$ a binary vector indexed by the edges of $B$. Along each edge $e$ toggle its coordinate. Any cycle projects to a closed walk without immediate reversal, including at the join. Such a walk has length at least the girth of $B$, with equality only for a shortest cycle. A shortest cycle cannot lift closed because each of its coordinates is toggled once. An edge-reversing automorphism lifts by permuting the coordinates and translating by the marked coordinate vector, so as to reverse the lift from vector zero across the marked edge. Retain the component of that lift. Iterating raises the girth to the desired value.

Delete the marked edge, obtaining $D$ with terminals $u,v$ in opposite parts, each of degree $d-1$. The graph remains connected, since the union of the marked edge's perfect matching with another perfect matching puts it on a cycle. The distance between the terminals is at least $g-1$. With row and column indices $0,1$ prescribing absence or presence of $u,v$, the counts of independent sets in $D$ form a symmetric matrix

$$
P=\begin{pmatrix}a&b\\ b&c\end{pmatrix}.
$$

All entries are positive. We claim $ac<b^2$. Compare pairs of independent sets $(I,J)$ with both terminals in $I$ alone against pairs with $u$ in $I$ alone and $v$ in $J$ alone. Whenever the terminals lie in different components of the graph induced by the symmetric difference, swapping the memberships in the component of $v$ exchanges these two families bijectively. There are no edges from that component to $I\cap J$. When the terminals lie in the same component they must have opposite memberships by path parity. This occurs for the pair of full color classes in the second family, giving strict inequality.

## Replacing an edge

The interaction on two membership indicators joined by an edge is

$$
M=\begin{pmatrix}1&1\\1&0\end{pmatrix}.
$$

Insert $r\ge1$ disjoint copies of $D$ in series between two old endpoints, joining successive terminals by edges and the two end terminals to their respective old endpoints by edges. Summation over all inserted vertices gives the effective interaction
$$
K_r=M(PM)^r .
$$

By Cayley–Hamilton, $(PM)^r=\alpha_r I+\beta_r PM$ with integer coefficients. Since $PM$ has positive entries and positive determinant, its eigenvalues satisfy $\lambda_1>\lambda_2>0$ by the quadratic formula. Consequently

$$
\beta_r=\frac{\lambda_1^r-\lambda_2^r}{\lambda_1-\lambda_2}>0,\qquad
\alpha_r=-\lambda_1\lambda_2\frac{\lambda_1^{r-1}-\lambda_2^{r-1}}{\lambda_1-\lambda_2}.
$$

The diagonal matrix
$$
E=MPM-(a+b)M=\operatorname{diag}(b+c,a)
$$
enforces equality with a positive weight. We have $K_r=\beta_r(E+z_r M)$, where, putting $s=\lambda_2/\lambda_1$,

$$
z_r=a+b+\frac{\alpha_r}{\beta_r}
=a+b-\lambda_2+(\lambda_1-\lambda_2)\frac{s^r}{1-s^r}.
$$

In lowest terms $z_r=p_r/q_r$ with positive integers $p_r,q_r$. Indeed the limit $z_*=a+b-\lambda_2$ is positive since the smaller eigenvalue lies strictly below the first diagonal entry of $PM$.

The numerator $p_r$ grows at least exponentially for large $r$. Let $f$ be the characteristic polynomial of $PM$ evaluated at $a+b-z$. This is an integer quadratic with root $z_*$ and other root strictly smaller. Thus $f(z_r)\ne0$, and for constants depending only on $D$,

$$
q_r^{-2}\le |f(z_r)|\le C |z_r-z_*|\le C' s^r.
$$

This gives the claim since $p_r\ge z_*q_r$. The rational numbers $z_r$ are supplied by the integer recurrence for $\alpha_r,\beta_r$ with bit lengths $O(r)$. No approximation of an eigenvalue is needed.

## A regular bipartite graph encoding arbitrary input

It suffices to start with a connected simple graph $F$ with $n$ vertices and $m\ge1$ edges. An arbitrary nonempty input becomes such a graph by adding a universal vertex, increasing its independent-set count by exactly one. The empty input has known count.

Take a positive repetition number $t$. For each vertex $w$ of $F$ introduce $t\deg(w)$ pairs of sites, each pair with a left and a right site, indexed by incident edge and repetition. For each edge $wy$ and repetition use the corresponding pairs to join the left site of $w$ to the right site of $y$ and the right site of $w$ to the left site of $y$. These ordinary edges form a perfect matching. This step allows either parity of cycles in $F$.

Within the sites of each $w$ add an alternating cycle through all its sites, using two parallel edges if there is just one pair. Add $d-3$ further copies of the matching between paired sites there. Call these internal edges. This gives a connected bipartite $d$-regular multigraph. There are $e_w=(d-1)t\deg(w)$ internal edges for $w$, and $e=2m(d-1)t$ in total.

Let $Z(z)$ be the sum over all binary assignments to sites of the product of edge entries, using $M$ on ordinary edges and $E+zM$ on internal edges. This is an integer polynomial of degree at most $e$. At zero all sites of each vertex must agree. Hence, writing $h(S)=\sum_{w\in S}\deg(w)$,

$$
Z(0)=\sum_{S\text{ independent in }F}
 (b+c)^{e-(d-1)t h(S)}a^{(d-1)t h(S)} .
$$

Put $A=\max(a,b+c)$ and $B=\min(a,b+c)$. If $A=B$ take $t=1$ and $i(F)=Z(0)/A^e$. Otherwise choose $t=O(n)$ so that $x=(A/B)^{(d-1)t}>2^{n+1}$. Then $Z(0)/B^e$ is the value at $x$ of a polynomial of degree at most $2m$ with nonnegative integer coefficients summing to $i(F)\le2^n$. The exponents are $h(S)$ or $2m-h(S)$ according to which weight is larger. Starting at degree $2m$, divide the current remainder by the current power of $x$ and take the floor. This gives the coefficient exactly because all lower terms after division sum to at most $2^n/x<1$. Subtract this term and repeat. Thus $Z(0)$ determines the desired count with rational arithmetic.

## Extracting the constant coefficient from one graph

Choose $r$ with $p_r>2^n A^e$, possible with $r=O(n+e)$ by the growth estimate. Replace each internal edge by its own chain of $r$ copies of $D$, leaving the ordinary matching in place. The result $X$ is simple, connected, bipartite and $d$-regular. Each deficient terminal gains one edge. The two terminals are in opposite parts so that the bipartition extends along each chain. Parallel internal edges now have separate interiors. A cycle within a single copy has length at least $g$. Any other cycle must traverse a whole copy between terminals, since the unchanged edges form a matching and each copy has just two external links. This gives length at least $g$ as well.

Summing independently along the chains gives $i(X)=\beta_r^e Z(p_r/q_r)$. Consequently
$$
q_r^e i(X)/\beta_r^e
=q_r^e Z(p_r/q_r)
\equiv q_r^e Z(0)\pmod{p_r}.
$$

Here the division on the left is exact integer division before taking the residue. The factor $q_r^e$ is invertible modulo $p_r$, and $0\le Z(0)\le2^n A^e<p_r$. This determines $Z(0)$ exactly. The graph has size polynomial in the input, since $D$ is fixed and $e,r$ are polynomially bounded. All powers, counts and rational remainders above have polynomial bit length, and the required $r$ can be found by testing consecutive recurrence values. The one count in the theorem now follows from the first formula. $\square$
