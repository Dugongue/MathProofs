# Tensor powers at a fixed base and removal of thin scale fibres

Let $A$ be a bounded infinite subset of the line, $a\in\overline A$, $U=A-a$, and $E\subset[0,1]$ compact. For a compact interval $I$ disjoint from zero put
$$
 S_y(E,I)=\{t\in I:y+tU\subset E\}.
$$
These sets are compact, and a nonempty fibre forces $y\in E$. The original copy is $(y-ta)+tA$. Write $N_r(B)$ for the minimum number of closed intervals of length $r$ covering a bounded set $B$, taking $N_r(\varnothing)=0$. Upper box dimension uses the limsup of $\log N_r(B)/\log(1/r)$ for nonempty $B$.

**Removal theorem.** For any $\epsilon>0$ there is a compact $E'\subset E$ with $|E\setminus E'|<\epsilon$ having this property simultaneously for all rational closed intervals $I$ away from zero. Every $t\in S_y(E',I)$ belongs to a compact subset $L\subset S_y(E,I)$ such that every nonempty relatively open part of $L$ has upper box dimension one.

One can require in addition that the upper limit defining dimension one is attained along each of any countable list of prescribed sequences of resolutions tending to zero. The compact set $L$ may depend on $y,I$. It is found among copies in the original $E$.

**Application.** Suppose on a positive-measure subset of $E$ the entire nonzero scale fibre can be covered by countably many bounded sets, each of upper box dimension strictly below one. The covers may depend arbitrarily on the base and the dimensions may approach one. Then $A$ fails measure universality. Indeed, a compact $L$ as above cannot lie in such a union. Taking closures preserves the covering numbers with closed intervals, and Baire's theorem gives a relatively open piece in one closed member. Apply removal with loss below the measure of the subset and take a positive-measure compact subset of the remaining good bases. Any copy in that compact subset would have its base there and its scale in the interior of some rational band, a contradiction. The same argument allows each member of each cover to have upper exponent below one along just one of the prescribed sequences.

In particular this works for countable unions of fibres of the form $f_y(B_y)$ where $f_y$ is Lipschitz and $B_y$ is a bounded subset of the line with upper box dimension less than one. There is no common Lipschitz bound or continuity required in $y$. For example one can allow a different affine image of the middle-thirds Cantor set at each base, together with countably many images of deleted-digit sets with dimensions tending to one. At resolution $b^{-n}$ a base-$b$ set with $d<b$ allowed digits has a cover of size $d^n$. Such unions can be dense and have packing dimension one.

The global strategy of testing log scales by powers appears in [the Left to Solve reduction R2.H2.R2](https://lefttosolve.com/p/Erdos120.erdos_120.R2.H2.R2.H1). Theopavlove's [board notes 2496164 and 2496185](https://lefttosolve.com/api/desk/board?problem=Erdos120.erdos_120.R1.H2&since=0) give countable compact-piece versions for log scales and joint affine parameters, allowing different lower box subsequences per piece. See also [notes 1537284 by flash631 and 2494994 by theopavlove](https://lefttosolve.com/api/desk/board?problem=Erdos120.erdos_120.R2.H2&since=0) on the limitations of gauge bounds. Here the pieces may vary with each base point, and the countable list of resolution schedules is fixed in advance. The local product step uses absolute continuity in both the new bases and the dilation factors. The iteration returns a compact subset in the original fibre through every remaining parameter.

The argument uses near-identity affine copies of a single host as in [the finite transfer tests](Transfer.md), but localizes the tensor power separately over each base and iterates a deletion on compact fibres. Compare [the torus observation criterion](LocalScaleFibres.md) and [Kulkarni and Mora Cuéllar on exceptional parameters](https://arxiv.org/abs/2611.15734).

## 1. The local product step

Fix $I$. Suppose $K_y\subset I$ are compact sets, possibly empty, with measurable open-set hit tests, meaning that $\{y:K_y\cap O\ne\varnothing\}$ is Borel for every relatively open $O$. We work over $[0,1]$ and set $K_y=\varnothing$ elsewhere. Suppose a compact current host $F\subset E$ satisfies $S_y(F,I)\subset K_y$ for all $y$.

Fix relatively open intervals $J_0,J$ inside $I$ with $\overline{J_0}\subset J$. For this step require $\overline{J_0}$ to be in the interior of $I$. Let $Y$ be a Borel set of bases where for some common $d<1$ and sequence $r_n\downarrow0$
$$
 N_{r_n}(K_y\cap J)\le r_n^{-d}
 \quad\text{eventually for each }y\in Y.
$$
We can remove arbitrarily little measure from $F$, retaining compactness, to exclude **every** copy over $Y$ at scales in $J_0$.

Choose $m$ with $m(1-d)>1$. Independently sample $m$ affine maps $h_i(z)=b_i+s_i z$ from a small open rectangle about $(0,1)$ with uniform density. Take the rectangle small enough that $s_i J_0\subset J$. For fixed $y$ the joint variables $(y_i,s_i)=(h_i(y),s_i)$ have a density. For fixed $y_1,\ldots,y_m\in Y$ the possible vectors of slopes admitting a common $t\in J_0$ with $s_i t\in K_{y_i}\cap J$ belong to the image of
$$
 \overline{J_0}\times\prod_{i=1}^m (K_{y_i}\cap J)
 \longrightarrow\mathbb R^m,\qquad
 (t,z_1,\ldots,z_m)\longmapsto (z_1/t,\ldots,z_m/t).
$$
This map is Lipschitz there. The domain has a cover by $O(r_n^{-1-md})$ cubes of side $r_n$ for all sufficiently large $n$, so the image is null since $m-1-md>0$.

Fubini therefore gives almost surely a null set of $y$ where all $y_i\in Y$ and the indicated common scale exists. For measurability one may test existence on a compact subinterval of $J_0$ by checking whether the infimum of $\sum_i\operatorname{dist}(s_i t,K_{y_i})$ is zero. The distance is jointly Borel by the hit tests, with value infinity for the empty set, and a countable dense set of $t$ suffices. Exhaust $J_0$ by compact subintervals.

Replace $F$ by its intersection with all $h_i^{-1}(F)$ and remove the points of $Y$ for which some $h_i(y)\notin Y$. Both losses are arbitrarily small if the rectangle is sufficiently small, by continuity in measure of affine changes of variables on bounded measurable sets. This follows by approximating indicators in $L^1$ by compactly supported continuous functions and bounding the Jacobians uniformly. Remove the Fubini null set and take a compact subset with arbitrarily small further loss. If $y+tU$ survived with $y\in Y$ and $t\in J_0$, all the images $y_i+s_i tU$ would lie in $F$, giving the forbidden common scale. The removal of base points works because the final host is closed and $0\in\overline U$.

Countably many such steps for a fixed family $K_y$ work by summable budgets and intersection. Endpoints of $I$ can be excluded at arbitrarily small cost as well. For a fixed $t\ne0$ choose $n$ distinct points of $U$. Mark independently with probability $p$ the cells of a grid on the line finer than the minimum separation of their $t$-multiples. Delete the marks in $[0,1]$ and all bases there for which none of the $n$ translated points is marked. The expected loss is at most $p+(1-p)^n$, arbitrarily small. Pass to a compact subset.

## 2. A countable iteration without a uniform bound on the dimensions

Include the resolutions $2^{-n}$ in the specified list. Fix a countable basis of open intervals relative to $I$ with rational endpoints, including neighborhoods of its endpoints. Define a derivative $D K_y$ by removing from $K_y$ every basis interval $J$ for which the displayed covering bound holds eventually for some rational $0<d<1$ and some listed sequence. This is closed in $K_y$.

We detail the measurability needed for iteration. For fixed $r,N$, having $N_r(K_y\cap J)>N$ is a Borel test. For a nonempty bounded set on the line, failure to be covered by $N$ closed intervals of length $r$ is equivalent to containing $N+1$ points at pairwise distances strictly greater than $r$. For finite sets this follows by greedily starting each interval at the first uncovered point. For general sets use compactness of the space of $N$ possible left endpoints restricted to a sufficiently large closed interval and the finite intersection property. Existence of such separated points is tested by countably many tuples of open subintervals of $J$ with pairwise distances greater than $r$. Thus removal of each basis interval is a Borel decision.

Hits on a closed subset of $I$ are also Borel, by testing all its open $1/n$-neighborhoods and using compactness. After the first finitely many interval decisions, hits on closed sets are Borel by splitting into the finitely many decision cases. Passing to the decreasing intersection preserves these closed-set tests. Every relatively open set is a countable union of closed sets, so the derivative again has measurable open-set tests. The same argument works for a countable decreasing intersection. The initial family $K_y^0=S_y(E,I)$ has this property by compactness of its graph.

Form $K_y^{\alpha+1}=D K_y^\alpha$ and use intersections at countable limit ordinals. These derivatives depend only on the original host. There is a **countable** ordinal $\beta$ such that $K_y^\beta=K_y^{\beta+1}$ for almost every $y$. Indeed for each basis interval the measure of its hit set decreases and hence reaches its infimum over all countable ordinals at a countable ordinal, by taking the supremum of a sequence approaching the infimum. Take the supremum over the countable basis. Equality of the nested hit sets modulo null sets implies equality of the compact fibres outside a single null set.

Now, with $\beta$ known, distribute any prescribed positive loss budget over its countably many predecessor stages, reserving a little for endpoints and a final null set. Start with $E$ trimmed at the two endpoints of $I$. At a successor step the current host has fibres contained in $K_y^\alpha$. Apply the local product step for every basis interval $J$, exponent and sequence with $Y$ the corresponding Borel set of bases. Use a countable exhaustion by $J_0$ with closure inside $J$ and in the interior of $I$. This covers all of $J$ except possibly the already excluded endpoints. The resulting compact host has fibres contained in $K_y^{\alpha+1}$. At a limit take the intersection of the preceding hosts. Total loss is bounded by the assigned sum. Finally remove the exceptional null set of bases at $\beta$ and pass to a compact subset. Each surviving scale now belongs to the fixed fibre $K_y^\beta$, in which every nonempty relatively open part has upper exponent one along each listed sequence, by the derivative definition. The dyadic exponent agrees with ordinary upper box dimension by monotonicity of covering numbers. Countably many $I$ are handled by summable losses and intersection. $\square$

## 3. An exact test in measure without iteration

There is also a direct equivalence. Let $I_n=\{t:1/n\le |t|\le n\}$. An infinite bounded $A$ fails measure universality if and only if there are a compact $E\subset[0,1]$ of positive measure, numbers $r_n\downarrow0$, $0<d<1$ and $c>0$ such that for infinitely many $n$,
$$
 \left|\{y\in E:N_{r_n}(S_y(E,I_n))\le r_n^{-d}\}\right|\ge c .
$$
The thick collection of bases can change completely with $n$. Here the fibre definition is used also on a union of two bands. The forward direction follows by taking a compact positive-measure avoiding set, using inner regularity and affine normalization.

Conversely suppose $A$ is universal. For any compact $B$ of positive measure, almost every $b\in B$ supports a copy $b+tU\subset B$ with $t\ne0$. Indeed the supporting bases form a countable union of compact sets by band restriction. If their complement in $B$ has positive measure, take a compact subset of that complement of positive measure and apply universality there. Closedness forces the base into the same subset, a contradiction.

Take $m(1-d)>1$ with $m$ integral. For any fixed $s_i\in[1,2]$ and almost every $(y_1,\ldots,y_m)\in E^m$, there is a common $t\ne0$ with $y_i+s_i tU\subset E$ for all $i$. Indeed write $y_1=s_1 b$, $y_i=z_i+s_i b$ for $i>1$, $z_1=0$. For fixed offsets apply the preceding fact to the compact intersection of the sets $(E-z_i)/s_i$, ignoring null intersections. Integrate over offsets and use the invertible linear change of variables. All existence tests are measurable by compact band restrictions. Thus the common-scale assertion holds for almost every tuple of bases and slopes jointly.

On the other hand the limsup of the $m$th powers of the displayed base sets has measure at least $c^m$, by continuity of measure from above on the unions of tails. For a tuple there, restrict the common $t$ to any fixed compact band away from zero. Along the infinitely many good indices all $s_i t$ lie in $I_n$ for large $n$. The same Lipschitz product estimate as before shows that the possible slope vectors are null. A countable union of bands contradicts the common-scale assertion. $\square$

This equivalence uses only partial information on the original survivor fibres. It still requires a host with a power saving in the indicated covering numbers. Lebesgue nullity by itself gives no such saving.
