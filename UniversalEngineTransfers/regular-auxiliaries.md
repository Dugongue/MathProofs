# Relative fractional independence on regular graphs of large girth

All graphs in the theorem are finite, nonempty and simple. Write $\alpha$ for independence number and $\boxtimes$ for the strong graph product. Two distinct pairs are adjacent in that product if each coordinate is equal or adjacent. The relative fractional independence number of [Alipour, Gohari and Taziki](https://arxiv.org/abs/2307.06155) is

$$
R(G,H)=\sup_X\frac{\alpha(G\boxtimes X)}{\alpha(H\boxtimes X)}.
$$

**Theorem.** For every $G,H$ and every $\eta>0$ there is an integer $d\ge 2$ such that for every $g$ there is a connected $d$-regular graph $X$ of girth greater than $g$ with

$$
\frac{\alpha(G\boxtimes X)}{\alpha(H\boxtimes X)}>R(G,H)-\eta.
$$

One may also require $\operatorname{girth}(X)\ge c_d\log |V(X)|$ for a constant $c_d>0$. If $G$ is noncomplete, $X$ may be required to admit a homomorphism into the complement of $G$.

Thus a strict failure of a universal one-use code comparison persists with auxiliaries that look like regular trees out to arbitrarily large radii. The degree can depend on the accuracy. This theorem concerns independence numbers and makes no assertion of equality with a corresponding ratio of asymptotic capacities.

## A finite optimization

Put $W=\overline G$ and $h=\alpha(H)$. Consider assignments $A$ of an independent set $A_v$ in $H$ to each vertex $v$ of $W$, allowing empty sets. Along each edge $uv$ of $W$, require $A_u,A_v$ to be disjoint with no edge between them. For probability vectors $m$ on $V(W)$ set

$$
F(m)=\max_A\sum_v m_v |A_v|,\qquad \rho=\min_m F(m).
$$

We recall the finite characterization $R(G,H)=1/\rho$ and give its proof. The minimum is positive since a single heaviest vertex can receive a maximum set. By finite minimax there is a random assignment with $\mathbb E |A_v|\ge\rho$ for every $v$. Take a maximum independent set in $G\boxtimes X$ and replace each $(v,x)$ with the entire set $A_v\times\{x\}$, using one common random assignment. At equal or neighboring sites of $X$, any distinct original codewords have first coordinates joined in $W$. This ensures disjointness and independence of all replacements. Taking expectations gives the upper bound $1/\rho$.

Conversely, for rational $m$ and a common denominator $L$, replace each vertex $v$ of $W$ by $Lm_v$ independent twins, joining two classes completely for each edge. Use this graph as $X$. The code assigning first coordinate $v$ to each site of type $v$ has size $L$. In an $H$-code the fiber at each site is independent. The largest fiber in each class forms an admissible assignment, taking empty sets in missing classes. The code therefore has size at most $LF(m)$. Approximation by rational vectors proves the formula by continuity.

## Why the optimal masses can be made regular

Suppose $W$ has an edge. Concentrating half the mass at each endpoint shows $\rho\le h/2$. Fix any minimizing $m$. We claim that there are nonnegative weights $b_e$ on the edges of $W$ satisfying

$$
\sum_{e\ni v} b_e=m_v\qquad(v\in V(W)).
$$

Write $N(U)$ for the union of open neighborhoods of vertices in $U$. It suffices that $m(U)\le m(N(U))$ for every $U$. Indeed, the weighted Hall theorem then supplies a transport from a left copy of $m$ to a right copy of $m$ supported on edges of $W$. Averaging the two orientations gives the desired weights. Here the weighted Hall theorem follows from max-flow min-cut by using the prescribed terminal capacities on the two sides and infinite capacities on allowed links.

Suppose instead that a positive deficiency $m(U)-m(N(U))$ is maximal. We can take a maximizing set $S$ independent, since $U\setminus N(U)$ is independent and its neighborhood lies in $N(U)\setminus U$. Put $B=N(S)$. For each $T\subseteq B$, removing $S\cap N(T)$ from $S$ removes at least $T$ from its neighborhood. Maximality implies

$$
m(T)\le m(S\cap N(T)).
$$

Hence there is a flow $z_{ns}$ along edges from $B$ into $S$ sending all $m_n$ and using at most $m_s$ at each recipient. Some fixed $s_0$ has positive slack since $m(S)>m(B)$.

Given an assignment, put a common maximum independent set at every vertex of $S$ and empty every vertex of $B$. This is admissible. With $a_v=|A_v|$, the gain in weighted score equals

$$
\sum_{s\in S}\left(m_s-\sum_n z_{ns}\right)(h-a_s)
+\sum_{ns}z_{ns}(h-a_s-a_n).
$$

Both sums are nonnegative. Every maximizing assignment must therefore have $a_{s_0}=h$. But the minimax distribution above has expected weighted score exactly $\rho$ at $m$, so it is supported on maximizing assignments and has $\mathbb E a_v=\rho$ wherever $m_v>0$. This contradicts $h>\rho$ at $s_0$ and proves the claim.

## A regular construction

Perturb the edge weights to positive rational numbers on every edge, normalizing their sum to $1/2$, and call the new incident masses $m$ again. We can make $F(m)$ arbitrarily close to $\rho$. Write $m_v=a_v/L$ with integers $a_v\ge0$ summing to $L$. Only isolated vertices have zero mass. Make $a_v$ groups of type $v$, each containing $N$ sites. For each pair of groups of types $u,v$ with $uv\in E(W)$ place

$$
k_{uv}=\frac{dL b_{uv}}{a_u a_v}
$$

independent uniformly random perfect matchings between those groups. Choose $d\ge2$ a sufficiently large common multiple so all these numbers are positive integers. The resulting multigraph is $d$-regular since $\sum_u a_u k_{uv}=d$.

Fix $0<\epsilon<1$. We can choose $d$ so that, with probability tending to one, every two subsets of size at least $\epsilon N/2$ in any linked pair of groups have an edge between them. Indeed, the chance of missing two fixed subsets in one matching is at most $\exp(-\epsilon^2 N/4)$ by sampling without replacement. There are at most $4^N$ pairs of subsets per pair of groups and finitely many group pairs. It suffices that $\min k_{uv}>4\log(4)/\epsilon^2$.

We record the details for imposing girth while preserving this property at scale $\epsilon N$. Count parallel pairs as cycles of length two. Put

$$
r=\left\lfloor\frac{\log N}{4\log(2d)}\right\rfloor .
$$

For $2\le j\le r$ the expected number of simple cycles of length $j$ is at most $L(2d)^j$. Indeed, choose a starting group and a sequence of matching indices incident along the walk in at most $Ld^j$ ways. Choose the sites in at most $N^j$ ways. For a simple cycle with distinct edges the prescribed matching entries either conflict or impose $j$ distinct conditions in total, of joint probability at most $(N-j)^{-j}$. Thus the expected number of cycles of length at most $r$ is $O_d(LN^{1/4})$. For all large $N$ a realization has both the subset property and at most $N^{1/2}$ such cycles.

Take an edge $xy$ on a short cycle and a second edge $x'y'$ of the same matching on no short cycle, with both its endpoints farther than $r$ from both $x,y$. Such a second edge exists since short cycles use at most $rN^{1/2}$ edges and the two radius-$r$ balls meet $O_d(d^r)$ edges, together fewer than $N$. Orient both edges from the same group. Replace them by $xy',x'y$. A new short cycle using just one replacement would violate the distance bound. One using both would require either a path between the two remote pairs or a path of length at most $r-2$ from $x'$ to $y'$ avoiding their old edge. The latter contradicts the choice of that edge. Thus the number of short cycles decreases and the matching structure is preserved.

After at most $N^{1/2}$ changes the graph is simple and has girth greater than $r$. Fewer than $\epsilon N/2$ sites per group have been touched for large $N$. Consequently every pair of subsets of size at least $\epsilon N$ in linked groups still has an edge, by restricting to untouched sites.

## Reading the codes

The diagonal $G$-code still has size $LN$. Write $B$ for the number of independent sets of $H$, including the empty set. In an $H$-code call a fiber frequent in a group if it occurs at least $\epsilon N$ times there. For each type $v$ choose a largest fiber frequent in any of its groups, using the empty set if necessary. The subset property forces the choices for neighboring types to be disjoint and anticomplete. In each group fewer than or equal to $B\epsilon N$ sites have infrequent fibers, each of size at most $h$. Hence

$$
\alpha(H\boxtimes X)\le LN\big(F(m)+Bh\epsilon\big).
$$

Choosing the perturbation and $\epsilon$ sufficiently small gives the required strict ratio. Both independence numbers are additive over components of $X$, so some connected component attains at least this ratio. It retains regularity, the type homomorphism and the girth bound. Since its order is at most $LN$, for large $N$ we may take $c_d=1/(8\log(2d))$.

Finally if $G$ is complete, $R(G,H)=1/h$ since $\alpha(G\boxtimes X)=\alpha(X)$ and $\alpha(H\boxtimes X)\ge h\alpha(X)$, with equality in the latter for a single site. Any even cycle attains that ratio by partitioning it into adjacent pairs, each contributing at most $h$ to an $H$-code. Taking long even cycles completes the proof.

The sparse construction is related to the expander approach to sparse incomparability in [Kun, *Constraints, MMSNP and expander relational structures*](https://arxiv.org/abs/0706.1701). The balancing argument above uses the specific disjointness constraints of relative fractional independence.
