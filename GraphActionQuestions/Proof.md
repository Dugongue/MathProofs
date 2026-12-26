# Exact finite section scores for two transitive group actions

[Grochow and Tucker-Foltz, p. 18](https://arxiv.org/pdf/1803.06800#page=18) propose studying how the choice of a group action changes a graph covering problem. We answer the extremal question of which two optimal section sizes can occur together. The size of the underlying graph is unrestricted. The characterization uses two quadratic forms on fixed simplices, with a strict radial condition that distinguishes finite graphs from limits. It concerns the possible values, independently of the computational complexity of finding optimal sections.

## 1. The region and its finite points

Let a finite group $G$ act transitively on each of two finite nonempty sets $X,Y$. Choose an orientation on each edge of a finite simple graph with at least one edge. An edge $u\to v$ carries a label $g\in G$, inverted on reversal. For $T=X,Y$ let $v_T$ be the maximum fraction of edges satisfying $a_v=g a_u$ over assignments of elements of $T$ to the vertices. This measures the largest fraction of edges on which a section of the corresponding graph cover can be defined. The two scores use the same group labels and independent choices of optimal assignment.

Write $\Delta T$ for the probability simplex and $P_g^T$ for the permutation matrix acting on column vectors. For $\mu\in\Delta G$ put
$$
 q_T(\mu,p)=\sum_{g\in G}\mu(g)\,p^\top P_g^T p,
 \qquad Q_T(\mu)=\max_{p\in\Delta T}q_T(\mu,p).
$$
Define
$$
 K=\operatorname{conv}\{(Q_X(\mu),Q_Y(\mu)):\mu\in\Delta G\},
 \qquad e=(1,1).
$$

**Theorem 1.** The closure of the pairs $(v_X,v_Y)$ is $K$. The exact set of attainable pairs is
$$
 \mathbb Q^2\ \cap\
 \big\{ (1-a)e+a w : w\in K,\ 0\le a<1\big\}.
 \tag{1}
$$
Both assertions remain true when the graphs must be connected and have girth at least any prescribed integer $b\ge3$.

In particular a rational boundary point other than $e$ occurs precisely when the ray from $e$ extends farther inside $K$. Every attainable boundary point with both coordinates strictly below one lies on the diagonal. Such points exist exactly when there is an equivariant map in at least one direction between the two sets and both sets have size greater than one.

The description is finite. Indeed $Q_T$ is continuous by uniform continuity on compact sets. By Carathéodory's theorem three terms suffice for the convex hull, so $K$ is compact. Quantifier elimination over the reals gives a semialgebraic test for membership and for the radial condition on a given rational input. Section 6 computes an example with an oblique face imposed by the action of $A_5$ on two-element subsets.

## 2. Identifying the closure

Fix $x_0\in X$ and write $H=G_{x_0}$ for its stabilizer. Given scores $(x,y)$, choose an optimal $X$-assignment. At each vertex choose $h_v\in G$ taking its assigned value to $x_0$. Changing the label on $u\to v$ to $h_v g h_u^{-1}$ preserves both scores by the corresponding changes of variables. The empirical law $\mu$ of the new labels has $\mu(H)=x$. Independent vertex values of law $p$ give expected score $q_T(\mu,p)$ because there are no loops. Thus
$$
 Q_X(\mu)=\mu(H)=x,\qquad Q_Y(\mu)\le y.
 \tag{2}
$$
Swapping the two actions gives a point of $K$ with second coordinate $y$ and first coordinate at most $x$.

Both $K$ and the scores lie in $[1/|X|,1]\times[1/|Y|,1]$ by testing the uniform assignment law. The lower and upper corners belong to $K$ by taking the uniform group law and the identity mass respectively. Consequently every linear functional at $(x,y)$ is at least its minimum on $K$. For coefficients of the same sign use the two corners, and for opposite signs use the point from (2) or its swapped version that decreases the positive term. Separation gives $(x,y)\in K$.

For the reverse approximation sample
$$
 M=\lceil N^{1+1/(4b)}\rceil
$$
independent oriented edges on $N$ vertices, taking both endpoints independently and uniformly and the group label independently with law $\mu$. For each fixed assignment of vertex frequencies $p$ the expected fraction is $q_T(\mu,p)$. Hoeffding's inequality and a union bound over $|X|^N+|Y|^N$ assignments give simultaneous errors tending to zero in probability, since $M/N\to\infty$. Rounding the frequencies of a maximizer shows that the two optima tend to $Q_X(\mu),Q_Y(\mu)$.

Count short cycles in the underlying multigraph, including loops and pairs of parallel edges. For each $1\le\ell<b$ their expected count is $O_b((M/N)^\ell)$ by choosing vertex and edge indices and prescribing the endpoint coincidences. In total this is $o(M)$. Deleting one edge per short cycle costs a vanishing proportion in probability and gives a simple graph of the required girth. Joining components by bridges costs at most $N-1$ additional edges. Hence every generating pair is approximated on connected graphs of the required girth. Mixtures are also approximated by taking copies of disjoint graphs in proportions adjusted by their edge counts and identifying one vertex from each copy. For clarity about the possible effect on optima of the last operation, we give the normalization next.

## 3. Interior and upper sides

Add a fresh root to each connected approximating graph and connect it to a chosen old vertex by $|G|$ internally disjoint paths of length $b$, one with each possible product in $G$. For either action and any fixed endpoint values, exactly $|G|/|T|$ paths allow full satisfaction by transitivity. Each other path can satisfy all but one edge. Hence an optimum of the enlarged graph can be realized with any prescribed root value. The change in either score tends to zero with growing edge count, and the girth bound persists. After identifying roots we obtain exact averages weighted by edge counts. Every rational convex combination of these normalized pairs is therefore attainable by using suitable integer numbers of copies. This proves density in $K$ and completes the closure assertion.

Given an ordinary interior rational point, surround it strictly by a triangle in $K$. Approximate the three vertices by normalized rooted pairs as above, retaining strict containment. The barycentric coordinates are rational by the nonsingular linear system for them, proving exact attainability. These arguments never require a nonempty ordinary interior in the lower-dimensional case.

We will also use interpolation towards $e$. Copies of a single connected witness can always be joined by identifying corresponding vertices since identical optimal assignments agree there. Attach pendant edges, all satisfiable under either action independently of the original assignment. Choosing the number of copies and the number of pendant edges realizes every rational convex combination of the original pair and $e$. These operations preserve the girth bound.

For $x=1$, put $m=\min_{i\in Y}|Hi|$. On this side $K$ gives exactly $1/m\le y\le1$. Indeed $Q_X(\mu)=1$ implies a common fixed point of the support on $X$, since $p^\top P_g^X p\le\|p\|_2^2$ forces a maximizing distribution to be pure. After conjugation the support is inside $H$, and the uniform law on a smallest $H$-orbit gives $q_Y=1/m$. The uniform law $U_H$ on $H$ has $Q_Y=1/m$ because averaging on orbits gives
$$
 q_Y(U_H,p)=\sum_{O\in H\backslash Y}\frac{p(O)^2}{|O|}.
$$
This proves the assertion also for the convex hull.

For finite scores $x=1$ permits the same restriction to $H$ by (2). When $m>1$, the lower bound is strict. Use independent uniform labels from a smallest orbit except on a single edge whose endpoints are coupled to satisfy the edge, keeping their marginals. Simplicity keeps every other expectation unchanged. Conversely the sampling argument with $U_H$ and bridges labelled by the identity gives connected witnesses with $x=1$ and $y$ approaching $1/m$. Interpolation gives every rational value above $1/m$ up to one. If $m=1$ only $e$ occurs. The same argument handles $y=1$. This agrees with (1) on both sides, including all cases where one of the sets is a singleton. The coupling argument on the entire transitive set also shows that $v_T>1/|T|$ whenever $|T|>1$.

## 4. Rigidity at a finite boundary point

Suppose $(x,y)$ is attained, belongs to the boundary of $K$, and has $x,y<1$. Each score strictly exceeds its uniform lower bound. A supporting linear functional minimized at the point must have opposite nonzero signs by the two corners. After interchanging the actions if necessary take it to be $y-\lambda x$, with $\lambda>0$. For $\mu$ in (2) we have
$$
 Q_Y(\mu)=y,\qquad
 Q_Y(\nu)-\lambda\nu(H)\ge y-\lambda x
 \quad(\nu\in\Delta G)
 \tag{3}
$$
by support and $Q_X(\nu)\ge\nu(H)$.

**Lemma 2.** Every maximizer of $q_Y(\mu,\cdot)$ is a point mass. At each maximizing point mass every directional derivative towards another point mass is strictly negative.

*Proof.* A maximizing law $p$ gives an independent assignment of expected score equal to the optimum. Some edge $u\to v$ labelled $g$ has $i,j$ in the support with $g i=j$, since $y>0$. If the support has at least two points, choose $i'\ne i$ and $j'\ne j$ there. On this edge move equal small masses from $(i,j')$ and $(i',j)$ to $(i,j)$ and $(i',j')$. Both old pairs fail and at least one new pair succeeds. The marginals are unchanged, and the remaining vertices can stay independent of this pair and each other. This strictly improves the expectation, a contradiction.

For a maximizing point mass at $i$, take the derivative towards the mass at $j\ne i$. Differentiating the independent assignment expectation at the constant assignment gives the sum over vertices of the score changes on switching just that vertex to $j$. Each change is nonpositive. If their sum is zero they all vanish. Switch both ends of any satisfied edge at once. Compared to adding the two separate changes, the extra gain in the number of satisfied edges is
$$
 1+\mathbf 1_{\{gj=j\}}-\mathbf 1_{\{gi=j\}}-\mathbf 1_{\{gj=i\}}\ge1.
$$
Only that edge sees both changes by simplicity. This contradicts optimality. $\square$

We use two consequences valid for any law with the conclusions of Lemma 2. Write $B$ for the indices of its maximizing point masses. For all sufficiently small perturbations of the law, every maximizer still belongs to these same point masses. Moreover, at the original law,
$$
 q_Y(\mu,p)\le Q_Y(\mu)-\kappa\big(1-\max_{i\in B} p_i\big)
 \tag{4}
$$
for some $\kappa>0$. Indeed, near $i\in B$ write $p=(1-r)\delta_i+r p'$ with $p'_i=0$. The linear coefficient in $r$ is uniformly negative by convex combination, also for nearby laws, and the quadratic coefficient is uniformly bounded. This gives a strict linear loss from the value at $\delta_i$ near that vertex. Off these neighborhoods compactness supplies a uniform gap, persisting for small perturbations.

Average $\mu$ on both sides by independent uniform elements of $H$, giving a law $\bar\mu$ of the same mass $x$ on $H$. Then
$$
 q_Y(\bar\mu,p)=q_Y(\mu,A_Hp),\qquad A_H=\frac1{|H|}\sum_{h\in H}P_h^Y
$$
because $A_H$ is symmetric. Equation (3) forces $Q_Y(\bar\mu)=y$. Hence some maximizer for $\mu$ is $H$-invariant. By Lemma 2 this gives an $H$-fixed point $i$ and the equivariant map $g x_0\mapsto g i$ from $X$ to $Y$. It follows that $v_Y\ge v_X$ on every graph and $Q_Y\ge Q_X$ on every law by pushing forward the assignments.

Choose $d\in G$ without a fixed point on $Y$. Such an element exists since the mean number of fixed points is one by transitivity and the identity fixes more than one. Necessarily $d\notin H$. Perturb $\mu$ by mixing in a small weight $\varepsilon>0$ of
$$
 x\delta_{1_G}+(1-x)\delta_d .
$$
The mass on $H$ stays $x$. By the perturbation observation every new maximizer is an old maximizing point mass, so the new maximum equals $(1-\varepsilon)y+\varepsilon x$. Equation (3) gives $x\ge y$, proving equality. Finally mix $\mu$ instead with $\delta_d$ in small proportion $\varepsilon$. The new $Q_Y$ is $(1-\varepsilon)x$, which equals the new mass on $H$. Hence the new $Q_X$ equals this value as well. This extends the diagonal segment beyond the original point and proves the necessity of (1).

## 5. Constructing exact boundary scores

Suppose a rational point $z=(x,y)$ with $x,y<1$ is on the boundary and satisfies (1). The strict radial condition implies that both coordinates exceed the uniform lower bounds. As before, after possibly interchanging actions, take a supporting functional $y-\lambda x$ minimized at $z$, with $\lambda>0$. Its face contains both $e$ and the point $w$ in (1). Applying the functional to $(1,1/m)$ from Section 3 forces $m=1$. We therefore have an equivariant map $X\to Y$, so all of $K$ satisfies $y\ge x$.

For the derangement $d$ above, the law $(\delta_{1_G}+\delta_d)/2$ gives $(1/2,1/2)$. Indeed $Q_Y\le1/2$ because the two permutation matrices have disjoint supports, while $Q_Y\ge Q_X\ge1/2$. Comparing $e$ with this pair gives $\lambda\ge1$, and equality of the functional at $z,e$ with $y\ge x$ gives $\lambda\le1$. Thus $y=x$ and $w=(s,s)$ with $s<x$.

By approximation of $w$ and compactness, (2) gives a law $\mu$ with $\mu(H)=s$ and $Q_Y(\mu)\le s$, hence equality by equivariance. Mix in a small positive weight $\alpha$ of $U_H$ to get a law $\nu$ with
$$
 t=\nu(H)=(1-\alpha)s+\alpha<x.
$$
Convexity and equivariance give $Q_Y(\nu)=t$. Any maximizing distribution for $\nu$ must maximize both summands. For $U_H$ this forces a point mass at an $H$-fixed element, by the orbit formula and $m=1$. At such a maximizer the derivative toward any different point mass is $-2$ for $U_H$ and nonpositive for $\mu$. Thus (4) applies to $\nu$. For every maximizing index $i\in B$ and every $g$ of positive $\nu$-mass we have
$$
 g i=i\quad\Longleftrightarrow\quad g\in H
$$
because the first event contains the second and both have probability $t$.

Sample as in Section 2 using $\nu$. Every maximizing constant $Y$-assignment and the constant $X$-assignment at $x_0$ satisfy exactly the same sampled edges. We show that with probability tending to one, these assignments remain optimal after removing short cycles.

For a $Y$-assignment differing on $k\ge1$ vertices from its closest maximizing constant, compare satisfied edge counts to that constant. By (4) the expected loss is at least $\kappa Mk/N$. The individual losses are independent, bounded in absolute value by one, and vanish unless an endpoint is among the changed vertices. Thus their total variance is at most $2Mk/N$. Bernstein's inequality bounds the probability of loss below $\kappa Mk/(2N)$ by $\exp(-cMk/N)$ for a fixed $c>0$. At distance $k$ there are at most
$$
 |Y|\binom Nk |Y|^k
$$
assignments. Since $M/N$ grows faster than $\log N$, summing the tail bounds over $k$ gives $o(1)$.

With probability tending to one all short cycles are vertex-disjoint. Indeed the union of two distinct intersecting cycles, including loops and parallel pairs, has $v$ vertices and $f$ edges with $v+1\le f\le2b$. Each of the boundedly many incidence patterns has expected count
$$
 O_b\big(N^v(M/N^2)^f\big)=O_b\big(N^{-1+2b/(4b)}\big)=o(1).
$$
Here cycles are distinguished by their edge sets. Deleting one edge per short cycle now decreases the loss of any assignment by at most $k$, since the deleted edges are disjoint and only edges incident to changed vertices matter. For large $N$ this preserves strict loss whenever $k>0$.

The common fraction achieved by the specified constant assignments tends in probability to $t$ by concentration and deletion of $o(M)$ edges. It equals the $Y$-optimum with probability tending to one, so on that event equivariance makes it the $X$-optimum too. Choose a realization with common score below $x$. Since on each connected component having edges the $Y$-optimum dominates the $X$-optimum, equality of the weighted averages gives equality on every such component. Take one with common score below $x$ and interpolate towards $e$ as in Section 3. The desired rational diagonal score is attained exactly.

This proves (1). It also proves the stated boundary criterion, since an equivariant map yields the entire segment from $(1/2,1/2)$ to $e$ on the diagonal boundary when both actions are nontrivial.

## 6. A sharp facet for the alternating group

Let $G=A_5$, let $X$ be the regular action on the 60 elements, and let $Y$ consist of the ten unordered pairs from five points. Then $K$ is exactly the polygon
$$
 1/60\le x\le1,\qquad 1/10\le y\le1,\qquad
 x\le y\le 6x,\qquad 16y\ge1+9x.
 \tag{5}
$$
Consequently the finite pairs are the rational solutions with the two lower coordinate bounds, the bound $y\le 6x$ and the last inequality made strict. In particular equal scores are attained precisely at rational values in $(1/7,1]$.

Indeed the quotient map gives $y\ge x$. Lifting a $Y$-assignment by independently uniform choices in its six-element fibers gives $x\ge y/6$ for graph scores, hence also on the closure. For a graph take (2), with $H$ trivial. Denote by $x,r,t,u$ the masses on the identity, three-cycles, double transpositions and five-cycles respectively. Counting unordered pairs by their intersection size with their image gives the following numbers per permutation.

| Type | Fixed | One common point | Disjoint |
| --- | ---: | ---: | ---: |
| Identity | 10 | 0 | 0 |
| Three-cycle | 1 | 9 | 0 |
| Double transposition | 2 | 4 | 4 |
| Five-cycle | 0 | 5 | 5 |

For instance under a double transposition only pairs meeting both transpositions have disjoint images. Under a five-cycle exactly the five nonconsecutive pairs do. The mean diagonal entry and the mean entry on the 30 ordered disjoint pairs of indices of $\sum_g \mu(g)P_g^Y$ are respectively
$$
 D=x+r/10+t/5,\qquad V=(4t+5u)/30.
$$
Testing point masses and averaging gives $y\ge D$. Testing equal masses on two disjoint indices and averaging gives $y\ge(D+V)/2$, since every index has three disjoint partners. Combining,
$$
 y\ge(5D+3V)/8=(1+9x)/16+9t/80.
$$
This proves all the bounds by closure.

The vertices $(1/60,1/10),(1/6,1),(1,1)$ come from the uniform laws on $G$, on a pair stabilizer and on the trivial subgroup. For the remaining two vertices take $s=1/15$ or $1/7$ and place mass $s$ at the identity, mass $r=5(1-7s)/8$ uniformly on the 20 three-cycles and the remaining mass $1-s-r$ uniformly on the 24 five-cycles. Both nonidentity masses are nonnegative and no individual group element has mass above $s$. Thus in the regular action every matrix entry is at most $s$ and the diagonal is $s$, giving $Q_X=s$. In the pair action conjugation symmetry under $S_5$ makes entries constant in each of the three positions in the table. Substitution gives $D=V=(1+9s)/16$ and the remaining entries are $(1-4D)/6\le D$. Hence $Q_Y=D$. This gives $(1/15,1/10)$ and $(1/7,1/7)$, completing the polygon. Its facets through $e$ retain equality under (1), whereas every other supporting facet must be strict.
