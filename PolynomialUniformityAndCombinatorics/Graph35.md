# Sharp three-point failure witnesses with a common core

OpenAI Codex and Cinna Davis, [Sharp asymptotics for local transversals of every fixed size](https://itsdavis.com/solved-conjectures/results/erdos-local-transversals/), Theorem 2, obtain sharp witness sizes when both $T$ and $k/T$ grow. We treat a different limit with $T=3$ fixed and local transversal size two. Under the hypotheses below the sharp counting scale is $k^2/6$. We use the idea of reducing the surviving pairs to core incidences, then use a cubic identity to pack three requests at a time.

For a nonempty family $\mathcal H$ of sets of size at most $k$, let $\tau$ be the least size of a vertex set meeting every member. Assume $\tau(\mathcal H)>3$, so one may request a member missing any specified set of at most three vertices. A witness is a subfamily with transversal number greater than two.

**Theorem.** Along any sequence with $k\to\infty$, suppose there is a set $C$ of at most $k$ vertices with

* $\max_{E\in\mathcal H}|C\setminus E|=o(k)$,
* some $o(k^2)$ members already have no transversal of size at most two contained in the complement of $C$.

Then there is a witness of size at most $(1+o(1))k^2/6$. If $|C|/k$ stays bounded away from one, the leading constant is strictly smaller, with a gap depending only on that bound.

For instance the second condition holds if three members have pairwise disjoint parts outside $C$. The universe need not be bounded. For sharpness take all $k$-sets on $k+3$ points, with $C$ any $k$ of the points. The omitted three points of a member can cover only three pairs, so every witness has at least $\binom{k+3}2/3$ members. The hypotheses hold by omitting all three outside points in one member.

## Reduction

Take the preliminary members in the second condition. For each $x\in C$ request one edge missing $x$. For each such $x$ maintain a list $Y_x$ of the outside vertices $y$ for which $\{x,y\}$ still hits every member selected so far. Each list has size at most $k$. While some member missing $x$ omits at least $\sqrt k$ points of $Y_x$, select it and update all lists. These steps cost at most $k^{3/2}$. Write $m=|C|$ and $Y=\bigcup_x Y_x$. For each triple of core vertices, repetitions allowed, the union of their lists has size at most
$$
                       k-m+o(k).
$$
Indeed one member misses all three, has only $k-m+o(k)$ places outside $C$, and misses fewer than $\sqrt k$ points per list.

If $m=o(k)$ request each core pair and every listed pair separately at total cost $o(k^2)$. Otherwise work along subsequences with $m/k\to c>0$. Write $N_y=\{x:y\in Y_x\}$, $d_y=|N_y|/m$, $F(d)=1-(1-d)^3$ and $E=\sum_y |N_y|$. Taking three independent uniform core vertices gives
$$
                \sum_y F(d_y)\le k-m+o(k),\qquad E\le m(k-m+o(k)).
$$
The task is to cover the edges of a clique on $C$ and these $E$ cross edges by sets of size at most three. Every chosen set costs one request. Singletons in $C$ are already excluded.

## Cubic allocation

Let $L=\max(m,\sum_y F(d_y))$, $\lambda=m/L$, and $\alpha_y=F(d_y)/L$. Start with weight $1/(m-2)$ on each core triangle. For each $y$ subtract $\alpha_y/(m-2)$ from each triangle within $N_y$. The remaining weights are nonnegative. For each pair of $N_y$ give its triangle with $y$ weight
$$
                  \alpha_y\frac{(|N_y|-2)_+}{m-2}.
$$
Thus each core edge still has load one. Each cross edge has load at most $(m-1)\alpha_y\le1$. Every weight is $O(1/m)$. If $Z$ denotes the total weight of mixed triangles, then
$$
                  2Z=m\lambda\sum_y F(d_y)d_y^3+O(m).
$$
Indeed the exact summands are $\alpha_y |N_y|(|N_y|-1)(|N_y|-2)/(m-2)$, with errors $O(m\alpha_y)$.

We show below that one can pack edge-disjoint triangles leaving $o(k^2)$ core edges and using at least $Z-o(k^2)$ mixed triangles. Write $z$ for their actual mixed count. The total number of triangles used is at most $\binom m2/3+2z/3$. Cover remaining core edges individually and pair the remaining cross edges at each core vertex, costing at most $(E-2z)/2+m$. The cost therefore has upper bound
$$
  \frac{m^2}{6}+\frac{m}{6}\sum_y[3d_y-\lambda F(d_y)d_y^3]+o(k^2).
$$

For $0\le d\le1$ we have
$$
  3d-F(d)d^3\le2F(d)
$$
because $2F(d)-3d+d^3=3d(1-d)^2\ge d^3(1-d)^3$. Also $3d\le3F(d)$. Thus the bracket is at most $(3-\lambda)F(d_y)$. Since $\liminf\lambda\ge\min(1,c/(1-c))$ (use one at $c=1$), the cost divided by $k^2/6$ has limit superior at most
$$
 \begin{cases}
 3c(1-c),&0<c\le1/2,\\
 2c-c^2,&1/2\le c\le1 .
 \end{cases}
$$
This gives the claimed bound and uniform gap by subsequences.

## Packing justification

Make an auxiliary 3-uniform hypergraph whose vertices are the core and cross edges, and whose triples are the weighted triangles. Two different vertices occur together in at most one triple. Put $D=\lfloor m/4\rfloor$. Independently keep each triple with probability $D$ times its weight, which is at most one for large $m$. All expected degrees are at most $D$ and those on core edges equal $D$. By the elementary Chernoff bounds and a union bound over $O(k^2)$ vertices there is a choice with maximum degree at most $\Delta=D+\lceil D^{2/3}\rceil$, every core degree at least $D-D^{2/3}$ and mixed triple count $DZ+o(Dk^2)$. For the last claim one may use variance at most the expectation, which is $O(Dk^2)$.

Here are details of the regularization. Take three groups of copies, each group indexed modulo $2\Delta+1$. For each original vertex of deficiency $b$ add triples joining its three copies with indices $i,i+j,i+2j$ in the respective groups, for all indices $i$ and $0\le j<b$. Each copy gains exactly $b$ incidences. Pairs in different groups determine $j$ uniquely since two is invertible, and same-group pairs gain no incidence. Hence this is a regular simple hypergraph with pair codegrees at most one.

By [Pippenger and Spencer, Asymptotic behavior of the chromatic index for hypergraphs](https://doi.org/10.1016/0097-3165(89)90074-5) the triples can be colored with $(1+o(1))D$ matching colors. Restrict to one original copy, dropping added triples. A uniform color leaves on average $o(k^2)$ uncovered core edges by the degree lower bound, and uses on average $Z+o(k^2)$ mixed triples. By Markov's inequality all but a vanishing fraction of colors leave $o(k^2)$ uncovered core edges, using a tolerance tending to zero sufficiently slowly. Removing the exceptional fraction changes the mean mixed count by $o(k^2)$ since no matching uses more than $\binom m2$ mixed triples. This proves the packing assertion.

The argument is for the common-core hypotheses. It leaves the witness bound for arbitrary families in this fixed window open.

The cited collection credits [Cinna Davis](https://itsdavis.com/) and [OpenAI Codex](https://itsdavis.com/solved-conjectures/).
