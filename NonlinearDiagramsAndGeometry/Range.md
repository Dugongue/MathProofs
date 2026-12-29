# Finitely dependent nets on every proper cocompact metric space

**Theorem.** Let $X$ be a nonempty proper metric space whose group of surjective isometries acts cocompactly. For every $m>0$ there exists an isometry-invariant random locally finite set $Z$ such that almost surely

$$
 d(z,z')>m\quad(z\ne z'\in Z),\qquad
 X=\bigcup_{z\in Z}\overline B(z,m).
$$

There is a finite deterministic $R$ such that restrictions of $Z$ to any two Borel sets at distance greater than $R$ are independent. Moreover $Z$ is an equivariant finitary factor of an unmarked Poisson process on $X\times[0,\infty)$ with intensity $\lambda\otimes dt$ for some invariant full-support Radon measure $\lambda$. For each bounded window $W$ there is a spatial coding radius $T_W$ with

$$
 \Pr(T_W>t)\le C_W\exp(-c_W t\log(2+t))\qquad(t\ge1).
$$

This means that on a conull set, the configuration in $W$ is determined by the input in the $T_W$-neighborhood of $W$ up to an almost surely finite time. No tail bound on that time is asserted. We use independent sequences of uniform marks during the construction. They can be obtained equivariantly from the unmarked input. In each unit time interval, divide the binary digits of the fractional arrival time into countably many disjoint infinite subsequences. Use the first as a new fractional time and the others as marks. Conditional on the count and unordered spatial locations in any finite spatial window within that interval, the original time coordinates have the independent uniform marking law. Thus the resulting marked process has the required distribution, including at atoms of the spatial intensity. The change commutes with spatial isometries and requires reading only through the end of the last inspected time interval. It does not enlarge the spatial coding radius. In the homogeneous case one may take any nonzero invariant Radon measure up to time rescaling.

The theorem includes every proper homogeneous space, with no assumption on dimension, small-scale metric entropy, or volume growth. For instance it applies to $\mathbb R$ times any countable product of circles of diameters decreasing to zero with the supremum metric, regardless of the rate of decrease. The tail circles have vanishing diameter, so this space is proper, and translations act transitively. It also applies to a locally compact second-countable group with any compatible proper left-invariant metric, with invariance under **all** isometries. We make no uniform claim on $R$ as the space or scale varies.

