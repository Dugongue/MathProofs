# Packing trees with a hub by simultaneous edge exchanges

The [Gyárfás–Lehel conjecture](https://mathworld.wolfram.com/TreePackingConjecture.html) asks for an edge decomposition of $K_n$ into prescribed trees $T_i$ of orders $i+1$, for $0\le i<n$. Choose a hub in each tree. A branch is a component after removing its hub, with size measured in vertices. Write $b_{i,r}$ for the number of size-$r$ branches.

**Theorem.** Fix $R\ge2$ and nonnegative constants $c_2,\ldots,c_R$ satisfying
$$
\frac{50}{13}c_2+\sum_{r=3}^R (2r+4r(r-1)\log 2)c_r <1.
$$
There exists $i_0$ depending only on these parameters such that the packing exists for every $n$ if

* the trees with $i<i_0$ are stars,
* all branches have size at most $R$, and $b_{i,r}\le c_r i$ for every $2\le r\le R$.

In particular one can pack two-spiders with any fixed proportion below $13/50$ of two-edge legs per edge, with a fixed initial segment of stars. [Gubanyi](https://doi.org/10.5614/ejgta.2026.14.1.11) proves a bound of $(3-\sqrt5)/4$ without this initial-segment requirement. The full tree packing conjecture remains open here.

The theorem also extends an existing packing on the first $j$ vertices for any $j\le i_0/2$. In this version the trees of index below $j$ can be arbitrary with a prescribed packing into $K_j$, and only the indices $j\le i<i_0$ have to be stars before the branch bounds take effect.

## Exchanges

Label the host vertices $0,\ldots,n-1$. Initially tree $i$ is a star centred at $i$ and spanning all vertices up to $i$. Make a request for each nonsingleton branch. For each request at $i$ choose distinct labels below $i$ for its vertices, increasing from parent to child, with the neighbour of the hub first. Reserve the following unordered pairs as resources.

* Reserve the spoke from $i$ to each chosen label.
* Reserve every internal edge of the branch on its chosen labels.

It suffices that all requests use disjoint resources. Indeed for each internal edge from parent $x$ to child $y$ exchange the edge $iy$ of star $i$ with the edge $yx$ of star $y$. This builds the branch in tree $i$. Every time tree $y$ acts as a donor it loses one original leaf and gains a leaf labelled $i>y$. These gained labels are distinct, since no two requests at $i$ can use the same spoke and a child has only one parent. No donated edge is needed for a branch of the donor tree. Thus its singleton branches are preserved in number and all exchanges together give a decomposition.

## Distributions of resource sets

Put $\alpha=1/\sqrt3$. For size two, give $0\le x<y<i$ weight $y/i$ when $x<\alpha i\le y$, and weight $3/10$ when $4i/5\le x<y$. Give all other choices weight zero. Normalize by the sum
$$
Z_i=Zi^2+O(i),\qquad Z=\alpha(1-\alpha^2)/2+3/500,
$$
and use $x$ as parent. For larger sizes sample a uniform $r$-subset of the integers in $[i/2,i)$ and use the increasing order to label any fixed parent-before-child ordering.

Define the load of a resource as the sum of its selection probabilities over requests. Consider $uv$ with $u<v$ and put $z=u/v$. For size two factor out $c_2/Z$ in the following estimates. From the first region, as a spoke at $i=v$ the contribution is at most
$$
\begin{cases}
(1-\alpha^2)/2 & z<\alpha,\\
\alpha z & z\ge\alpha
\end{cases}
\quad +O(1/v).
$$
As an internal edge it occurs only for $\max(v,u/\alpha)<i\le v/\alpha$. Summing $v/i^2$ over this interval gives at most
$$
1/\max(1,z/\alpha)-\alpha+O(1/v).
$$
Thus for $z<\alpha$ the sum is bounded by $4/3-\alpha+O(1/v)$. For $z\ge\alpha$ the main term is $\alpha(z+1/z-1)$, decreasing to $\alpha$ from $4/3-\alpha$.

The second region contributes only for $z\ge4/5$. Its spoke contribution is at most $(3/10)(1/5)+O(1/v)$ and its internal contribution at most $(3/10)\log(5/4)+O(1/v)$ by summing $(3/10)/i$ over $v<i\le5v/4$. Since
$$
(21/20)\alpha+(3/10)(1/5+\log(5/4))<4/3-\alpha<(50/13)Z,
$$
the size-two load after restoring the factor is at most $(50/13)c_2+O(1/v)$.

For size $r\ge3$ the spoke contribution is at most $2rc_r+O_R(1/v)$. To use the edge internally both labels must be sampled. This has probability at most $4r(r-1)/i^2+O_R(i^{-3})$ and requires $v<i\le2v$. Summing over requests gives the claimed logarithmic term. Every used resource has $v\ge i_0/2$. Taking $i_0$ large, the total load at every resource is at most $1-\epsilon$ for some fixed $\epsilon>0$.

In particular the exchanges do not touch edges of a prescribed initial $K_j$ as above. Every donor has label at least $i_0/2$, and hence starts as a star. One simply retains the prescribed decomposition on labels below $j$.

## Rounding on successive scales

Group requests by $m\le i<2m$ with $m$ a power of two. A resource $uv$ in this group has $m/2\le v<2m$, so it occurs in at most three groups. Write $p_{e,m}$ for its load in group $m$. Independently assign each resource $e$ to at most one group, with probability
$$
q_{e,m}=p_{e,m}+\epsilon/4
$$
for each group with positive load, leaving it unused with the residual probability.

For each request $a$ in the group and possible outcome $P$ (its set of resources), retain the outcome only if all its resources go to this group. In that case multiply its original probability by $\prod_{e\in P}q_{e,m}^{-1}$. These multipliers are bounded by a constant independent of $m,n$. The expected sum at each request is one. At each resource conditional on assignment to this group the expected sum is $p_{e,m}/q_{e,m}\le1-\epsilon/4$.

Here are the concentration details. Before assignment the load of an individual resource from one request is $O(1/m)$, since one specified label has to be sampled. The joint load of two distinct resources over the whole group is also $O(1/m)$. Indeed for requests whose hub is one of their endpoints there are $O(m)$ requests and at least two specified sampled labels. For other hubs there are $O(m^2)$ requests and at least three specified sampled labels. Any fixed $j$ labels have inclusion probability $O_R(m^{-j})$ by the sampling rules. These load estimates hold up to constant factors even after reweighting.

For the sum at a request, changing one resource assignment has influence bounded by a constant times that resource's original load there. For the sum at a resource, conditional on its own assignment, use instead the joint load with the changed resource. In either case the sum of these bounds is $O(1)$ since each outcome uses at most $2R-1$ resources, and their maximum is $O(1/m)$. By the bounded differences inequality the probability of deviation above $\epsilon/16$ in absolute value is $\exp(-\Omega(m))$. There are $O(m^2)$ sums in the group. The sum of failure probabilities over all groups is less than one for sufficiently large $i_0$, even allowing infinitely many scales in the bound. Fix a successful assignment.

In each group form a bipartite hypergraph with the requests on one side and the assigned resources on the other. Each surviving outcome gives an edge consisting of its request and its resources. Multiply its adjusted weight by $m^{2R+3}$ and round down to an integral multiplicity. There are only $O_R(m^{R+2})$ possible outcomes counting all requests, so the rounding losses are negligible. With
$$
D=\lfloor(1-\epsilon/8)m^{2R+3}\rfloor
$$
the resource degrees are at most $D$, request degrees at least $(1+c)D$ for some constant $c>0$, and all codegrees $O(D/m)$. The latter follows from the two load estimates, since two requests never share a hyperedge.

Apply [Delcourt and Postle, Theorem 1.16](https://arxiv.org/pdf/2204.08981) with empty forbidden configuration system, rank bound $2R$, configuration size bound two and codegree parameter $1/(4R+6)$. Indeed $O(D/m)\le D^{1-1/(4R+6)}$ for sufficiently large $m$, and the constant relative degree gap dominates the required vanishing one. This gives a matching covering every request in the group. Different groups have disjoint resources, so the exchanges realize all trees simultaneously.
