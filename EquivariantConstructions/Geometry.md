# Fast coding of finitely dependent colorings and nets

Write $E_1(u)=e^u$ and $E_{h+1}(u)=\exp(E_h(u))$. Fix any positive integer $h$. A **tail of height $h$** means an upper bound $C/E_h(ct)$ for the probability that the coding radius exceeds $t\ge1$, for positive constants $C,c$. The construction may depend on $h$. A coding radius certifies that changes outside the indicated neighborhood cannot affect the answer, on a conull set. Finite dependence means independence of the entire restrictions to any two sets at distance greater than a fixed deterministic constant.

**1. Graphs.** On every countable simple graph of maximum degree at most $\Delta<\infty$ there is an automorphism-equivariant finitary factor of independent uniform vertex labels giving a finitely dependent proper $(\Delta+1)$-coloring. Its coding radius at each vertex has a tail of height $h$, uniformly over the graphs and vertices. The dependence range can be taken $O(h+\sqrt{\Delta}\log(2+\Delta))$.

**2. Metric spaces.** Suppose $X$ is nonempty and proper, and satisfies either of these conditions.

* For every $a,b>0$ there is a uniform finite bound on the size of an $a$-separated set in a ball of radius $b$. Also for some $\rho>0$ and finite $D$, every ball of radius $r\le\rho$ is covered by $D$ balls of radius $r/2$.
* The group of surjective isometries acts cocompactly.

For every $m>0$ there is an isometry-equivariant finitary factor of an unmarked Poisson process on $X\times[0,\infty)$, of intensity $\lambda\otimes dt$ for an invariant full-support Radon measure $\lambda$, giving a finitely dependent strict $m$-net. Thus distinct sites have distance greater than $m$, and the closed $m$-balls cover $X$. On each bounded window the spatial coding radius has a tail of height $h$. Only a finite input time is needed almost surely, with no bound claimed on its tail.

The first condition includes complete connected Riemannian manifolds of fixed finite dimension with a uniform Ricci lower bound. Indeed Bishop–Gromov comparison bounds the volume ratio at radii $a/3$ and $2b+a$ at each center of a packing, and each larger ball contains the original $b$-ball. Summing over the disjoint small balls and using comparison also at the original center gives the packing bound, uniform as $b$ tends to zero with $a=b/2$. No positive lower bound on unit ball volumes is needed.

**3. Ordinary Poisson input.** For Euclidean $X=\mathbb R^d$, $d\ge1$, a single unmarked spatial Poisson process of any finite positive intensity suffices. The net is finitely dependent and fully isometry-equivariant, and for each fixed bounded window its coding radius satisfies

$$
 \Pr(R>t)\le C\exp(-ct^d).
$$

For a window containing a closed $m$-ball this order in the exponent is optimal even without finite dependence.

