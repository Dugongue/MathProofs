# Linear configurations among translations of infinite patterns

Let $0<\ell_j<1$ be deterministic with $\sum_j\ell_j<1$, let $Z_j$ be independent and uniform on $[0,1]$, and put
$$
 E=[0,1]\setminus\bigcup_j(Z_j,Z_j+\ell_j),\qquad
 X(K)=\{x\in[0,1]:x+K\subset E\}.
$$
We ask when one can impose linear relations among the base points of several copies. For example, when does the set of translations of a given infinite pattern contain every three-point pattern up to similarity? When does its sum with itself have interior?

The answer below uses the rank of **every sublist** of the linear forms appearing in the configuration. The proof also handles some cases of equality. All the patterns, directions, and contractions can be selected after observing the random set. The same hole can affect many probes at once. To account for this, we normalize an entire configuration by its joint survival probability. The extra cost of adjoining any one probe is bounded by that probe's separate cost, even on coincidences.

For related results on affine patterns in fractal percolation and on intersections of random measures see P. Shmerkin and V. Suomala, [Patterns in random fractals](https://arxiv.org/abs/1703.09553) and [Spatially independent martingales, intersections, and applications](https://arxiv.org/abs/1409.6707). Here the random translation sets for all the patterns use one common sequence of starts and can have long-range dependencies. The one-dimensional estimates underlying the questions are in [Exact dimensions of translation sets](../ErdosConditionalObservations/TranslationDimensions.md).

## 1. Rank criterion

Use nonempty compact $A_i\subset[-1,1]$ of upper box dimension zero for $1\le i\le k$. Write $N(K,r)$ for the least number of length-$r$ intervals covering $K$, and use
$$
 W(K,r)=|K+[0,r]|,\quad
 L_K(n)=\frac1{\log2}\sum_{\ell_j\ge2^{-n}}W(K,\ell_j),
 \quad \lambda(K)=\limsup_n L_K(n)/n.
$$
Here $|\cdot|$ on a real set denotes length. Take nonzero vectors $v_i\in\mathbb R^d$ and offsets $b_i\in\mathbb R$. Let $r(J)$ be the dimension of the span of $(v_i)_{i\in J}$.

**Theorem.** Almost surely the following holds for all the preceding data. Suppose a bounded cube of positive volume in $\mathbb R^d$ contains a positive-volume set of parameters $y$ satisfying
$$
                  b_i+v_i\cdot y\in E\quad(1\le i\le k).
                  \tag{1}
$$
Suppose there are $0<u_i\le1$ and $0<\alpha_i\le1$ such that
$$
 \sum_{i\in J}\alpha_i\le r(J)\quad\text{for every }J,
 \qquad
 \frac{\alpha_i n-L_{u_iA_i}(n)}
      {\log n+\log M(n)}\longrightarrow+\infty\quad(1\le i\le k),
 \tag{2}
$$
where $M(n)=\max_i N(u_i A_i,2^{-n})$. Then for every sufficiently small choice of $|t_i|$, including arbitrary signs, there is $y$ with
$$
               b_i+v_i\cdot y\in X(t_i A_i)
                       \quad(1\le i\le k).
                       \tag{3}
$$
One can restrict $y$ to the original closed cube. The conclusion holds uniformly under sufficiently small perturbations of the offsets. One may also perturb the vectors provided the ranks of all sublists stay the same.

In particular the cost condition in (2) holds if $\lambda(u_i A_i)<\alpha_i$ for all $i$. The role of (1) is to make initial mass available. For example if the maps are $y_1+a_i y_2$, the finite configuration exists on a set of positive area, by continuity of translations of $1_E$ in $L^1$. One can even require $y_2$ bounded away from zero, with a sufficiently small positive lower bound.


## 2. Joint normalization

Work on a closed axis-parallel cube $Q\subset\mathbb R^d$ with rational vertices, passing to a smaller such cube of positive initial mass inside the given cube if needed. At level $n$ treat the holes with $2^{-n}\le\ell_j<2^{1-n}$, in a fixed order. Choose any starting level $N\ge10$. Remove from $[0,1]$ endpoint margins of width $\sigma_N=2^{-3N}$ and all earlier holes enlarged on both sides by $\sigma_N$. Call the closed remaining set $I_N$, using open deletions and retaining the inner margin endpoints. The length of $E\setminus I_N$ tends to zero since there are at most $2^N$ earlier holes.

For a finite string through level $n$, each level $l=N,\ldots,n$ specifies $k$ nonempty finite grid sets $K_{i,l}\subset[-1,1]$ of mesh $\delta_l=2^{-l}/l^2$, each of size at most $2^{l/4}$. Let $m_n$ be the largest such size in the string through level $n$. The number of strings with $m_n=m$ is at most $\exp(C_k n^2m)$ for each $N$, by recording every grid point in $O(l+\log l)$ bits.

Write $z_i(y)=b_i+v_i\cdot y$. The starting integrand is $\prod_i 1_{I_N}(z_i(y))$. At a hole $j$ in level $l$, let failure mean that **some** $z_i(y)+K_{i,l}$ meets
$$
                (Z_j-\delta_l,Z_j+\ell_j+\delta_l).
$$
Multiply the integrand by the passing indicator divided by $1-q_j(y)$, with $q_j$ the failure probability for a fresh uniform start. Denote the resulting integral on $Q$ by $F$. It is a martingale for fixed data and a fixed string, including partial levels.

Put
$$
 w_{i,j}=W(K_{i,l},\ell_j+2\delta_l),\qquad
 A_i(n)=\frac{1}{\log2}\sum_{N\le l\le n}\sum_{j\text{ in level }l} w_{i,j}.
$$
The quantity $w_{i,j}$ bounds both the probability of failure of probe $i$ at fixed $y$ and the length of the set of failing values of $z_i$ at fixed start. We have
$$
 q_j\le\sum_i w_{i,j}\le3k m_l2^{-l},
 \qquad \sum_j(\sum_i w_{i,j})^2\le9k^2\sum_{l\ge N}2^{-l/2}.
$$
Take $N$ large enough in terms of $k$ that $q_j\le1/2$. If a probe $i$ is discarded, the failure probability decreases by at most $w_{i,j}$. Thus through any step in level $n$ the integrand is at most
$$
                     C_k 2^{A_i(n)}
             \ \times\ \text{the integrand omitting }i.
             \tag{4}
$$
Indeed the log ratio of inverse passing probabilities at a step is at most $w_{i,j}+C(\sum_h w_{h,j})^2$, and the passing indicators can only increase on discarding a probe. This pointwise comparison needs no geometric separation. It iterates when omitting several probes.


## 3. Uniform estimate for a level

In this section allow any finite list of nonzero vectors, any offsets, and any such cube, including lists violating the rank inequalities. For $0<\alpha_i\le1$ put
$$
 \beta=\max_{J}\{\sum_{i\in J}\alpha_i-r(J)\}\ge0
$$
using the empty set. Our estimate will be
$$
 |F-F_{\rm start}|\le n^{-2}2^{\beta n}
 \tag{5}
$$
for every partial sum in level $n$, where $F_{\rm start}$ denotes the integral at the start of that level.

First record a uniform concentration fact. Fix integers bounding the dimension, list length, offsets, vector norms and inverse vector norms. Fix $Q$ and positive integers $C_0,C_1$. For each string through level $n$ and each $B=2^a$ with $a$ an integer from $0$ to $kn+1$, consider the following two bounds on a partial history before a step of this level.
$$
 F\le C_0 B,\qquad
 \sup_{\text{possible next starts}}|\Delta F|
                \le C_1 B n^{-12} m_n^{-6}.
 \tag{6}
$$
Almost surely, at all sufficiently large $n$, **every** such string, choice of parameters and $B$ satisfies
$$
 |F-F_{\rm start}|\le \tfrac12 n^{-2} B
 \tag{7}
$$
through any partial level for which (6) holds before every step taken.

To see this for fixed parameters, stop before the first step where (6) fails, allowing twice each bound for the stopped process. Conditional on the past the mean absolute change is at most $2F\sum_i w_{i,j}$, by integrating the absolute change of a normalized Bernoulli multiplier. There are at most $2^n$ holes at level $n$. Thus the sum of conditional variances is bounded by
$$
                    C B^2 n^{-12}m_n^{-5}.
$$
The exponential martingale inequality at threshold $n^{-2} B/4$ bounds the failure probability for any one partial sum by $2\exp(-c n^8 m_n^5)$. Here we use the elementary bound $2\exp(-c a^2/(V+La))$ at threshold $a$ when the summed conditional variances are at most $V$ and increments at most $L$, as in [Exact dimensions, Section 2](../ErdosConditionalObservations/TranslationDimensions.md).


The argument extends uniformly over $b_i,v_i$ by nets. At any stage through level $n$, changing those parameters by at most $\eta$ changes the integral by at most $C 2^{C n}\eta$ uniformly in the starts. For the indicators, a change occurs within distance $C_Q\eta$ in the value of a form of one of $O_k(2^n m_n)$ endpoints, including the initial margins. Each such slab has volume $O(\eta)$ in $Q$ by the inverse norm bound. Each $q_j$ changes by $O(m_n\eta)$ by the same endpoint count on the line of possible starts. Their log inverse survival factors obey the same bound, and the product is at most $C_k2^{kn}$ up to the restriction below.

For clarity, in the concentration fact and in (5) we restrict to strings with $A_i(n)\le n$ for all $i$, a condition on grid data alone. The last product estimate now follows from (4). Take nets of mesh $2^{-C'n}$ for sufficiently large fixed $C'$ so the changes of all partial integrals and jumps are $o(n^{-12}m_n^{-6})$. This justifies doubling the stopping bounds and using half the claimed threshold on the nets. The supremum in (6) is measurable by continuity of integrals in the next start, by the same slab argument. Taking a union bound over the nets, $B$, the at most $2^n$ partial sums, all starting levels, and all strings grouped by $m_n$, gives summable failure probabilities. This proves (7) by Borel–Cantelli. Intersect over the countably many choices of bounds and cubes.

## 4. Induction by restriction

We prove (5) on this event. Require
$$
     \alpha_i l-A_i(l)\ge 20\log_2(lm_l)
                  \quad(N\le l\le n,\ 1\le i\le k).
                  \tag{8}
$$
Starting levels $N$ must be sufficiently large, uniformly over all weights and all strings satisfying (8). Uniformity in the geometry holds for bounded offsets and lists of bounded vectors with all nonzero exterior products of sublists bounded away from zero, including the individual vectors. These bounds can be exhausted by integer bounds. The cube and dimensions are fixed.

Use induction on the list length. With no probes the integral is constant. For a list of length $k$, fix $i$ and slice at $z_i=s$. Write the slice in orthonormal coordinates of $v_i^\perp$ using origin $(s-b_i)v_i/\|v_i\|^2$. For slices meeting $Q$ the domain lies inside a fixed larger rational cube in these coordinates. Slice integration costs a Jacobian $1/\|v_i\|$, uniformly bounded. The projected vectors for the other forms have ranks
$$
                 r_i(J)=r(J\cup\{i\})-1 .
$$
They obey uniform bounds of the same kind for the nonzero exterior products, by wedging with $v_i/\|v_i\|$. The new offsets are bounded as well. Any projected zero vectors are omitted via (4), each at cost at most $C_k2^{\alpha_j n}$. If the slice has dimension zero, its volume is counting measure and all remaining vectors are zero.


For the nonzero projected list, (8) persists since discarding labels does not increase $m_l$. By induction (5) at every level up to the current partial history bounds the sliced integral for that list by $C 2^{\beta' n}$, where $\beta'$ is its maximum rank deficit. Indeed sum (5) and use the initial volume of the larger cube. Restoring the costs of the projected zero vectors adds their weights to $\beta'$, giving
$$
 \beta_i=\max_{J\subseteq[k]\setminus\{i\}}
         \left\{\sum_{j\in J}\alpha_j-r_i(J)\right\}
           \le\beta+1-\alpha_i .
$$
It follows that the integral of the current integrand over parameters failing probe $i$ at any proposed next start is at most
$$
   C w_{i,j}2^{A_i(n)+\beta_i n}
   \le C m_n 2^{\beta n}\,2^{A_i(n)-\alpha_i n}.
$$
Here we used (4) to remove $i$, then integrated in $s$ over a set of length at most $w_{i,j}$. Multiplication by the new normalizer costs at most two. Summing over $i$ bounds the deleted integral $\int_Q f(y)1_{\{\text{some probe fails}\}}/(1-q_j(y))\,dy$ for any next start, where $f$ is the current integrand. Its deviation from its conditional mean is exactly the negative of the martingale increment. Consequently by (8) the second condition in (6) holds with $B=2^{\lceil\beta n\rceil}$ and a fixed sufficiently large $C_1$.

For the first condition, previous completed levels satisfying (5) give $F_{\rm start}\le (|Q|+2)B$ by summation. With $C_0>|Q|+4$, (7) precludes a first crossing. Starting from level $N$, this proves (7) throughout and hence (5), since $B\le 2\cdot 2^{\beta n}$. The sliced bounds and concentration event were uniform, so the induction proves (5) with the claimed uniformity.


## 5. Assembly

For $|t_i|\le u_i$ round $K_i=t_iA_i$ at level $l$ to grid points within Hausdorff distance $\delta_l$, one per occupied cell. Then $m_l\le C l^2 M(l)$ uniformly, so the size restrictions hold for all large starting levels. Neighborhood lengths satisfy
$$
 w_{i,j}\le W(K_i,\ell_j+4\delta_l)
       \le(1+4/l^2)W(u_iA_i,\ell_j).
$$
Indeed $W(K,r)$ for a compact null set is $r$ plus the sum of its complementary gap lengths truncated at $r$ inside its convex hull. This implies both monotonicity in the dilation magnitude and monotonic decrease of $W(K,r)/r$ in $r$. Since (2) gives $L_{u_i A_i}(n)=O(n)$, summation by parts shows the extra term with $4/l^2$ contributes a bounded total. Thus $A_i(n)\le L_{u_i A_i}(n)+O(1)$, and (8) holds uniformly for sufficiently large $N$.

Let $a>0$ be the volume in (1) on the selected cube. For large $N$ the initial integral is at least $a/2$, by the estimate on $E\setminus I_N$ and bounded slice volumes. The initial integral stays above $a/3$ for sufficiently close offsets and vectors by continuity at this fixed $N$. Preserving the ranks ensures uniform nondegeneracy of all originally independent sublists in a small neighborhood and keeps $\beta=0$. Choose $N$ large enough for (5) in this bounded geometry and $\sum_{n\ge N}n^{-2}<a/4$. Now take $|t_i|\le\min_i(u_i,\sigma_N)$. All partial integrals remain positive. The closed sets of passing parameters in $Q$ are nested, so they have common intersection. The initial margins handle all early holes and the endpoints, and each later enlarged test implies avoidance for the true pattern by the rounding bound. This proves (3). $\square$


## 6. How many parameter values survive?

Under the theorem's assumptions the set of $y$ in (3), restricted to the given closed cube, contains a nonempty perfect set. Its Hausdorff dimension is at least
$$
                       d-\sum_i\lambda(t_iA_i).
                       \tag{9}
$$
This lower bound holds at the **same** small contractions as in the construction. In particular one need not shrink them further as the desired dimension approaches the bound.

Here are the details. Allow depth-$D$ dyadic cubes in a fixed bounded region, $N\le D\le n$. The concentration fact (6)–(7) remains valid with these cubes, for all integral exponents $-(d+2)n\le a\le kn+1$ in $B=2^a$. Indeed the extra number of cubes is $\exp(O_d(n))$, the variance bound is proportional to $B^2$, and a finer mesh $2^{-C'n}$ with $C'$ sufficiently large makes the errors $o(2^{-(d+2)n} n^{-12}m_n^{-6})$. The endpoint and slab estimates use only the bounded region. We take the event also for every integer region bound.

For a fixed depth $D$ suppose (8) holds only for $D\le l\le n$, still counting all costs from level $N$. For every nonempty list the mass in any such depth-$D$ cube at any partial step at level $n$ is at most
$$
              C D^{-1} U(n,D),\qquad
 U(n,D)=2^{-(d-\sum_i\alpha_i)D+\beta(n-D)} .
 \tag{10}
$$
Here $D$ must be sufficiently large. We give the induction since the freedom to start the estimates at $D$ matters.

At the beginning of level $D$, (4) bounds the mass by $C2^{-dD+\sum_i A_i(D)}$, which is at most $CD^{-20} U(D,D)$ by (8). For the induction, use the same slicing argument as in Section 4, now covering the slice by a bounded number of cubes of side $2^{-D}$ in the chosen coordinates. For an empty projected list simply use slice volume. For the nonempty projected list use (10) inductively, dropping its extra factor $D^{-1}$. Restoring projected zero vectors costs at most $C 2^{\alpha_j n}$ each. Thus the sliced mass with $i$ omitted is bounded by
$$
   C 2^{-(d-1-\sum_{j\ne i}\alpha_j)D+\beta_i(n-D)}
       \le C U(n,D)\,2^{(1-\alpha_i)n}.
$$
This gives the same jump estimate as before with $U(n,D)$ in place of $2^{\beta n}$. Use $B$ the smallest power of two at least $D^{-1}U(n,D)$. The extra factor $D$ in the relative jump bound is harmless by (8), since $D\le n$. The initial comparison, monotonicity of $U(n,D)$ in $n$ and $\sum_{l\ge D}l^{-2}\le2$ allow the same first-crossing argument, with increments at most $n^{-2}D^{-1}U(n,D)$ per level. This proves (10).


Take a weak limit of the completed measures on $Q$ from Section 5. It has positive mass and is supported on (3). For any $\varepsilon>0$ replace the original weights in the local estimate by $\alpha'_i=\min\{\alpha_i,\lambda(t_iA_i)+\varepsilon\}$. The rank inequalities persist. The cost estimate in Section 5 applies with the actual $K_i=t_iA_i$ in place of $u_iA_i$, so (8) for the new weights holds eventually. Indeed any strictly decreased weight has a positive linear margin, and $\log m_l=o(l)$. At large $D$, (10) therefore gives a mass bound
$$
                  C D^{-1} 2^{-(d-\sum_i\alpha'_i)D}
$$
on balls of radius $2^{-D}$, by covering open neighborhoods with boundedly many neighboring cubes before passing to the limit. This excludes atoms even when the exponent vanishes. The support is perfect, and the mass distribution principle followed by $\varepsilon\downarrow0$ proves (9).

### Upper bound away from intersections

Under (2), restrict to a bounded set of solutions of (3) with pairwise distances between the compact sets $z_i(y)+t_i A_i$ bounded below by $\eta>0$. The covering number of these parameters at scale $2^{-n}$ is at most
$$
           2^{dn-\sum_i L_{t_iA_i}(n)+O(\log n)} .
           \tag{11}
$$
To prove it, start with the integrand one instead of the initial margin tests, and trim each open hole by $3\delta_l$ on either side instead of enlarging it. Use the resulting $w_{i,j}=W(K_{i,l},\ell_j-6\delta_l)$ and costs. Sections 2–4 apply without change, since all upper bounds on failure lengths persist and the initial integrand is simpler. Include these tests in the common probability-one event. The costs equal $L_{t_iA_i}(n)+O(1)$ by the same neighborhood argument in both directions, adjoining $2\delta_l$ to pass between rounded and original sets, then using the gap formula. Condition (8) follows as before. Thus the total mass in a rational cube containing the bounded region in its interior is uniformly bounded.

Choose $N$ large enough that the sets of starts causing failure for different probes are disjoint for all tested levels at parameters within $c\delta_n$ of the solution set, where $c>0$ is sufficiently small in terms of the vector norms. Indeed the corresponding points are within $2\delta_l$ of the original sets and the possible starts are within another $2^{1-l}$. All such parameters pass the trimmed tests through $n$. At each step their failure probability is at least $\sum_i w_{i,j}-Ck\ell_j$, because intersecting the possible starts with $[0,1]$ loses at most $O(\ell_j)$ near either endpoint per probe. Hence the density there is at least $c'2^{\sum_i L_{t_iA_i}(n)}$, by summability of the lengths. Packing disjoint balls of radius $c\delta_n/2$ gives (11).

Consequently, when the costs have simultaneous limiting upper rates along a common subsequence, (9) is exact for any instance of the construction with this separation throughout $Q$. The same conclusion holds when separation varies but is positive at every solution, by a countable union over $\eta=1/j$. No upper bound based on adding the separate costs is asserted at intersections.


## 7. Three sharp thresholds

Use the same $A$ in all positions and for $0<\rho<1$ assume
$$
  \frac{\rho n-L_{uA}(n)}{\log n+\log N(uA,2^{-n})}\to+\infty
                      \quad\text{for some }0<u\le1.
                      \tag{12}
$$
In particular $\lambda(uA)<\rho$ suffices. Put $X=X(tA)$, $0<|t|$ sufficiently small. The next three conclusions and all data choices have the same probability-one event.

**Arbitrary small offsets, $\rho=1/k$, $k\ge2$.** For every sufficiently small vector $(b_1,\ldots,b_k)$ there is an $x$ with all $x+b_i\in X$. This uses $d=1$, $v_i=1$, $\alpha_i=1/k$, and the initial volume at the zero offset vector is $|E|>0$. Thus the map $(x_1,\ldots,x_k)\mapsto(x_2-x_1,\ldots,x_k-x_1)$ sends $X^k$ onto a set containing a neighborhood of zero.

**Weighted sums, $\rho=1-1/k$, $k\ge2$.** For every fixed choice of nonzero real coefficients $c_i$, the set $\sum_i c_i X$ contains an interval. Indeed by Fubini a level $\sum_i c_i x_i=s$ meets $E^k$ in positive $(k-1)$-dimensional volume since $|E|>0$. Parameterize the level by the first $k-1$ coordinates, writing $x_k$ as a function of them. The list of forms has every proper sublist independent, and the full list has rank $k-1$. Take $\alpha_i=1-1/k$ and perturb $s$ via the final offset. The smallness requirement on $|t|$ can depend on the coefficients.

**Arbitrary shapes up to similarity, $\rho=2/k$, $k\ge3$.** Fix distinct real numbers $a_1,\ldots,a_k$. For every sufficiently small nonzero $t$ there exists a perfect set of pairs $(x,s)$ with $s>0$ such that
$$
                   x+s a_i + tA\subset E\quad(1\le i\le k),
                   \qquad x+s a_i\in[0,1].
$$
Indeed use $v_i=(1,a_i)$ and $\alpha_i=2/k$. Every pair is independent and (1) holds in a cube with $s$ bounded away from zero, by Section 1 (using $x$ in the interior of $[0,1]$). For small $t$ the translated sets are separated throughout this cube. By (9) and (11) the set of pairs in this cube has Hausdorff dimension exactly $2-k\lambda(tA)$. The threshold on $|t|$ can be chosen uniformly over any compact set of distinct shapes, by perturbation and finite covering. In particular it works for all shapes in $[0,1]$ with a fixed positive minimum spacing.

For the reverse comparisons, if $\lambda(tA)>\rho$, the corresponding image has Lebesgue measure zero. For the shapes use the normalized ratios
$$
  ((x_i-x_1)/(x_2-x_1))_{3\le i\le k},
$$
which are Lipschitz on each region $|x_2-x_1|\ge1/j$ of $[0,1]^k$. In all three cases the target dimension is $k(1-\rho)$. The lower box dimension of $X^k$ is at most $k(1-\lambda(tA))_+$ by the cover estimate in [Exact dimensions](../ErdosConditionalObservations/TranslationDimensions.md), when $X$ is nonempty. The Lipschitz image has strictly smaller Hausdorff dimension than the target, proving the comparison. In the shape case this only asserts that almost every normalized shape is absent for each such $t$.


### Both behaviors at the critical dimension

For any of these $\rho$, take
$$
 A=\{0\}\cup\{2^{-i^{1/p}}:i\ge1\},\qquad p>1,\qquad n_{j+1}=n_j^4 .
$$
At level $n_j$ take
$$
 \left\lfloor (\log2)(\rho\pm n_j^{-1/2})2^{n_j}n_j^{1-p}\right\rfloor
$$
holes of length $2^{-n_j}$, choosing the same sign at every level and $n_1$ sufficiently large. These are the only holes. Their total length can be arbitrarily small. For each fixed nonzero $|t|\le1$, the neighborhood estimate in [Exact dimensions, Section 1](../ErdosConditionalObservations/TranslationDimensions.md) gives
$$
 L_{tA}(n_j)=\rho n_j\pm\sqrt{n_j}+O_{p,t}(n_j^{1/4}+\log n_j).
$$
The cost is constant between these levels, and $\log N(tA,2^{-n})=O(\log n)$. Thus $\lambda(tA)=\rho$ in both cases, and for all sufficiently small nonzero $t$ the translation set $X(tA)$ has Hausdorff dimension $1-\rho$.

With the minus sign (12) holds and gives the corresponding positive conclusion. With the plus sign the upper estimate (10)–(11) of [Exact dimensions](../ErdosConditionalObservations/TranslationDimensions.md) gives
$$
 \log_2 N(X(tA),2^{-n_j})
 \le (1-\rho)n_j-\sqrt{n_j}+O_{p,t,E}(n_j^{1/4}+\log n_j)
$$
whenever $X(tA)$ is nonempty. Here the extra maximum in that estimate is bounded since $\rho<1$. Raising the covering count to the $k$th power and multiplying by $2^{-k(1-\rho)n_j}$ gives a quantity tending to zero. Hence the corresponding image has Lebesgue measure zero also in this equality case. This distinguishes the two outcomes using the lower-order cost term at fixed dimension.
