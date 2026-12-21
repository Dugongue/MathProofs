# Simultaneous conditional estimates from fractional covers

The basic weighted marginal construction and convex separation argument are due to lings520, [Left to Solve, Erdős 120, R2.H2, note 2892200](https://lefttosolve.com/p/Erdos120.erdos_120.R2.H2). That argument gives an absolutely continuous weighted coordinate marginal and, after thinning the host, an atomless scale marginal. We retain the weighted estimate and impose quantitative bounds on the conditional distributions of the scale given individual coordinate values, using one joint law. See also the null-set constructions in notes 1537284 and 2494994 on that page.

Let $A\subset\mathbb R$ be a bounded infinite set and $I$ a compact interval away from zero. For a compact family $P$ of parameters $(x,t)$ satisfying $t\in I$ and $x+tA\subseteq[0,1]$, let $\kappa$ be the infimum of the measures of relatively open subsets of $[0,1]$ meeting every copy in $P$. The same infimum results if $A$ is replaced by its closure. Indeed an open set meeting a copy of the closure also meets that copy of $A$.

The following estimate allows all the base points and all levels of observation to be controlled by the **same** probability on $P$. It has an equivalent constructive use. If such a probability is impossible at the stated bounds, the proof produces inexpensive deletions meeting all copies in $P$.

## Statement

At level $q\ge1$ choose $n_q$ probes $u_{qj}\in\overline A$ and $d_q\ge1$ real frequencies $\lambda_{qi}$. Write
$$
 v_{qj}(t)=(\lambda_{qi}t u_{qj}\bmod 1)_{i=1}^{d_q}.
$$
Assume mutual distances at least $1/8$ between these columns for each $t\in I$ in maximum circle distance. Subtracting the same column from all of them does not affect this assumption.

For $a\in\overline A$ write $Y_a=x+ta$ and
$$
 W_{qj}^a(t)=(\lambda_{qi} t(u_{qj}-a)\bmod 1)_{i=1}^{d_q}.
$$
Call a relatively open set $D\subseteq I$ admissible at $(a,q)$ if the arrays $(W_{qj}^a(t))_j$ on $D$ have diameter at most $1/(128d_q)$ in maximum circle distance. Take $0<p_q<1$ with $\sum_q p_q<\infty$. Fix any countable set of anchors $B\subseteq\overline A$ and weights $\beta_a>0$ with $\sum_{a\in B}\beta_a=1$. Put $L=e^{1/4}\sum_q p_q$.

**Theorem.** If $\kappa>L$, there exists a Borel probability $\mu$ on $P$ such that, simultaneously for every $a\in B$, every $q$, every admissible $D$ and every open interval $J$,
$$
 \mu\{Y_a\in J,\ t\in D\}
 \le \frac{e^{-p_q n_q}}{\beta_a(\kappa-L)}\, |J|.
$$

The same probability can be required to satisfy
$$
 \sum_{a\in B}\beta_a (Y_a)_*\mu\le (\kappa-L)^{-1}\,\mathcal L^1,
$$
where $\mathcal L^1$ is Lebesgue measure. In particular the coordinates almost surely avoid any prescribed null subset of the line simultaneously.

For example, if $\kappa>0$, choose $n_q=2^q$ and $p_q=c/q^2$ with $c$ small enough. Every projection $Y_a$ with $a\in B$ is absolutely continuous since at a fixed level finitely many admissible sets cover $I$. For each fixed $a$ and almost every $y$ with positive marginal density $f_a(y)$, any chosen countable family of admissible sets satisfies
$$
 \mu(t\in D\mid Y_a=y)
 \le \frac{\exp(-c 2^q/q^2)}{\beta_a(\kappa-L) f_a(y)}.
$$
This follows by disintegration and differentiation. In particular conditional distributions have no atoms, using a finite admissible cover per level. The exceptional set of base values may depend on the anchor. No summation of the deletion budget over anchors is needed.

## Weighted rounding

Take finitely many tests $T_s=\{Y_{a_s}\in J_s,\ t\in D_s\}$ with $a_s\in B$ at levels $q_s$, with nonnegative weights $w_s$ such that $\sum_s w_s 1_{T_s}\ge1$ everywhere on $P$. We prove
$$
 \kappa\le L+\sum_s w_s e^{-p_{q_s} n_{q_s}} |J_s| /\beta_{a_s}.
$$
At each represented level $q$ use a single torus experiment for every test at that level. Divide the torus into half-open cubes of side $1/16$, mark cubes independently with probability $p_q$ and independently choose a uniform shift $\theta_q$. Delete from $[0,1]$ the points $z$ whose image
$$
 H_q(z)=(\lambda_{qi}z)_i+\theta_q\pmod1
$$
is within $1/(128d_q)$ of a marked cube. The expected deletion over all levels costs at most $L$ by the union bound and $(1+32/(128d_q))^{d_q}\le e^{1/4}$.

For each nonempty $D_s$ choose a representative $t_s$. At a candidate base value $y\in J_s\cap[0,1]$, call test $s$ missed if all $n_{q_s}$ points
$$
 H_{q_s}(y)+W_{q_s j}^{a_s}(t_s)
$$
belong to unmarked cubes. Write $B_s$ for the measurable set of those $y$. For empty $D_s$ take $B_s=\varnothing$. Conditional on the torus shift the cubes are distinct, so
$$
 \mathbb E|B_s|\le e^{-p_{q_s} n_{q_s}} |J_s|.
$$
For a copy in $T_s$ avoiding the torus deletion even on its closure, its base value $Y_{a_s}$ must lie in $B_s$ by admissibility.

For each represented anchor $a$, delete the set of $y$ where
$$
 \sum_{s:a_s=a} w_s 1_{B_s}(y)\ge\beta_a .
$$
By integration and Markov's inequality the total expected extra cost is at most the sum in the claimed inequality. No copy from $P$ can avoid the combined deletion on its closure, since summing the strict complementary inequalities over represented anchors would contradict the weighted covering condition. Fix a realization with cost at most the expected bound and enlarge the deletion to a relatively open set with arbitrarily small extra cost. This proves the inequality.

## Separation

For each test let $c_s=e^{-p_{q_s} n_{q_s}} |J_s|/(\beta_{a_s}(\kappa-L))$. The probability constraints $\mu(T_s)\le c_s$ are closed in the weak topology since each test is relatively open on $P$. By compactness of the probabilities on $P$ it suffices to prove feasibility for any finite collection.

Consider the convex hull of the membership vectors $(1_{T_s}(x,t))_s$ for $(x,t)\in P$. This is a polytope since there are finitely many Boolean vectors. If it misses the lower orthant $\{z:z_s\le c_s\}$, strict separation gives nonnegative weights $w_s$ with
$$
 \inf_{(x,t)\in P} \sum_s w_s 1_{T_s}(x,t) >\sum_s w_s c_s.
$$
Nonnegativity follows from unboundedness of the orthant in each negative direction. Normalize the infimum to one. Weighted rounding gives $1\le\sum_s w_s c_s$, a contradiction. A convex combination witnessing feasibility is a finitely supported probability. This completes the proof.


## Preserving the weighted marginal

For completeness, impose also the open-interval tests
$$
 G_J(x,t)=\sum_{a\in B}\beta_a 1_J(Y_a),\qquad
 \int G_J\,d\mu\le |J|/(\kappa-L).
$$
These imply the asserted measure domination by open approximation. Take any finite list of the earlier tests and any finite list of these, weighted respectively by $w_s$ and $v_J\ge0$, whose weighted sum is at least one everywhere on $P$. Repeat the torus experiment but use a single extra deletion where
$$
 g(y)=\sum_J v_J1_J(y)+\sum_s (w_s/\beta_{a_s})1_{B_s}(y)\ge1.
$$
Any copy in $P$ avoiding the deletion on its closure would satisfy $\sum_a\beta_a g(Y_a)<1$. But the weighted covering condition implies the opposite, since every applicable torus test must have missed its base. Integration bounds the expected extra cost by the previous sum plus $\sum_J v_J |J|$.

Each additional function is lower semicontinuous. For the separation argument take the compact convex set of finite test vectors obtained by integration against probabilities and then allowing coordinatewise increases up to one. Compactness follows by passing to a weakly convergent subsequence of probabilities and using lower semicontinuity. Separation from the lower orthant would give the same contradiction to the extended rounding inequality. This proves feasibility for every finite list and hence for all tests simultaneously.

## A sufficient criterion with a gauge below length

For each bounded infinite $A$ and fixed compact interval $I$ away from zero there exists a continuous increasing gauge $g$ with $g(r)/r\to0$ as $r\downarrow0$ such that every compact admissible parameter family $P$ of $\sigma$-finite Hausdorff $g$-measure has $\kappa=0$. Here admissibility of the family means simply that its scales lie in $I$ and all its copies lie in $[0,1]$.

To see this take an accumulation point $a$ of $A$ and set $B=\{a\}$. Take $n_q=2^q$ and choose any $n_q$ distinct points of $A$ at each level. The frequencies can enforce separation. For each pair of probes with difference $d\ne0$, include frequencies $1/(6R|d|)$ for finitely many positive $R$ whose bands $[R,2R]$ cover $|I|_{\mathrm{sc}}=\{|t|:t\in I\}$. The correct frequency separates that pair by at least $1/6$ and at most $1/3$. Choose strictly decreasing radii $r_q\downarrow0$ so every relative interval of length at most $4r_q$ is admissible at level $q$, by continuity.

Specify $g(r)/r$ at $r_q$ to be $\exp(-\sqrt{2^{q-1}})$, interpolate this ratio linearly between successive radii, extend it constantly above $r_1$ and put $g(0)=0$. If $\kappa>0$, use $p_q=c/q^2$ as above. A ball of radius $r_{q+1}<r\le r_q$ in parameter space projects onto an interval of length at most $2(1+|a|)r$ in the base coordinate and at most $2r$ in the scale coordinate. Enlarging both intervals slightly to open ones gives
$$
 \mu(\mathrm{ball})\le C r\exp(-c2^q/q^2)=o(g(r))
$$
uniformly. By covering with sets of small diameter, every set of finite Hausdorff $g$-measure has zero outer $\mu$-measure, a contradiction. Thus the criterion holds. The gauge may depend severely on the spacings of $A$.
