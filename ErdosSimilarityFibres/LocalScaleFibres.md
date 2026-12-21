# Local covering of dilations over individual base points

Compare the weighted-coordinate method of lings520 in [Left to Solve, Erdős 120, R2.H2, note 2892200](https://lefttosolve.com/p/Erdos120.erdos_120.R2.H2) and the null-set examples of flash631 and theopavlove in notes 1537284 and 2494994 there. We seek estimates at a fixed base point after discarding a small part of the original set.

Let $A\subset\mathbb R$ be infinite and bounded, $a\in\overline A$, $U=A-a$. For compact $E\subset[0,1]$ put
$$
 S_y(E)=\{t\ne0:y+tU\subseteq E\}.
$$
Whenever $t\in S_y(E)$ we have $y\in E$. Our aim is to remove a little more of $E$ so every remaining copy belongs to a large family of copies in the original $E$ with exactly the same base point.

Fix a compact interval $I$ away from zero. At level $q\ge1$ take $n_q=2^q$ probes $u_{qj}\in U$ and $d_q\ge1$ frequencies $\lambda_{qi}$. Form the torus columns
$$
 v_{qj}(t)=(\lambda_{qi}t u_{qj}\bmod 1)_{i=1}^{d_q}.
$$
Require that for each $t\in I$ and $q$ these $n_q$ columns have pairwise distance at least $1/8$ in maximum circle distance. Call the sequence of choices a schedule. With $a$ an accumulation point and $I\subset\{t:R\le|t|\le2R\}$, schedules always exist. Choose $u_j\in U$ on one side of zero with $0<|u_{j+1}|<|u_j|/100$. At level $q$ use the first $n_q$ points and frequencies $1/(6R|u_i|)$ for those indices. For $i<j$ coordinate $i$ separates columns $i,j$ by at least $0.99/6$ and at most $1/3$.

Bin every entry at each level into $128d_q$ equal half-open circle intervals. A level $q$ cylinder in $I$ specifies all bins through level $q$. Fix $b_q>0$ summable with $n_q b_q\to\infty$. Put $h_q=\exp(-n_q b_q)$.

**Theorem.** Given $\epsilon>0$, a compact $E\subset[0,1]$ and countably many choices of $(a,I,\text{schedule},(b_q))$, there exists a compact $E'\subseteq E$ with $|E\setminus E'|<\epsilon$ satisfying the following for each choice. There is a level $Q$ independent of $y$ such that whenever $S_y(E')\cap I$ is nonempty there is a Borel probability $\mu_y$ supported on $S_y(E)\cap I$ with
$$
 \mu_y(D)\le h_q
$$
for every cylinder $D$ at every level $q\ge Q$.

One may include restrictions to all closed rational subintervals of $I$. Thus every surviving interior scale has, in each neighborhood, uncountably many original scales at the same base point supporting such a probability. The threshold may depend on the neighborhood. For $b_q=q^{-2}$ this forces at least $\exp(2^q/q^2)$ different observation histories for every sufficiently large $q$. If each original fibre in a band is countable, all copies in that band can be eliminated at arbitrarily small extra cost.

The distinction between $E$ and $E'$ matters. We make no assertion about mass bounds on the restricted fibres of $E'$ itself.

## The finite cuts

Fix one choice and a starting level $Q$. Call a base point $y\in E$ cheap if $K_y=S_y(E)\cap I$ has a finite cover by cylinders of levels at least $Q$ having total weight less than one, where a level $q$ cylinder costs $h_q$.

There are countably many candidate covers. For each candidate the set of $y$ for which it works is Borel. The incidence set of $(y,t)$ is compact in $E\times I$, and the complement in $I$ of any finite union of cylinders is a finite union of intervals and points since the observations are linear modulo one on a bounded interval. Thus the parameters missed by a candidate project onto a countable union of compact sets. Choose the first working cover in a fixed enumeration for each cheap $y$. This choice is measurable.

For noncheap $y$ retain only cylinders meeting $K_y$, ordered by refinement from level $Q$ under an artificial root. Each node has capacity $h_q$ at its level. Every finite truncation admits a unit flow from the root to the last level. Indeed the maximum flow down each subtree equals the minimum of its node capacity and the sum of the children's maxima, starting with capacity at the leaves. The minimum cut cost obeys the same recursion, with the sum taken at the artificial root. Each cut covers $K_y$ and costs at least one. A diagonal limit gives a coherent unit flow and hence a probability on infinite paths.

Map each path to the minimum of the intersection of the nested compact sets $\overline{D\cap K_y}$ for its successive cylinders $D$. This map is measurable as the limit of successive minima. At a fixed level at most three node closures can contain any given scale, corresponding to membership or approach from the left or right, since the ambient cylinders are finite unions of intervals and points. The projected probability assigns to any point mass at most $3h_q$ for every $q\ge Q$, hence zero. Outside the countably many boundary points each projected scale belongs to the actual cylinders of its path. This proves the mass bounds.

## Deleting cheap fibres simultaneously

Assign a positive budget to each choice so the sum is below $\epsilon$. At level $q$ write $n=n_q$, $d=d_q$, $b=b_q$ and $\rho=1/(128d)$. Take $Q$ sufficiently large that $p_q=b+q/n<1$ for $q\ge Q$.

For each such level divide the torus into half-open cubes of side $1/16$. Independently mark each cube with probability $p_q$. Pull the closed $\rho$-neighborhoods of the marked cubes back to $[0,1]$ by the map
$$
 z\longmapsto(\lambda_{qi}z)_i+\theta\pmod 1
$$
where $\theta$ is an independent uniform torus shift. The expected cost is at most $p_q(1+32\rho)^d\le e^{1/4}p_q$ by translation invariance.

Fix one representative scale $t_D$ in every nonempty level $q$ cylinder $D$. For each cheap $y$, examine the level $q$ cylinders of its chosen cover. For each such $D$, add the columns $v_{qj}(t_D)$ to the torus image of $y$. They occupy $n$ distinct cubes. Conditional on $\theta$, the probability all those cubes are unmarked is at most $\exp(-np_q)$. If any cube is marked then for every $t\in D$ at least one position $y+t u_{qj}$ belongs to the pullback, provided all positions lie in $E$. This follows from the bin width $\rho$.

Also delete the cheap base points where some level $q$ cylinder in their chosen cover has all cubes unmarked. This is measurable by the choice rule. Each cover has fewer than $\exp(nb)$ cylinders at that level. By the union bound and integration this extra deletion has expected cost at most $\exp(-q)$. Its legitimacy uses $y\in E$ for every surviving copy in a compact subset of $E$.

Thus the total expected cost is at most
$$
 \sum_{q\ge Q}\left(e^{1/4}(b_q+q/2^q)+e^{-q}\right),
$$
which tends to zero. Choose $Q$ so this is below the assigned budget, fix an outcome below that budget and enlarge the deletion to a relatively open set by outer regularity. No cheap base point can support a surviving copy at a scale in $I$. Finally intersect the remaining compact sets over the countably many choices. The noncheap case proved above gives the claim.

For related restrictions on exceptional scales without fixing the base point, see [Kulkarni and Mora Cuéllar](https://arxiv.org/abs/2611.15734). The argument here works even when different base points need entirely different covering families.


## Restricted parameter families

The same proof works with every $S_y$ restricted by $(y,t)\in F$ for any fixed compact set $F$ in the base-scale plane. The only change is to intersect the compact incidence set with $F$ before choosing the covers. Thus for any countable collection of compact or countable unions of compact parameter families with countable vertical sections, one compact set of arbitrarily large measure in $[0,1]$ can exclude **all** copies from those families. For schedules at a base $a$ that is not an accumulation point, use an accumulation point $a_*$ to find the sequence of probes as above and add $a_*-a$ to each probe. This adds a common torus translation to the columns and preserves pairwise separation. Use countably many bands with scale magnitudes between $2^j$ and $2^{j+1}$ and take $E=[0,1]$ initially.