David Ganz, [*Finitely dependent nets in every dimension*](https://hexagonmath.org/pdf/2612.08166v1), proves existence with quantitative range on complete doubling spaces. We use the directed path coloring and final filling ideas of that work. Our two additional ingredients are a compact-fiber reduction of a single orbit and a multiscale construction in which finite observations certify stabilization. The orbit reduction replaces the metric at small scales by one on a smooth manifold. A deterministic dependence range will follow from the laws of the finite constructions. A separate argument controls how far a realization must read its input.

## 1. Coloring and thinning

Suppose a random locally finite point set carries the graph joining exactly the distinct points at distance at most $s$ and degrees at most a fixed $\Delta$. Old marks may be retained. Use fresh independent marks conditional on the old configuration. Orient each edge from lower to higher independent continuous priority. Give the edge $v\to w$ the ordered pair consisting of the rank of $w$ among the neighbors of $v$ and the rank of $v$ among the neighbors of $w$, in increasing priority. Each of the $\Delta^2$ classes consists of directed paths and isolated vertices. Cycles are impossible, and from any given vertex the conditional probability of a strictly increasing or decreasing path of length $l$ is at most

$$
 2\Delta^l/(l+1)! . \tag{1}
$$

This follows by bounding the number of simple paths and comparing the orders of the priorities along each one. Thus all paths are finite almost surely.

On each path independently sample a segment of the stationary one-dependent proper four-coloring of the integers of [Holroyd and Liggett](https://arxiv.org/abs/1403.2448), in its directed order, using a fresh uniform at the first point reserved for this class. The tuple over the classes gives a proper coloring with $q=4^{\Delta^2}$ colors. For the edgeless graph take one color.

*Dependence.* Conditional on the graph and the priorities, the marginal on a finite set depends only on the induced directed edges in each class. Indeed the runs within a path are separated by at least two steps, hence independent by one-dependence, and their laws depend only on length by stationarity. In particular conditional marginals on two windows farther than $s$ apart factor. The induced edge classes for a window need only its $s$-neighborhood. Thus coloring adds at most $2s$ to the previous dependence range. Here and below the assertions for bounded windows extend to arbitrary Borel sets by exhaustion. Independent marking alone preserves range.

*Observation.* To color a point, trace the whole path in each class containing it, checking all needed edge ranks. Incident classes can be found within distance $2s$. If all monotone paths starting at the point have length less than $l$, the required input lies within $(l+2)s$. These checks certify the answer under changes beyond the inspected region.

A greedy sweep of colors in fixed order gives a maximal independent subset. It reads at most $q$ further steps and hence increases the dependence range, including coloring, by at most $(2+2q)s$. It retains a set with mutual distances greater than $s$ and moves each discarded point by at most $s$ to a retained one. The actual observation for the sweep on a window costs at most $(q+l+2)s$ if the monotone paths starting at every point within $qs$ of that window have length less than $l$.

## 2. A finitary construction on a homogeneous manifold

Let $Y$ be a connected homogeneous Riemannian manifold of dimension $d>0$. Its Riemannian metric is complete by homogeneity, hence proper. Fix $s_0>0$ sufficiently small that balls of radii at most $10s_0$ have volumes between $c r^d$ and $C r^d$ for constants $0<c<C$ depending on $Y$. A single normal coordinate neighborhood suffices by homogeneity. Write $s_j=2^{-j}s_0$ for $j\ge0$.

For a fixed compact set $B$ and $u\ge0$, the $u$-neighborhood of $B$ has a cover by at most

$$
 C_B e^{C u} 2^{jd}
 \tag{2}
$$

balls of radius $s_j/4$. Indeed balls of radius $2s_0$ are covered by uniformly many balls of radius $s_0$ by packing, so one can iterate along minimizing geodesics and finally refine by the volume bounds. The same estimate with changed constants bounds the number of points of separation at least $s_j/2$ in this neighborhood.

Take independent marked space-time Poisson inputs for the scales, with spatial intensity Riemannian volume per unit time. At scale $j$, make $(j+1)^2$ independent passes of intensity $s_j^{-d}$ per pass. All passes can be obtained by assigning disjoint successive finite time intervals. Start empty at that scale. Add every arrival with no other arrival of its pass within $s_j$ and no previously added point within $s_j$. The resulting set $A_j$ has separation greater than $s_j$ and deterministic observation radius at most $2(j+1)^2s_j$, by tracing previous passes.

For a fixed point $y$, each pass has probability bounded below by a positive constant of exactly one arrival in the ball of radius $s_j/4$ around $y$ and no other in the ball of radius $2s_j$. The volume bounds give this uniformly. On success there is an added point within $5s_j/4$, possibly one blocking the arrival. Hence, with $B^{+u}$ denoting a closed neighborhood,

$$
 \Pr\{B^{+u}\text{ is not covered by closed }2s_j\text{-balls of }A_j\}
 \le C_B e^{Cu}2^{jd}\exp(-c(j+1)^2).
 \tag{3}
$$

Use (2) and a union bound. This estimate is for covering at twice the separation scale. It does not require exact saturation.

### Recursion and deterministic range

For a finite truncation at $n$ put $P_n^{(n)}=A_n$. In decreasing order $j=n-1,\ldots,0$ put

$$
 P_j^{(n)}
 =A_j\cup I_j\big(P_{j+1}^{(n)}\setminus A_j^{+2s_j}\big),
 \tag{4}
$$

where $I_j$ is the coloring and greedy thinning in Section 1 for threshold $s_j$. The inherited input has separation greater than $s_j/2$, so the degree bound $\Delta$ and palette size $q$ are uniform by the volume estimates. Every retained point keeps its original Poisson label, including unused independent marks for every later thinning. The same marks are used in all truncations. A new step only reads marks reserved for that step.

The separation of $P_j^{(n)}$ exceeds $s_j$. Every point of $P_{j+1}^{(n)}$ lies within $2s_j$ of $P_j^{(n)}$. Each $P_0^{(n)}$, including any independent unused marks, has dependence range bounded by

$$
 C\sum_{j\ge0}\big((j+1)^2+q+1\big)s_j<\infty .
 \tag{5}
$$

Indeed the independent $A_j$ has range at most $4(j+1)^2s_j$, the deletion step reads distance $2s_j$, and the thinning range bound is that of Section 1.

### Finite certificates

Fix a compact window $B$. For a truncation $n$ set $l=n+1$. To determine the zeroth level on $B$, allow successive enlargement of the queried region by

$$
 b_j=(q+l+10+4(j+1)^2)s_j
$$

at level $j$, including the test for membership in $A_j^{+2s_j}$ and the observations producing $A_j$. The sum through $n$ is at most $C_0(n+1)$ for a fixed $C_0$. Consider the following sufficient events for the finite construction.

1. The set $A_n$ covers $B^{+C_0(n+1)}$ at radius $2s_n$.
2. At every $j<n$, no increasing or decreasing path of length $l$ starts in $B^{+C_0(n+1)}$ in the input graph to $I_j$ with its fresh priorities.

The first failure probability is bounded by (3). For the second, conditional on the input to each thinning before the fresh priorities, use (1) and (2), then sum over the levels. The resulting bound is at most

$$
 C_B n e^{C(n+1)}2^{nd}\frac{2\Delta^{n+1}}{(n+2)!}.
$$

Consequently the probability that either sufficient event fails is at most $C_B\exp(-c n\log(2+n))$, with constants enlarged for small $n$.

On these events the answer on $B$ is fixed for **all** deeper truncations and is certified by the observed input in $B^{+C_0(n+1)}$. To see this, let $B_0=B$ and $B_{j+1}=B_j^{+b_j}$. At the bottom of the query, the covering of $B_n$ by $A_n$ forces all inherited sites in $B_n$ to be deleted, whatever the deeper levels supply. The $2s_n$ buffer and the passes producing $A_n$ fit inside the allowance $b_n$. At every preceding step the finite paths used to compute the output on $B_j$, including checks that their endpoints have no continuation, are fully visible given the inherited sites on $B_{j+1}$ and the fresh passes there. Thus identical input there forces identical output on $B_j$. Induction back to $B$ proves the claim. The sufficient events themselves need not be checked on the whole large region. The certificate checks only the paths actually needed and the covering of the queried bottom window, which can be tested on a countable dense subset of that compact window.

By summability and compact exhaustion the configurations stabilize locally almost surely. This gives an equivariant measurable limit $P$, with spatial coding tail as in the theorem by the single-truncation failure bound. For example one may test the finite certificates in increasing order until one succeeds. All sites and marks in a successful query are determined within a finite time horizon. Local stabilization gives (5) for the limit by taking limits of the factorization of bounded test functions on separated windows. The separation is still strictly greater than $s_0$.

Each fixed compact window is covered by $2s_n$-balls of $A_n$ for all large $n$ by (3). Following (4) shows that its points lie within $2\sum_{j=0}^n s_j\le4s_0$ of the truncated zeroth level. Local stabilization on a larger window proves the $4s_0$ covering bound for $P$.

The construction works independently on countably many isometric components, with distance infinity between components. For zero-dimensional components consisting of single points, retain every point, using its first Poisson arrival for the source label.

## 3. A compact-fiber reduction

Write $G=\operatorname{Isom}(X)$, with uniform convergence on compact sets, and fix $o\in X$. A proper metric space is separable by compact exhaustion. The isometry group is locally compact and second countable and the orbit map $g\mapsto go$ is proper. Indeed, for bounded displacement of $o$, the maps and their inverses have uniformly bounded images of each bounded set. Diagonal extraction on a countable dense subset gives a subsequence converging uniformly on compact sets in both directions, with inverse limiting maps. The topology on isometries is already determined by evaluation on that countable subset. Thus $H=G_o$ is compact and $X_0=Go$ is closed and homeomorphic to $G/H$. By cocompactness $X_0$ is within bounded distance of every point of $X$.

There is an open almost connected subgroup $O$ of $G$ containing $H$. Indeed $G/G^\circ$ is totally disconnected and locally compact. Take a compact open subgroup by van Dantzig's theorem and intersect its conjugates by the compact image of $H$. There are finitely many such conjugates because the normalizer is open. The product of the intersection and the image of $H$ is a compact open subgroup, whose preimage gives $O$. By Gleason–Yamabe there is a compact normal $N$ in $O$ with $O/N$ a Lie group. See [Reid and Wesolek, §2.2 and Theorem 2.4](https://arxiv.org/pdf/1601.07317#page=7).

Set $J=HN$ and use the natural map

$$
 p:X_0=G/H\longrightarrow Y=G/J .
$$

It is proper because $J$ is compact. Explicitly, a compact subset of $G/J$ lifts into a compact subset of $G$ by covering it by the images of finitely many relatively compact open sets and multiplying their closures by $J$. The pieces $gO/J$ are disjoint or equal, open and closed, and each is a copy of the homogeneous manifold $(O/N)/(J/N)$. A Riemannian inner product averaged over the compact stabilizer gives an invariant Riemannian metric. Transport it to the translates and use distance infinity between connected components. This is well defined since the metric on $O/J$ is $O$-invariant. The group $G$ permutes the components isometrically and transitively. The components are open and countable in number. Each is a connected homogeneous manifold, since an isometry from the acting group carrying one of its points to another preserves the component.

Two uniform facts are useful.

* For $x,x'\in X_0$ with finite distance between their images,
$$
 d_X(x,x')\le C(1+d_Y(px,px')).
 \tag{6}
$$
Indeed this holds for image distance at most one by translating $x$ to $o$ and using properness of $p$. Divide a minimizing geodesic into steps of length at most one, pick arbitrary lifts of its subdivision points and sum.
* For every fixed $r$, any choice of one lift per point of an $s_0$-separated set in $Y$ contains at most a fixed number of points in an $X$-ball of radius $r$. If this intersection is nonempty, translate one of its points to $o$. The projected set in question now lies in $p(\overline B_X(o,2r)\cap X_0)$, a compact set meeting finitely many components and having bounded packing there.

Choose a full-support invariant Radon measure $\lambda$ on $X$ giving $X_0$ positive mass. For example push left Haar measure forward to each of countably many orbits meeting a dense sequence, including $X_0$. Weight each measure by a positive constant so the $i$th term has mass at most $2^{-i}$ on the ball of radius $i$ about $o$. Properness of the orbit maps gives local finiteness. The restriction to $X_0$ pushes forward under $p$ to a constant multiple of Riemannian volume, by transitivity and uniqueness of invariant measure on a homogeneous space with compact stabilizer. Use counting measure in dimension zero.

## 4. Lifting and strict filling

Split the space-time process by independent marks into two independent streams, rescaling time to compensate. Restrict the first to $X_0$ and project its spatial coordinate by $p$. After constant time scaling this is the Poisson process of Section 2. Each retained site has a unique source arrival, and we use its original position in $X_0$ as the lift. Conditional on the projected process, the lifts are independent with the respective conditional distributions on the fibers, by Poisson marking and disintegration. Equivalently one may independently mark each projected point by the invariant probability on its compact fiber. The choices of sites used only projected data and independent marks.

Write $P'$ for the resulting centers. They are invariant and have a deterministic uniform bound on their number per ball of any fixed radius, by Section 3. They have deterministic covering radius $r_0<\infty$ by (6), the $4s_0$ covering on each component, and coarse density of $X_0$. They are finitely dependent in $X$. In fact compact windows separated by more than $C(1+R_Y)$, with $R_Y$ the bound of (5), have projected intersections with $X_0$ separated by more than $R_Y$ by (6) and compactness. Independent conditional lifting preserves factorization. Also the coding bound transfers to $P'$ in fixed compact windows because the projection of such a window intersected with $X_0$ is compact, and (6) bounds all lifts in an enlarged projected window by an affine enlargement in $X$. Restrictions to Borel subwindows can always be read from restrictions to their compact closures.

Choose $r>r_0$ and color the centers by Section 1 with $s=2r+m$. There is a uniform degree bound, and the independent marks needed were reserved on the source arrivals. Process the colors successively. At each center $x$, use in time order the arrivals of the second stream inside $B_X(x,r)$, accepting precisely those at distance greater than $m$ from all previously accepted sites. Begin with the empty set. Within one color the balls are pairwise more than $m$ apart, so they may be processed simultaneously. Given the centers, almost surely the arrivals in every such ball are dense there by full support, second countability and countability of centers. Each ball admits only finitely many acceptances by properness and separation. At the end of its pass the entire ball is covered by closed $m$-balls of accepted points. Otherwise it contains a relatively open nonempty region farther than $m$ from all accepted points, contradicting density. Here the accepted set is closed by separation. This proves the asserted strict net property.

The pass at each center uses only finite time almost surely. After the last acceptance in that ball the covering test is already satisfied. The test needs only the accepted points within $r+m$ of the center, and can be checked on a countable dense subset of the open ball. Such dense subsets may be used for measurability without affecting equivariance, since the test itself is intrinsic.

For the law on a bounded window begin with centers at distance at most $r$ from it. Decisions at one center require earlier colors only at adjacent centers. Allowing $q$ steps of length $s$ with this final finite palette, and one more radius $r$ for the arrivals, bounds the needed enlargement deterministically. The colored centers have finite dependence by Section 1 and the second stream is independent of them and independently scattered in space. Doubling the enlargement and adding the range of the colored centers therefore suffices for dependence of the output.

Finally, the coding bound also survives the last coloring. For the fixed enlarged window there are uniformly boundedly many centers. By (1), except with probability at most $C_W\Delta^l/(l+1)!$, the coloring needs the centers and their reserved marks only out to distance $(l+2)s$ beyond it. To apply the coding estimate of Section 2 here it is important that an $X$-ball growing linearly in $l$ might meet very many manifold components. Instead, discover only the paths and their neighbors, one step at a time. More explicitly, fix a compact starting set in $X_0$ for the enlarged window. The set of possible centers reached from it by at most $l+2$ steps lies in
$$
 K_0 K_1^{\,l+2} o,\qquad
 K_0=\{g:go\text{ lies in the starting set}\},\quad
 K_1=\{g:d_X(o,go)\le s\}.
$$
Both are compact, and a step from $go$ has the form $gho$ with $h\in K_1$. For a relatively compact open identity neighborhood $U$, cover $K_0$ by finitely many left translates of $U$ and $\overline U K_1$ by finitely many left translates of $U$. Iterating gives at most $C_W e^{C l}$ translates covering the displayed product. Discard translates missing the product. Each remaining translated patch of $\overline U o$ is within bounded distance of the reached region. All have identical coding estimates by invariance. A union bound using coding radius $l$ on each patch costs at most $C_W e^{Cl}\exp(-c l\log(2+l))$, still of the asserted order. These simultaneous certificates determine all centers and marks for the path checks, and the patches plus their observations stay within $C_W(1+l)$ of the initial window. The second stream requires only a fixed spatial enlargement and an almost surely finite time, as shown above. This proves the claimed tail and finishes the proof. $\square$
