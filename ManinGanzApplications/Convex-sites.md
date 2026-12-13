# Four convex bodies with an arbitrary nearest-point stratum

**Catalogue 746 · Negative answer.** For a finite union of disjoint closed convex sets, let $X_p$ consist of the points with exactly $p$ nearest points in the union. T. K. Subrahmonian Moothathu asks whether each $X_p$ has finitely many connected components in [*Midsets and Voronoi Type Decomposition with Respect to Closed Convex Sets*, J. Convex Anal. 25 (2018), p. 1353](https://journalofconvexanalysis.com/articles/jca25082/jca25082.pdf#page=9). Four compact convex bodies in ordinary three-space suffice for a counterexample. They may even be congruent, smooth and positively curved, with $X_2,X_3,X_4$ all having infinitely many components at once.

The proof below also transfers the universal integer graph from the Manin work to a single fixed configuration of four computable bodies. There, connectedness of rationally marked points in a nearest-point stratum can encode every computably enumerable equivalence relation. The geometric counterexample is independent of any computability theorem.

## 1. A short counterexample

Let $F\subset\mathbb R$ be compact. Start with the four closed unit balls centered at $\pm3e_1,\pm3e_2$. Keep three and replace the ball at $c=3e_2$ by

$$
 K=\operatorname{conv}\left(\overline B(c,1/2)\ \cup
 \left\{c+\frac{(0,-3,t)}{\sqrt{9+t^2}}:t\in F\right\}\right).
$$

All four bodies are disjoint, compact and convex. Compactness of the hull follows, for example, by expressing every point as a convex combination of at most four generators. Strict convexity of the unit ball implies that its sphere meets $K$ exactly in the displayed contact points. Indeed, a convex combination on the sphere can involve only copies of that same sphere point with positive weights.

Each body has a unique nearest point to any query. Thus a fourfold nearest-point tie requires equal distances to all four bodies. Equal distances to the three unchanged balls force the query to be $(0,0,t)$, by equating distances to their centers. The common distance is positive since the balls are disjoint. The unique point of the original fourth ball at that same distance is exactly the displayed contact for $t$. The parameter is injective, as seen by taking the ratio of the last two coordinates relative to $c$. Consequently

$$
                   X_4=\{(0,0,t):t\in F\}.
$$

Take $F=\{0\}\cup\{1/m:m=1,2,\ldots\}$. Every component is a singleton. Taking the middle-thirds Cantor set gives uncountably many components.

## 2. Smooth congruent sites and arbitrary closed sets

**Realization theorem.** For any closed $F\subseteq\mathbb R^d$, $d\ge1$, four pairwise disjoint congruent compact convex bodies in $\mathbb R^{d+2}$ with smooth boundary and positive principal curvatures can be chosen so that

* $X_4=\{(0,0,t):t\in F\}$.
* A relatively open and closed part of $X_2$ is homeomorphic to $(\mathbb R^d\setminus F)\times(-1,1)$.
* A relatively open and closed part of $X_3$ is homeomorphic to $\mathbb R^d\setminus F$.

When $F$ is effectively closed, meaning that its complement is given as an enumerable union of rational open balls, the defining functions with every derivative, and the bodies in Hausdorff distance, are computable uniformly from this description.

**A smooth cut.** In coordinates $u\in\mathbb R,\ w\in\mathbb R^d$, choose a nonnegative smooth function $g$ positive exactly on

$$
              O=\{(u,w):u<0,\ -3w/u\notin F\}
$$

with $g\le1/4$ and Hessian of operator norm at most $1/2$ everywhere. Here and below smooth means $C^\infty$.

For completeness, cover $O$ by rational open balls with closure in $O$. For the effective version, enumerate balls whose closures lie in $u<0$ and map strictly inside a single enumerated complement ball $B(a,r)$. This can be certified by interval bounds on $u$ and on $r^2u^2-\|3w+au\|^2$, requiring the former strictly negative and the latter strictly positive. Arbitrarily small balls around any point of $O$ pass this test. Dovetail the tests, emitting at most one ball per stage, with blank stages allowed.

For a ball $B(b,\rho)$ emitted at stage $j\ge0$, take the bump $\exp(-1/q)$ where $q=1-\|z-b\|^2/\rho^2>0$, extended by zero elsewhere. Multiply by a positive rational so each partial derivative of order at most $j+2$, including the function, has supremum at most $2^{-j-4}/(d+1)$. These bounds can be obtained by differentiation. Each term on the ball is a bounded polynomial in $z-b$ times $q^{-m}\exp(-1/q)$, with the last factor bounded by $m!$ and tending to zero at the boundary. Sum the scaled bumps. The tail for every derivative has an effective geometric bound after finitely many terms, and the Hessian operator norm is at most $d+1$ times its largest absolute entry. This proves the stated bounds and effectivity, including at the boundary of $O$.

**The four sites.** Write points as $(x,y,w)$. For $s\in\{-1,1\}$ use the sublevel sets

$$
\begin{aligned}
A_s &: (sx-3)^2+y^2+\|w\|^2+g(3-sx,w)\le1,\\
B_s &: x^2+(sy-3)^2+\|w\|^2+g(sy-3,w)\le1.
\end{aligned}
$$

In local orthonormal coordinates about each center this is the same body $\|z\|^2+g(z_1,w)\le1$. Each contains the concentric half-ball and lies in its own unit ball. The Hessian of the defining function is bounded below by $3I/2$. Its gradient is nonzero on level one because the center has value zero and any critical point is a minimum. Restricting the Hessian to each tangent plane and dividing by the gradient norm proves positive curvature.

For a direct Hausdorff computation in local coordinates, sample a sufficiently fine rational grid in the cube $[-1,1]^{d+2}$, and retain points whose defining function is certified below one to a fixed precision. Every body point $z$ contracts to $(1-\delta)z$ with defining value at most $1-\delta$ by convexity. A computable uniform gradient bound on the cube therefore makes a sufficiently close grid point pass the test with margin $\delta/2$. For example, take mesh giving Euclidean error at most $\delta/(4(1+L))$ for a gradient bound $L$, use evaluation error $\delta/8$, and retain approximate values at most $1-\delta/4$. The retained points are inside and give Hausdorff error at most $2\delta$.

**Four ties.** Reflection interchanges $A_+$ and $A_-$, and each point of $A_+$ has first coordinate at least two. For $x>0$, reflecting a nearest point of $A_-$ strictly decreases its distance to the query. Thus equality within the pair is equivalent to $x=0$. The other pair gives $y=0$.

At $(0,0,t)$ put $R=\sqrt{9+\|t\|^2}$. The nearest point of each original ball has transverse coordinate $w=t/R$ and signed radial offset $-3/R$ from its center. The $A$ cut sees $u=3/R>0$, so both $A$ distances remain $R-1$. The $B$ cut sees $u=-3/R$, hence $-3w/u=t$. The original $B$ projections survive exactly for $t\in F$. Otherwise each $B$ distance strictly increases by uniqueness of the original projection and compactness. This proves the formula for $X_4$.

**Two and three ties.** On any $X_p$, the set of indices of the nearest sites is locally constant. Indeed, each inactive distance has a strict gap and there are finitely many distances. Each prescribed list of active indices therefore defines a relatively open and closed subset of $X_p$.

On $x=0$ put

$$
D_t(y)=\operatorname{dist}((0,y,t),B_+)^2
           -\operatorname{dist}((0,y,t),A_+)^2 .
$$

For $y'>y$ one has $D_t(y')\le D_t(y)-2(y'-y)$. To see this, subtract $y^2$ from each squared distance. The remainder is the infimum of affine functions of $y$ with slopes $-2a_y$ for site points $a$. For $B_+$ these slopes are at most $-4$, and for $A_+$ they are at least $-2$. Taking increments proves the bound.

Since $D_t(0)\ge0$, there is a unique root $b(t)\ge0$. It is zero exactly on $F$, and depends continuously on $t$ by the strict slope bound and joint continuity. For $y>0$ the nearer $B$ site is $B_+$, and for $y<0$ it is $B_-$. It follows that the exact pair $A_+,A_-$ occurs precisely at

$$
           (0,y,t),\qquad t\notin F,\quad |y|<b(t),
$$

and the exact triple $A_+,A_-,B_+$ occurs precisely at $(0,b(t),t)$ for $t\notin F$. Rescale $y$ by $b(t)$ in the first description. This proves the theorem. In particular, with $d=1$ and the countable compact set in Section 1, its complement has infinitely many interval components, so all three strata have infinitely many components in the same example.

## 3. A single computable configuration in three-space

Use the Manin integer graph in the following form. There is a fixed finite-dimensional integer polynomial of degree at most three whose integral zeros are vertices, joined by unit coordinate steps, with a computable sequence of marked vertices $m(n)$. For each computably enumerable equivalence relation $E$ on the natural numbers, some row $e$ satisfies

$$
m(2^e(2a+1))\longleftrightarrow m(2^e(2b+1))
                    \quad\Longleftrightarrow\quad a\,E\,b ,
$$

where the left-hand side denotes graph connectivity. The [cubic construction](Cubic.md) proves this assertion. Section 4 gives an independent elementary substitute if the polynomial presentation is omitted.

Enumerate all ordered pairs of mark indices by $i$, and let $W$ consist of the pairs that are connected. It is computably enumerable by searching finite walks. It is complete among enumerable predicates by using the equivalence relation that identifies $2a$ and $2a+1$ exactly when a given program halts on input $a$, leaving distinct pairs unrelated. Here the program is a fixed universal machine.

Build a closed subset of the line in blocks indexed by $i\ge0$. In the block starting at $c=4i$, include

* the closed interval $[c,c+1]$, with its open middle third removed if $i\in W$,
* the point $c+5/2$ exactly if $i\notin W$.

Include nothing else. The unmodified union of intervals and points is locally finite with computably open complement. On seeing $i$ enter $W$, enumerate the open middle third and a radius-$1/4$ neighborhood of the isolated point into the complement. This gives an effectively closed $F$ without a decision oracle.

Write $q(t)=(0,0,t)$. Apply Section 2 once. For each $i$, the following endpoints are guaranteed to belong to the stated stratum.

| Marked pair | Stratum | Same connected component exactly when |
|---|---|---|
| $q(c+2),q(c+3)$ | $X_2$ | $i\in W$ |
| $q(c),q(c+1)$ | $X_4$ | $i\notin W$ |

In the first row the pair lies in the relatively open and closed part parametrized by the complement of $F$. In the second row it lies on $F$ itself. On a line a connected set joining two points must contain the intervening interval. The same tests work for path components. This gives an enumerable-complete test and a co-enumerable-complete test on the indicated rational pairs for the **same four fixed computable bodies**. No claim about the complexity of all possible inputs is needed.

## 4. Preserving the marks themselves in five-space

Encoding pairs separately loses the incidence of different queries at a shared vertex. That loss can be avoided. Give every integer vector of the fixed cubic graph a distinct positive integer code $j$ by a computable bijection of the ambient lattice with the positive integers. Place each zero vertex at $v_j=(j,j^2,j^3)$ and draw the edges as straight segments. Denote the resulting subset of $\mathbb R^3$ by $F$.

Any four different points of this moment curve are affinely independent by the Vandermonde determinant, and no three are collinear. Thus segments intersect only at shared endpoints. A bounded box with first coordinate at most $M$ meets only vertices or segments with an endpoint of code at most $M$. These can be listed effectively by checking the finitely many low codes and all unit neighbors. This proves local finiteness and closedness. It also proves effective closedness by testing closed rational balls against that finite list of rational points and segments and enumerating each open ball whenever its closure misses that list.

Each graph component gives a path-connected subset. Every union of components is closed by local finiteness, so no connected subset joins two different graph components. Section 2 with $d=3$ now places this graph exactly in $X_4$ of four fixed computable smooth congruent bodies in $\mathbb R^5$. The marked points have integer coordinates. On every selected row, the equivalence relation on the original marks is preserved, for both paths and connected components.

**Independent check of the universality input without the degree bound.** A graph sufficient for all geometric conclusions has vertices $(e,a,s)$ for natural numbers $e,a,s$. Connect consecutive levels $s,s+1$ in every column $(e,a)$. Decode $s$ as a triple $(b,c,h)$ using a computable bijection. At that level join columns $b,c$ of row $e$ if program $e$ accepts $(b,c)$ within $h$ steps, ignoring loops. Neighbor lists are computable and have size at most three. For an equivalence relation enumerated by program $e$ in the sense of semidecision, accepted pairs give horizontal edges, and transitivity ensures that paths never merge two different classes. The marks are the vertices at level zero. This proves the needed universality independently. The cubic input gives the extra identification with unit moves on a single integer hypersurface.

## 5. The finiteness problem as an index set

Even with $X_4$ contained in a fixed line segment there is a uniform family for which finiteness of its component count is $\Sigma^0_3$-complete. This statement concerns the specified family indexed by enumerating programs.

Let $W_e$ be the set enumerated by program $e$. Apply Section 2 to

$$
               F_e=\{0\}\cup\{2^{-n}: n\ge0,\ n\notin W_e\}.
$$

The set is uniformly effectively closed. Begin with the computable complement of the full convergent sequence plus zero, and remove an isolated point by enumerating its radius-$2^{-n-2}$ neighborhood when $n$ enters $W_e$. All components are singletons. Thus finiteness means exactly

$$
          \exists N\ \forall n\ge N\ \exists s\quad n\in W_{e,s},
$$

where $s$ is a finite stage.

For hardness, consider any predicate $\exists i\,\forall j\,\exists t\, R(a,i,j,t)$ with decidable $R$. At stage $s$, let $l_i(s)$ be the largest $m\le s$ such that every $j<m$ has a witness $t\le s$. These lengths are nondecreasing, and unbounded exactly for the successful indices $i$. Maintain one marker for each $k\le s$, introducing marker $s$ at stage $s$. For every old marker $k$, if some $i\le k$ has increased its length, enumerate the old position and move the marker to a fresh position. Assign all new positions in consecutive order starting at zero, with no reuse. Every natural number is eventually assigned. If some $i$ succeeds, every marker $k\ge i$ moves infinitely often, leaving only finitely many positions unenumerated. Otherwise every marker stabilizes, leaving infinitely many. This uniform program proves the reduction.

## 6. A second use of the same smooth function for catalogue 711

The distance-distribution question in row 711 has an existing affirmative answer. Christoph Thäle and Philipp Tuchel, [*Realising atomless laws as distance distributions on metric measure spaces*, Theorem 1.1 and Corollary 1.2](https://arxiv.org/pdf/2608.28330#page=2), prove that an atomless probability law on the nonnegative half-line occurs as the distance between two independent samples of a common probability measure on a complete separable metric space exactly when zero belongs to its support. In particular, the support promise in the catalogue suffices.

Dropping that promise gives a decision problem. The same smooth cut as in Section 2 yields a uniformly computable family of smooth probability densities supported in $[0,2]$ for which realizability is $\Pi^0_2$-complete. In the same family of four bodies one can read the answer by asking whether the origin is an accumulation point of the two-tie stratum **along the axis**.

Indeed, let
$$
 U_e=(1,2)\cup\bigcup_{n\in W_e}(2^{-n-2},\,3\cdot 2^{-n-3}),
 \qquad F_e=\mathbb R\setminus U_e.
$$
Use the resulting function $g_e$ of Section 2. Then $h_e(t)=g_e(-1,t/3)$ is positive exactly on $U_e$. Its integral is positive by the fixed interval $(1,2)$, and computable by the effective uniform derivative bounds on a compact interval. Normalize by the integral. This gives the asserted smooth densities without any oracle for $W_e$. By the cited theorem, realizability holds exactly when $0\in\overline{U_e}$, equivalently when $W_e$ is infinite. The exact $X_2$ intersection with the axis is the copy of $U_e$ by the four-distance comparison in Section 2.

Infinitude is $\forall k\,\exists s\ (|W_{e,s}|\ge k)$. Conversely for any predicate $\forall j\,\exists t\,R(a,j,t)$ with decidable $R$, enumerate $m$ when witnesses have been found for all $j<m$. The enumerated set is infinite exactly for the true inputs. This proves the classification in this family. The reduction analyzes an algorithmic variant and credits the original existence result to Thäle and Tuchel.

These are written proofs. The geometric transfer has no accompanying Lean formalization here. A targeted search for later resolutions of the Moothathu question did not establish priority for the constructions.