The starting points are the path method of [Timár](https://arxiv.org/abs/2402.17068), the construction in [Ganz, *Finitely dependent nets in every dimension*](https://hexagonmath.org/pdf/2612.08166v1), the stabilization argument of *Finitely dependent nets on every proper cocompact metric space*, and the special globes of [Soo and Wilkens, *Finitary isomorphisms of Poisson point processes*](https://arxiv.org/pdf/1805.04600). Two changes are important. We use a countable proper coloring to order paths before sampling their finite colors. We also separate the truncation depth from the radius budget. The extension beyond cocompactness uses a different invariant intensity at each small scale.

## Short monotone paths

Assume $\Delta\ge1$. Give vertices independent infinite bit strings. On each edge record the first bit position where its endpoints differ. Each vertex takes the set of pairs consisting of a recorded position on an incident edge and its own bit there. This set has at most $\Delta$ elements. Adjacent sets differ since at the position for their common edge each endpoint can record only its own bit. Enumerate all possible sets by increasing largest position, putting the empty set first and breaking ties deterministically. If all positions at a vertex are at most $k$, its positive integer label is at most $C_\Delta(1+k)^\Delta$. The probability of any larger position is at most $\Delta 2^{-k}$.

Repeat the same operation using the binary digits of the current positive integers, least significant first and padded with zeros. If the current labels in the closed neighborhood are at most $M$, the new label is at most $C'_\Delta(1+\log M)^\Delta$. Each repetition takes just one more edge of input. More explicitly, if $p_i(x)$ is the supremum of the label tail after $i$ repetitions following the initial operation, then for large $x$,

$$
 p_0(x)\le C e^{-c x^{1/\Delta}},\qquad
 p_{i+1}(x)\le(\Delta+1)p_i\big(\exp(c x^{1/\Delta})\big).
$$

In the second bound choose $c$ small enough for the displayed label bound. Thus $p_i(x)\le C_i/E_{i+1}(c_i x^{1/\Delta})$ by induction, since $(\exp(c x^{1/\Delta}))^{1/\Delta}=\exp((c/\Delta)x^{1/\Delta})$. After $h+1$ repetitions the label tail is at most $C/E_{h+1}(c x)$.

Orient each edge toward the larger label. Any monotone path of length $l$ starting at $v$, in either direction, forces a label at least $l+1$ in the ball of radius $l$. The union bound costs at most $(1+\Delta)^{l+1}$, so the probability is still at most $C/E_{h+1}(c' l)$. All constants in this section are uniform conditional on any given graph independent of the fresh marks.

Using separate continuous priorities, classify each oriented edge by the rank of its head among the tail's neighbors and the rank of its tail among the head's neighbors. Each of the $\Delta^2$ classes has at most one incoming and one outgoing edge per vertex. Strict increase and the path bound give only finite directed paths, counting isolated vertices. On every path independently sample a segment of the stationary one-dependent proper four-coloring of [Holroyd and Liggett](https://arxiv.org/abs/1403.2448) from a fresh uniform at its first vertex, reserved for this class. Independent streams come from splitting the original bits. The tuple of colors is proper.

Conditional on the oriented classes, the law on a finite vertex set depends only on the induced directed edges there. Each run has its stationary segment law, and gaps of at least one omitted vertex make the runs independent, by one-dependence. This also gives conditional independence across sets at distance greater than one. Induced classes use only $O(h+1)$ layers of the input. Thus the tuple is finitely dependent with range $O(h+1)$. To actually obtain a tuple, trace its paths to the ends and check all incident edges. Except with probability $C/E_{h+1}(cl)$ this needs only $l+O(h+1)$ layers. The tuple palette of size $q=4^{\Delta^2}$ already suffices below.

To obtain the smaller palette apply the local color reduction of [Akbari et al., Lemma 6.12](https://arxiv.org/pdf/2403.01903#page=35) to this proper tuple coloring. At each vertex number the incident edges in order of independent fresh continuous marks on the neighbors. This yields equivariant port numbers in one layer. The deterministic reduction works for every numbering on a countable graph and uses $O(\log^* q+\sqrt{\Delta}\log(2+\Delta))$ layers to reach $\Delta+1$ colors. For fixed $\Delta$ the added radius is bounded, and a union over a bounded number of vertices preserves the claimed tail. Since $\log^*q=O(1+\log^*\Delta)$, the stated dependence bound follows. On an edgeless graph one color suffices. The finite dependence result without this coding estimate also appears in Lemma 6.14 of the same work.

**Lattices.** On $\mathbb Z^d$ four colors suffice, and on $\mathbb Z$ three suffice. Apply the graph result to the graph joining sites within the fixed range $m(d)$ of [Holroyd, Proposition 14](https://arxiv.org/pdf/2305.13980#page=12). His randomized isometry-equivariant block factor turns the resulting coloring into a nearest-neighbor four-coloring. Fresh independent marks and a bounded enlargement of the input preserve both finite dependence and the height-$h$ tail. For the line use the graph assertion directly. For every fixed $h\ge2$ this gives a quantitative answer to [Holroyd’s Question (3)](https://arxiv.org/pdf/2305.13980#page=13).

For later use we can sweep the tuple colors directly to retain a maximal independent set. On a random locally finite set with the graph joining sites at distance at most $s$ and degree bounded by a constant, this thinning adds $O_{\Delta,h}(s)$ to the dependence range. Indeed its law on a bounded window uses the old configuration only within a fixed number of graph layers, and conditional marginals factor on well separated windows by the run argument. Independent unused marks may be retained. To see the actual answer on a window one needs the graph in its $(q+l+O(h+1))s$ enlargement unless a monotone path of length $l$ starts within $qs$ of the window. This is a certificate, since termination of each path is checked.

## Uniform proposals without cocompactness

Assume the first metric condition. Put $G=\operatorname{Isom}(X)$. The space is separable by compact exhaustion. The set of isometries moving one fixed point a bounded distance (with closed bound) is compact in the compact-open topology, by diagonal extraction for the maps and their inverses on a countable dense set. Thus $G$ is locally compact and second countable, orbits are closed, and the orbit maps are proper. Distances between orbits define a metric on the separable quotient, since one point can be held fixed when minimizing and a bounded minimizing sequence has a convergent subsequence.

For each $s\le\rho/20$ take a maximal family of orbits separated in the quotient by at least $s/8$. It is countable. On each chosen orbit use the pushforward of left Haar measure from $G$, normalized to give mass one to an open ball of radius $s/8$ about an orbit point. This is positive and finite by continuity and properness, and the same at every orbit point. Let $\lambda_s$ be the sum. Uniformly in $y$ and $s$,

$$
 \lambda_s(B(y,s/4))\ge1,\qquad
 \lambda_s(B(y,2s))\le C_D .
$$

The first bound follows from maximality. For the second, representatives of the orbits meeting the ball form a packing there. On each such orbit a maximal $s/8$-separated subset of its intersection with the ball covers that intersection by open $s/8$-balls. Both packing counts are bounded by iterated local doubling. This also shows local finiteness.

Choose $s_0\le\rho/20$ positive, put $s_j=2^{-j}s_0$, and use independent Poisson streams of intensities $\lambda_{s_j}\otimes dt$. They and a separate full-support stream can be read from one process with intensity $\lambda\otimes dt$ for $\lambda=\sum_j w_j\lambda_{s_j}$, using strictly positive weights making the sum finite on compact sets by diagonal choice. This measure has full support by the lower bound. To obtain one unit of stream $j$ use a disjoint time interval of length $1/w_j$, thin with probability $w_j\,d\lambda_{s_j}/d\lambda$ and rescale time. The derivative can be chosen constant on each of the countably many participating orbits, since measures on a common orbit are proportional. Interleave countably many such intervals with unit intervals for the full-support stream. Independent uniform marks are available by partitioning the binary digits of each original fractional arrival time into independent subsequences, retaining one as a new fractional time before thinning. The independent marking law follows by conditioning on the unordered spatial points in each unit time slab, locally on finite-measure windows. This works even at atoms, and costs at most rounding up the input time.

## Spatial budget independent of depth

At level $j$ start empty and make $(j+1)^2$ independent unit-time passes. Add every arrival isolated within distance $s_j$ in its pass and farther than $s_j$ from earlier additions at that level. Call the result $A_j$. These decisions read at most $2(j+1)^2s_j$ in space. A given $y$ has probability at least $e^{-C_D}$ in each pass of one arrival within $s_j/4$ and no other within $2s_j$. Then a site is within $5s_j/4$ of $y$, since even a blocking earlier site suffices. A fixed compact set has a cover by $C_K D^{j+O(1)}$ balls of radius $s_j/4$ by local doubling. Thus $A_j$ covers that set at radius $2s_j$ with failure probability at most $C_K D^{j+O(1)}e^{-c(j+1)^2}$.

For a truncation at $n$, set $P_n=A_n$, then in descending order set

$$
 P_j=A_j\cup I_j\{x\in P_{j+1}:d(x,A_j)>2s_j\},
$$

where $I_j$ is the maximal independent thinning at distance $s_j$. Fresh marks for each stage are reserved at every arrival and reused in the same way across truncations. The input separation exceeds $s_j/2$, so local doubling bounds the degree uniformly. Separation in $P_j$ exceeds $s_j$, and every point of $P_{j+1}$ lies within $2s_j$ of $P_j$. The dependence ranges at the top are bounded uniformly by $C\sum_{j\ge0}(1+(j+1)^2)s_j$, by the thinning bound, the pass radii and the deletion test.

Fix a compact window $K$ and a positive integer budget parameter $t$. For bookkeeping use the extended distance given by infimal chain length with steps of original length at most $L$, where $L$ is any fixed constant larger than $10s_0$. It dominates the original distance, coincides with it locally, and its closed bounded neighborhoods of compact sets are compact. Its radius $u$ neighborhood of $K$ is covered by $C_K e^{Cu}$ balls of radius $s_0$. Indeed partition a chain of length at most $u+1$ greedily into segments of length at most $2L$, each except the last longer than $L$. Each $s_0$-ball enlarged by $2L$ can be covered by a bounded number of $s_0$-balls by fixed-scale packing. It follows that a set separated by $s_j/2$ in that neighborhood has size at most $C_K e^{Cu+Cj}$ by local doubling.

At step $j<n$ allow monotone path length $l_j=t+j$. Successive enlargements in chain distance of

$$
 b_j=C\big(q+h+l_j+(j+1)^2\big)s_j
$$

cover the required observations, with $C$ sufficiently large, including the deletion test and the passes. Their sum is at most $C_0(t+1)$ **independently of $n$**. Use the same allowance for the bottom passes. Let $K_t$ be the closed chain neighborhood of this last total radius around $K$. Conditional on each thinning input, the union bound for paths starting in $K_t$ and then the sum over steps give failure probability at most

$$
 C_K\sum_{j\ge0} e^{C(t+j)} / E_{h+1}(c(t+j))
 \le C'_K/E_h(c't).
$$

The other possible failure is that $A_n$ fails to cover $K_t$ at radius $2s_n$. For fixed $t$ this probability tends to zero as $n$ tends to infinity.

On success the answer on $K$ is certified for every deeper truncation. Put $W_0=K$ and let $W_{j+1}$ be the closed $b_j$-enlargement of $W_j$ in chain distance. At the bottom one need only certify that $A_n$ covers $W_n$ within $2s_n$, reading the buffered passes inside $W_{n+1}\subseteq K_t$. This deletes all inherited points on $W_n$. Coverage of the whole of $K_t$ is used only for the probability bound. The covering test uses the buffered passes and can be made on a countable dense subset of that window. At each previous step all paths needed by the sweep and all incident edge checks are contained in the next queried window. Induction gives agreement up to the top, even if input outside the budget is changed. Only these queried tests are needed, not tests beyond the budget.

For each $t$ the probability of no such finite certificate at any depth is bounded by $C'_K/E_h(c't)$ by sending $n$ to infinity at fixed $t$. Hence certificates exist almost surely and the configurations stabilize locally by compact exhaustion. The equivariant limit has the claimed radius tail, strict separation and the common finite dependence bound, the latter by passing to limits of factorizations of bounded restriction tests. Independence on arbitrary separated Borel sets follows by exhaustion. Almost surely each compact window is covered by $A_n$ at radius $2s_n$ eventually by summability. The displacement bounds and stabilization on a larger compact window now give covering at radius $4s_0$ in the limit.

## Lifting and filling

In the first case use those limit sites as centers. In the cocompact case use the following reduction, recalled from *Finitely dependent nets on every proper cocompact metric space*. Fix $o\in X$, let $H=G_o$, and take an open almost connected subgroup $O$ containing $H$. Indeed in the totally disconnected group $G/G^\circ$ intersect the conjugates of a compact open subgroup under the compact image of $H$. There are finitely many by openness of the normalizer. Multiply the intersection by that compact image and take the preimage in $G$. By Gleason–Yamabe there is a compact normal $N$ of $O$ with Lie quotient, see [Reid and Wesolek, §2.2](https://arxiv.org/pdf/1601.07317#page=7).

Project the coarsely dense orbit $Go=G/H$ onto $Y=G/(HN)$ by $p$. This map is proper by compactness of $HN$. The open pieces given by translates of $O/(HN)$ carry an invariant Riemannian metric by averaging over the compact stabilizer in the Lie quotient. Use infinite distance across connected components. They are countably many isometric homogeneous manifolds. Each positive-dimensional component satisfies the first metric condition by homogeneity and local Euclidean comparison. Use independent constructions there with invariant volume (the normalized orbit measures are multiples of it). For point components use the first arrival at each point. The proofs apply with invariance under the given transitive action.

Use a Poisson stream on $Go$ of invariant orbit intensity, projecting to the required volume up to constant scaling. Lift each selected site to its source arrival. Conditional on the projected data, these lifts are independent by Poisson marking, with the invariant conditional probabilities on the compact fibers. This stream and a separate invariant full-support stream on $X$ can again be obtained by time splitting and thinning, using a weighted sum of the orbit measures at a countable dense set together with $o$.

For $x,x'\in Go$ with projections in one component,

$$
 d_X(x,x')\le C(1+d_Y(px,px')).
$$

For projected distance at most one this follows by translating $x$ to $o$ and using properness of $p$. Subdivide a minimizing geodesic and take arbitrary lifts to get the general bound. Thus the lifted centers have bounded covering radius, finite dependence by conditional independence of the lifts, and the asserted coding tail on compact windows by projecting the window intersected with $Go$ and lifting the queried neighborhoods. Also each fixed-radius ball has a uniform bound on its number of centers. Translate one center in the ball to $o$ and use separation in the projection of the compact doubled ball intersected with $Go$.

In both cases choose $r$ larger than the covering radius. Use the tuple coloring on centers with threshold $s=2r+m$, of bounded degree. In color order, at every center $x$ process the arrivals of the full-support stream in the open $r$-ball about $x$ in time order. Accept a point exactly if its distance to all accepted points exceeds $m$, starting the whole procedure empty. Equal-color balls are pairwise farther than $m$ apart. In each ball only finitely many acceptances are possible by compactness of its closure. Almost surely the arrivals there are dense conditional on the centers, so at the last acceptance or earlier the whole ball is covered by closed $m$-balls of accepted sites. Indeed an uncovered relatively open patch would force a further acceptance. This test can be made on a countable dense set, using only accepted sites within $r+m$ of $x$. The final net is strict.

The sweep reads boundedly many layers of the colored centers and a fixed spatial enlargement of the independent stream, hence has finite dependence. For the coding tail, start with the fixed compact enlargement required by the sweep. Failure to trace the necessary coloring paths in $t$ steps has probability at most $C_K/E_{h+1}(ct)$. To learn all centers and reserved marks for these steps in the first case we can take $L>s$ in the chain estimate and cover the reachable region by $C_K e^{Ct}$ fixed-radius balls. The earlier coding estimate for centers is uniform on such balls, since the packing and pass estimates are uniform and the bottom failure vanishes at each fixed budget. In the cocompact case instead cover the reachable part of $Go$ by $C_K e^{Ct}$ translates of a fixed compact patch. Indeed possible locations belong to $K_0 K_1^{t+O(h+1)}o$, where $K_0$ is the compact preimage of the starting window under evaluation at $o$, and $K_1=\{g:d(o,go)\le s\}$ is compact. For a relatively compact open identity neighborhood $U$, cover $K_0$ and $\overline U K_1$ by finitely many left translates of $U$ and iterate. Discard patches missing the product. The retained patches lie at distance $O_K(t+1)$ from the window, and the center coding bounds are uniform by equivariance.

In either case take budget $t$ for each patch. In the previous construction use height $h+1$ instead of $h$ for centers, so that the union bound with the exponential number of patches leaves a tail of height $h$. All observations stay within original distance $O_K(t+1)$ and require only finite time almost surely. This proves the second assertion.

## One spatial Poisson process

Use the isometry-equivariant selection rule of Soo and Wilkens, [§2, properties (a)–(d), Proposition 8 and Corollary 9](https://arxiv.org/pdf/1805.04600#page=7). It selects disjoint unit balls called globes. A special globe has exactly one point. The special centers in any region are determined by the input within a fixed enlargement by property (d), applied in both directions. Conditional on the special globes and the exterior data, the single points relative to their centers are independent uniform points of the unit ball.

Consequently the probability of fewer than $d$ special centers in $B(0,t)$ is at most $C e^{-ct^d}$. Indeed some fixed ball has a positive probability of containing a special center by existence of special globes. Pack a constant times $t^d$ translates with disjoint determining neighborhoods and use the binomial bound.

At each special center keep the direction to its unique point and split the $d$th power of the radial distance into two independent uniforms by binary digits. Use one for ties. At each center take the directions of its $d$ nearest special centers including itself, ordered by distance with these tie marks. Gram–Schmidt gives a frame equivariant under all orthogonal transformations, almost surely simultaneously at all centers by conditional independence and absolute continuity of directions (for $d=1$ take the sign). The second uniforms remain independent conditional on the centers, tie marks and directions. From each such uniform generate a standard space-time Poisson process on all of $\mathbb R^d\times[0,\infty)$ in the corresponding frame based at its center. A measurable sampler exists, for instance by independent counts and positions in unit boxes. Restrict each process to its center's spatial Voronoi cell, with ties resolved by the same marks. Conditional on the partition and frames the union is exactly a standard space-time Poisson process by independent restriction.

If $B(0,t)$ contains $d$ special centers, then on $B(0,t)$ this entire space-time process is determined within $B(0,7t+O(1))$. Every relevant nearest center is within $3t$ of the origin, and for its frame there are already $d$ candidates within $4t$ of it. The selection rule costs only the fixed extra buffer. Apply the second assertion with height two, rescaling time for the constant density of $\lambda$. For a fixed bounded window, the failure of its space-time coding budget $t/2$ and failure of the special-center count together have probability at most $C e^{-ct^d}$ for large $t$. On success all input is determined within spatial radius $O(t)$, proving the upper bound.

Finally let the window be the closed $m$-ball at zero. A stationary locally finite strict net has no deterministic site with positive probability, by stationarity and integration over a ball. Its restriction to this window is nonempty almost surely, hence cannot equal any fixed configuration with positive probability. On the event that the spatial input is empty throughout the ball of radius $m+t$, a radius at most $t$ would force a single fixed answer throughout this positive-probability event. Thus almost surely on that event the coding radius exceeds $t$. At intensity $\gamma$ the event has probability $\exp(-\gamma |B(0,1)|(m+t)^d)$. The same argument with the enlarged window gives the order claimed for any bounded window containing an $m$-ball. $\square$
