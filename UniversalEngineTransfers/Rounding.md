# The exact error threshold for independent changes of law

Fix $n\ge3$ and set

$$
\tau_n=\frac{1}{\lfloor (n+1)^2/4\rfloor}.
$$

Take a zero-one matrix $C$ with a marked identity block of size $n$. A law on the labels $1,\ldots,n$ is assigned to each row and each column, with marked laws prescribed by the corresponding unit vectors. Call these laws feasible at error $\varepsilon$ when their inner product is at most $\varepsilon$ across each zero entry. This is precisely the independent reduction of [Independent.md](Independent.md) with additive error.

**Theorem.**

* At every error $0\le\varepsilon\le\tau_n$, feasibility implies an exact deterministic solution. There are fixed rounding functions for the two sides depending only on $n$, valid even for infinite matrices.
* For every $\varepsilon>\tau_n$ there is a **finite** matrix with feasible laws at error $\varepsilon$ and no exact solution.

The first assertion includes the endpoint where arbitrary choices of maximizing labels can disagree with the constraints. Together with [Independent.md](Independent.md) it gives NP-completeness at that endpoint as well. The second assertion imposes no sparsity restriction.

## Rounding including the endpoint

If two laws have a common maximizing index, express them as convex combinations of uniform laws on nested nonempty superlevel sets, all containing this index. For any pair of those sets $U,V$, with sizes $r,s$ and intersection size $h\ge1$,

$$
\frac{rs}{h}\le r\left(1+\frac{n-r}{h}\right)
\le r(n-r+1)\le \lfloor(n+1)^2/4\rfloor.
$$

Their inner product is $h/(rs)$. Equality at $\tau_n$ requires $h=1$, $r+s=n+1$ and the two sizes as equal as possible. Indeed the maximizing $r$ is strictly below $n$ for $n\ge3$. If equality holds for the original laws, every pair in their positive-weight decompositions must attain equality. Fixing one set on one side then fixes the sizes on the other side. Nested sets of the same size coincide. Both laws must therefore be uniform on sets with exactly these parameters.

Form the finite bipartite graph whose left and right vertices are those possible uniform supports, with an edge for each pair attaining equality with nonempty intersection. Label the edge by its unique common index. A support $U$ has exactly $|U|$ neighbors, one for each set $(\{1,\ldots,n\}\setminus U)\cup\{i\}$ with $i\in U$. The same holds on the other side. Every vertex has degree at least two.

In each connected component choose a simple cycle and direct it cyclically. At each vertex outside the cycle select one edge toward a vertex nearer the cycle. Thus every vertex selects an incident edge and no edge is selected at both ends. Round each exceptional uniform law to the label on its selected edge, using its own side of the graph. Round every other law to an arbitrary fixed maximizing label, for example the least one.

If a zero entry received equal labels, the two laws would have a common maximum and hence the exceptional equality form. Their supports would be adjacent, and the edge between them would be the unique edge at either endpoint with that common label. This contradicts the edge selection. The marked unit vectors stay fixed.

## Finite obstruction at every larger error

Choose $r,s$ as equal as possible with $r+s=n+1$. Thus $rs=1/\tau_n$. Take

$$
\tau_n<\varepsilon'<\min(1,\varepsilon)
$$

and choose $\delta>0$ with $\varepsilon'-2\delta>\tau_n$. Subdivide the probability simplex sufficiently finely that all its simplices have $\ell^\infty$ diameter below $\delta$, respecting all faces. Use its finite set of vertices as both row and column index sets. Put

$$
C_{pq}=0\quad\Longleftrightarrow\quad p\cdot q\le\varepsilon'.
$$

The original unit vertices give the marked identity block. The vertex laws themselves are feasible at error $\varepsilon'$.

Suppose an exact solution existed. Taking support labels gives a deterministic coloring with distinct colors at every zero entry. Comparing each row vertex with the marked columns forces its color to belong to its support, since every zero coordinate gives a zero entry against the corresponding unit vector. The analogous statement holds for column vertices.

For each $r$-subset $U$ of labels, [Sperner's lemma](https://encyclopediaofmath.org/wiki/Sperner_lemma) on its simplex face gives a small simplex with all $r$ colors among its row vertices. To apply the closed-cover form of that lemma, assign a point to each color represented by a vertex attaining maximum barycentric weight in its smallest subdivision simplex. These sets are closed and obey the face condition. A common point gives every color within one simplex. Take any one of those vertices as $p_U$ and let $p_{U,i}$ denote a vertex of color $i\in U$ in that simplex. Do the same on the column side for every $s$-subset $V$, obtaining $q_V,q_{V,i}$. Whenever $U\cap V=\{i\}$, equal colors force

$$
p_{U,i}(i)q_{V,i}(i)=p_{U,i}\cdot q_{V,i}>\varepsilon'.
$$

Since each relevant coordinate differs from the chosen representative by less than $\delta$,

$$
p_U(i)q_V(i)>\varepsilon'-2\delta>1/(rs).
$$

Multiply these inequalities over all pairs of sets of the stated sizes with singleton intersection. Each $i\in U$ occurs exactly once for that $U$, and similarly each $i\in V$ occurs exactly once for that $V$. By the arithmetic-geometric mean inequality the product of the $r$ entries for any $p_U$ is at most $r^{-r}$, and the corresponding product for any $q_V$ is at most $s^{-s}$. If there are $N$ pairs, the total product is thus at most $(rs)^{-N}$, contradicting the strict inequalities.

## Continuous recovery survives a larger error

Since $\tau_n<1/n$ for $n\ge3$, the construction can also take $\varepsilon'<1/n$. Let $u,v$ be the mixtures of the supplied laws against arbitrary input distributions $p,q$. Then

$$
u\cdot v\le \varepsilon'+(1-\varepsilon')p^\top Cq.
$$

At every $0\le t<(1/n-\varepsilon')/(1-\varepsilon')$ this is strictly below $1/n$ on the whole sublevel. The normalized difference construction of [Independent.md](Independent.md) gives a continuous retraction onto the marked sphere, even though no exact independent reduction exists.
