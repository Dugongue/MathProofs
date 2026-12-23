# Undirected cut-rank across locally described layers

Let $V_0,\ldots,V_m$ be disjoint supplied blocks with individual names as in [the linear transfer theorem](Linear.md). Suppose there are binary matrices $A_i$ from the coordinates of $V_i$ to those of $V_{i+1}$. Assume the tests $y=A_i x$ and $z=A_i^\top w$ on subsets are supplied from a fixed finite menu, with arbitrary local advice for each consecutive pair. The arrangement of the names in a sequence may be external.

Build the external undirected graph $G$ with just the consecutive blocks $A_i$ and their transposes. Write $\rho_G(S)$ for binary cut-rank and put
$$
 \kappa=\min\{\rho_G(S): V_0\subseteq S,\quad S\cap V_m=\varnothing\}.
$$

**Theorem.** If $\min(m,\kappa)$ is unbounded, the common ordinary MSO theory of the host is undecidable. The test on the graph is undirected. An intervening cut can cross the same interface in both directions.

## Linking lemma

For any finite simple graph with adjacency $A$ consider the subspace $D=\{(x,Ax)\}$ of pairs of bits at all sites. With the alternating form summing $x_v y'_v+y_v x'_v$ over sites, $D$ equals its orthogonal complement by symmetry and dimension. Call such a space Lagrangian. If $H_S$ denotes all pairs supported on $S$, put
$$
 \lambda_D(S)=|S|-\dim(D\cap H_S).
$$
For a graph space this equals cut-rank, since one must take $x$ supported on $S$ and kill its output on the complement. For any Lagrangian space it is symmetric, since the projection onto $H_S$ is the orthogonal complement there of $D\cap H_S$, and its dimension also equals $\dim D-\dim(D\cap H_{\bar S})$.

Keep two terminal groups $P,Q$ disjoint. Let $k$ be the minimum of $\lambda_D$ over separating sets containing $P$ and avoiding $Q$. Eliminate a site $v$ outside these groups by restricting its pair to a one-dimensional subspace $\ell$ and forgetting that pair. A choice exists keeping the remaining space Lagrangian and the minimum at least $k$.

If a nonzero word of $D$ is supported on $v$ alone, its line splits off as a direct summand. Indeed all pairs there must belong to its orthogonal line, which is itself, and can be removed by subtracting a supported word. Use this line. Otherwise projection to the site is onto since its orthogonal complement there is zero. For any line the restriction imposes one independent equation and forgetting is injective. The resulting space $D_\ell$ is isotropic because the forgotten pairs were on a common line. Dimension makes it Lagrangian.

For distinct lines $\ell,h$ and separating sets $X,Y$ of the remaining sites consider the subspaces of $D$ supported on $X\cup\{v\}$ and $Y\cup\{v\}$ respectively with the given line restrictions. Their dimensions are $|X|-\lambda_{D_\ell}(X)$ and $|Y|-\lambda_{D_h}(Y)$. The intersection is supported on $X\cap Y$ because the lines meet in zero. The sum is supported on $X\cup Y\cup\{v\}$. Applying the dimension identity gives
$$
 \lambda_{D_\ell}(X)+\lambda_{D_h}(Y)
 \ge \lambda_D(X\cap Y)+\lambda_D(X\cup Y\cup\{v\})-1
 \ge 2k-1.
$$
Thus at most one line reduces the minimum. Iterate. The final relation between the endpoint pairs has rank at least $2k$, by subtracting the two one-sided kernel dimensions from $|P|+|Q|$. The final space is the projection after imposing all chosen line restrictions on the original space, since restrictions on distinct sites commute with forgetting.

## Local realization

Apply the lemma with $P=V_0,Q=V_m$. Mark the chosen lines on internal vertices with a fixed number of predicates. Use states $(x_i,l_i)$ on two tagged copies at name $i$. At $i=0$ take $l_0$ to mean the actual endpoint output, and at later positions take $l_i$ to be the incoming contribution. The relation for step $i$ requires
$$
 l_{i+1}=A_i x_i .
$$
At zero it additionally requires $l_0=A_0^\top x_1$. At an interior $i$ it requires the pairs
$$
 (x_i,l_i+A_i^\top x_{i+1})
$$
to lie sitewise on their marked lines. The last $l_m$ is the full last output. Composition is precisely the linked endpoint relation. These relations are locally testable by the hypotheses, and their composed rank is at least $2\kappa$. Apply [linear transfer](Linear.md).

There is no claim that an MSO test of adjacency supplies an MSO test of both matrix products. [The tree version](Trees.md) gives another route when those tests are unavailable.
