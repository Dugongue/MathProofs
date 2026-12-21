# What does one catalyst for many information orders cost?

For a nonempty set of orders $D\subseteq\{1,2,\ldots\}$, allow an arbitrary weight $w_d>0$ at each order. In each dyadic interval $[2^j,2^{j+1})$ represented in $D$, charge the reciprocal of the **smallest** weight present. Add these charges to get
$$
 S(D,w)=\sum_{j\ge0}\ \max_{d\in D,\ 2^j\le d<2^{j+1}} w_d^{-1},
$$
with empty maxima zero.

**Cost theorem.** Up to absolute constant factors, $S(D,w)$ is the least possible simultaneous penalty for using one common catalyst sequence, where loss at order $d$ is measured in $2d$-th roots relative to the individual optimum, then divided by $w_d$. This holds for arbitrary weights without monotonicity. In particular,

* for all orders through $m$ with unit weights the cost is $\Theta(\log(m+1))$;
* for arbitrarily many orders in one interval $[m,2m]$ it is bounded by an absolute constant;
* for all orders and nondecreasing weights it is finite exactly when $\sum_d 1/(d w_d)<\infty$. A logarithmic allowance $w_d=\log(d+1)$ fails, whereas every $w_d=\log^{1+\epsilon}(d+1)$ with $\epsilon>0$ suffices.

The distinction between the first two statements depends on the range of orders, even when the number of tasks at each order is unlimited. The summability criterion in the last statement follows by grouping terms into dyadic intervals.

## Meaning of the cost

For finite probability lists $p,q$ with distinct positive multisets, let $d$ be the first unequal moment of self-information and $\Delta$ its signed difference. Put
$$
 E_N(p,q;z)=\frac{8(d!)^2}{\Delta^2}(\log N)^{2d}
 \left(1-\sum_i\sqrt{(p\otimes z)_i^\downarrow(q\otimes z)_i^\downarrow}\right).
$$
Here $z$ has support size at most $N$. For probabilities $\nu$ supported in $[0,1]$ write
$$
 I_d(\nu)=\sup_{\phi\in C_c^\infty(\mathbb R)}
       \int(2\phi^{(d)}-\phi^2)\,d\nu,\qquad J_d=\min_\nu I_d(\nu).
$$
Optimizing over scalar multiples of each test gives the squared dual norm of differentiation against $\nu$. The [moment law](../UniversalEngineTransfers/InformationMoments.md) gives optimal limiting loss $J_d$ in the normalization $E_N$.

Take any family of fixed pairs representing exactly the orders in $D$, with separate sorting but the same auxiliary sequence. By [simultaneous attainment](../UniversalEngineTransfers/SharedCatalysts.md) the optimal value is
$$
 \inf_{(z_N)}\ \sup_{(p,q)}
 \frac{1}{w_d}\left(\frac{\limsup_{N\to\infty} E_N(p,q;z_N)}{J_d}\right)^{1/(2d)}
 =
 \min_\nu\ \sup_{d\in D}
 \frac{1}{w_d}\left(\frac{I_d(\nu)}{J_d}\right)^{1/(2d)}
 =: A(D,w).
$$
In particular the pair is fixed before taking the limit. The roots correspond to the leading cost on a log dimension scale. No convergence uniform in growing order is assumed. The minimum on the right exists by compactness and lower semicontinuity. Our estimates on it are intrinsic to the interval energies.

The summability phenomenon is related to the [Denjoy–Carleman theory of quasianalyticity](https://arxiv.org/abs/math/0208233). For background on higher derivative energies and convolution see [Bobkov](https://arxiv.org/abs/2412.10200). We give the needed interval estimates directly.

## Two estimates for interval information

First,
$$
              2d/e\le J_d^{1/(2d)}\le 2\pi d.                       \tag{1}
$$
For the lower bound test on $[0,1]$ with $(2x-1)^d$ multiplied by a smooth cutoff equal to one on a neighborhood. This gives $J_d^{1/2}\ge 2^d d!$.

For the upper bound, the probability of density $2\sin^2(\pi x)$ on $[0,1]$ has first information $4\pi^2$, by integration by parts. On rescaling its interval to length $a$, the score representing $\phi\mapsto\int\phi'$ in the corresponding $L^2$ has norm $2\pi/a$. If $\nu$ is the distribution of the sum of independent such variables with possibly different lengths $a_i$, plus any independent residual variable, then
$$
 I_d(\nu)^{1/2}\le\prod_{i\in F}\frac{2\pi}{a_i}
                    \qquad(|F|=d).                               \tag{2}
$$
Indeed transfer one derivative at a time to the indicated variables by integration by parts and apply Cauchy–Schwarz to the product of their scores. Taking $d$ intervals of length $1/d$ proves (1).

Second, write $\Phi(z)=\int e^{izx}\,d\nu(x)$. Then
$$
 |\Phi(t)|\le I_d(\nu)^{1/2}|t|^{-d},\qquad
 \int_0^\infty\frac{-\log|\Phi(t)|}{t^2}\,dt\le\frac{\pi}{4}.       \tag{3}
$$
For the first bound use a cosine with phase chosen so the integral of its $d$th derivative equals $|t|^d|\Phi(t)|$, and a cutoff as before.

For the second bound $\Phi$ is analytic of modulus at most one in the upper half-plane. Compose with the disk map $iy(1+z)/(1-z)$ for $y>0$. The submean inequality for the log modulus at zero on circles of radii tending to one and Fatou's lemma for the negative log give
$$
 \int_{\mathbb R}\frac{-\log|\Phi(t)|}{t^2+y^2}\,dt
       \le-\frac{\pi}{y}\log\Phi(iy).
$$
Here the boundary angular probability pushes forward to $y\,dt/(\pi(t^2+y^2))$. As $y\downarrow0$ the right side tends to $\pi\int x\,d\nu$. Reflecting $x$ to $1-x$ gives the bound with the complementary mean for the same integral. Use monotone convergence and evenness. This proves (3).

## Upper and lower costs

Suppose $S=S(D,w)<\infty$. In each occupied block let $d_j$ be its largest order and $v_j$ its smallest weight. Give that block length $1/(S v_j)$ split equally into $d_j$ intervals. Sum independent sine-density variables on all these intervals. The sum lies in $[0,1]$ even in the countably infinite case. For order $d$ in the block use any $d$ factors there in (2). Then
$$
 \frac{I_d(\nu)^{1/(2d)}}{w_d J_d^{1/(2d)}}
          \le \pi e\,S\frac{v_j d_j}{w_d d}\le2\pi e S.
$$

Conversely suppose $\nu$ has finite penalty $A$. Choose an order $d$ attaining the smallest weight in each occupied block. Group these chosen orders by the dyadic bin $2^k\le d w_d<2^{k+1}$, $k\in\mathbb Z$. Within any one bin the sum of chosen $d$ is at most four times the largest, because at most one is chosen in each order block. A bin cannot contain unbounded orders since $1/w_d\le A$. Call its largest chosen order $b_k$. Thus
$$
 S\le 4\sum_k 2^{-k} b_k ,
$$
summing only occupied bins. On the disjoint intervals
$$
 2\pi e A\,2^{k+1}\le t<2\pi e A\,2^{k+2}
$$
we have $-\log|\Phi(t)|\ge b_k$ by (1), (3) and the definition of $A$. Integrating yields
$$
 \frac{\pi}{4}\ge \frac{1}{8\pi e A}\sum_k 2^{-k}b_k
                    \ge\frac{S}{32\pi e A}.
$$
Consequently
$$
 \boxed{\frac{S(D,w)}{8\pi^2 e}\le A(D,w)\le2\pi e S(D,w).}
$$

## An exact dual for arbitrary budgets

The preceding bounds describe growth. There is also an exact test for feasibility of specified finite bounds $I_d(\nu)\le b_d$, $d\in D$. They hold simultaneously for some probability on $[0,1]$ if and only if, for every finite collection of orders $d_i\in D$, polynomials $P_i$ and nonnegative weights $\lambda_i$ summing to one,
$$
 \min_{x\in[0,1]}\sum_i\lambda_i
   \left(2P_i^{(d_i)}(x)-P_i(x)^2-b_{d_i}\right)\le0.             \tag{4}
$$
Rational polynomial coefficients and rational weights suffice. One term per distinct order suffices as well.

Necessity follows by integrating. Conversely, polynomials suffice in the definition of $I_d$ by cutoff in one direction and uniform polynomial approximation of the highest derivative followed by repeated integration with matching initial data in the other. If no measure works, compactness leaves finitely many polynomial inequalities already inconsistent. The vectors of expected left-hand summands before weighting form a compact convex set disjoint from the closed negative orthant. Strict separation gives a nonzero nonnegative normal, normalized to sum one, giving strict positivity in (4). For repeated orders replace the polynomials by their weighted average within that order. Concavity in the polynomial can only increase the displayed sum. Finally strict positivity on the compact interval survives close rational approximations. This proves (4).

Thus a failed simultaneous budget always has a finite witness, even a single strictly positive polynomial assembled from finitely many orders. For rational budgets the strict positivity can also be certified by positive Bernstein coefficients after degree elevation. Indeed for a monomial $x^r$ the coefficient at index $j$ in degree $n\ge r$ is $\binom{j}{r}/\binom{n}{r}$ by the binomial theorem, uniformly $(j/n)^r+O_r(1/n)$. Apply this to the fixed polynomial. The dual does not impose a uniform degree bound on the certificates.

## Robustness under mixed information orders

Allow distributions to approach moment equality at a rate depending on $N$. With $L=\log N$, let a task of order $d$ be a sequence of pairs with all positive entries bounded below by a task-dependent positive constant and
$$
    L^{d-j}\Delta_j(N)/j!\longrightarrow a_j\qquad(1\le j\le d),
$$
where $\Delta_j$ is the signed difference of the $j$th information moments. Require $P(X)=\sum_{j=1}^d a_j X^j\ne0$, allowing $a_d=0$. Write $I_P$ for the dual energy replacing $\phi^{(d)}$ by $P(\partial)\phi$, and $J_P$ for its minimum. By the [mixed-order theorem](../UniversalEngineTransfers/Crossover.md), the optimal limiting value of $8L^{2d}(1-B_z)$ is $J_P$.

**The same dyadic criterion holds** for the entire class of such tasks of orders $d\in D$, replacing the normalized ratio $E_N/J_d$ by $8L^{2d}(1-B_z)/J_P$. In fact a single sequence gives an upper bound $C S(D,w)$ on the weighted root penalties for all these tasks. The lower bound follows by including the fixed tasks, which exist in every order by the moment law.

For the upper bound assume $S<\infty$. For $|t|\le d$, testing the dual norm on $e^{tx}$ with a cutoff gives
$$
 |P(t)|\le e^d\sqrt{J_P},
$$
because on the unit interval the minimum of the exponential is at least $e^{-d}$ times its maximum. In particular $J_P>0$. Interpolate $P(d x)$ at the $d+1$ equally spaced nodes $x_j=-1+2j/d$. The sum of absolute coefficients of the $j$th Lagrange basis polynomial is at most
$$
 \frac{2^d}{(2/d)^d j!(d-j)!}.
$$
Summing and using $d!\ge(d/e)^d$ yields
$$
          \sum_{i=1}^d |a_i|d^i\le(2e^2)^d\sqrt{J_P}.             \tag{5}
$$

Use the same sine convolution as for fixed orders. For $d$ in block $j$ and $1\le i\le d$, (2) with $i$ of that block's factors gives
$$
             I_i(\nu)^{1/2}\le (4\pi S w_d d)^i.
$$
Since $S w_d\ge1$, the triangle inequality for the dual norms and (5) give
$$
      I_P(\nu)^{1/2}\le(8\pi e^2 S w_d)^d\sqrt{J_P}.               \tag{6}
$$
Thus even arbitrary cancellation among the derivatives cannot force a larger order of the simultaneous penalty.

We detail why a common sequence of lists realizes this upper bound, since the trajectories need not share a rate of convergence. At stage $h$ smooth the constructed $\nu$ as in simultaneous attainment, approximating the upper bounds on all its finite pure-order energies with indices at most $h$ to within $1/h$ from above. Denote this smooth density by $f_h$, choosing endpoint exponent $2h+4$. Only finitely many pure orders are needed at any one stage. If $D$ is bounded, energies above its maximum need no bound.

For fixed $h$ use the profile construction of the mixed-order theorem for this density with reserve chosen for $h$, that is, profile interval length $L-(2h+4)\log L$ before translation and rounding. With this common auxiliary the difference
$$
   8 L^{2d}(1-B_z)- I_{P_N}(f_h\,du),
      \qquad P_N(X)=\sum_{i=1}^d L^{d-i}\Delta_i(N)X^i/i!,
$$
tends uniformly to zero for $d\le h$, all positive probabilities at least $1/h$, and coefficients of $P_N$ bounded in absolute value by $h$. Indeed otherwise extract a subsequence with fixed $d$ and converging coefficients. The fixed-profile proof in the mixed-order theorem applies along that subsequence, including for zero limiting coefficients. The longer reserve relative to order $d$ still gives relative profile length tending to one and rounding error $o(L^{-d})$ in square-root norm. The profile energy is continuous in the coefficients by the finite pure energies through $h$. This contradicts the failure of uniformity.

Take increasing starting cutoffs so that this stage error is at most $1/h$ and use each stage until the next cutoff. Any one task eventually lies in the stated bounds. By the triangle inequality the resulting limsup of $8L^{2d}(1-B_z)$ is at most
$$
                 \left(\sum_{i=1}^d |a_i|\sqrt{I_i(\nu)}\right)^2,
$$
which satisfies exactly the estimate used in (6). Thus the one common sequence works even though the coefficients appearing at each finite stage may depend on the list size. The ordering of quantifiers remains pointwise in the sequence of pairs.

## A second range parameter, the order of the loss

Use the assumptions and notation of the [homogeneous loss theorem](Homogeneous.md). The contact power $r\ge1$ of the cost and the information order $d$ are independent parameters. For a prescribed pair and cost, measure performance by
$$
    \left(\frac{\limsup_N(\log N)^{dr}\,\mathrm{loss}_N}
       {\kappa |\Delta/d!|^r J_{d,r}}\right)^{1/(dr)} .
$$
Here the auxiliary list is shared, while pairings can be chosen separately.

**Two range laws.**

1. For any fixed $r$, the weighted cost theorem with $S(D,w)$ still holds, with constants allowed to depend on $r$.
2. For $d=1$ and all $1\le r\le R$, the least worst performance is $\Theta(1+\log R)$ with absolute constants. Over the whole half-line of powers, let $v(r)>0$ be nondecreasing. A single sequence can keep performance at most a constant times $v(r)$ at every power if and only if
$$
                   \sum_{j\ge0}1/v(2^j)<\infty .                 \tag{7}
$$
More generally under (7) and $S(D,w)<\infty$ there is one sequence achieving performance at most
$$
             C S(D,w) w_d\, v(r)\sum_{j\ge0}1/v(2^j)
$$
at every order $d\in D$ and every power $r$. For the corresponding finite power range ending at $R$, truncate the sum at $\lfloor\log_2 R\rfloor$. [The joint theorem](JointPrice.md) sharpens the product estimate to a sum of logarithms for growing rectangular ranges.

The statements are pointwise for the entire family of fixed pairs and costs. For the lower bounds it suffices that each required index be represented by one task.

### Bounds in the two parameters

For all $r\ge1$ we have $J_{d,r}^{1/(dr)}\ge dr/e$. Indeed, test with $e^{tx}$ on the interval. For $r>1$ put $Y=e^{tx}$ and use
$$
 \frac{\int Y\,d\nu}{\|Y\|_{r'}}\ge e^{-t/r}
$$
for $t>0$, by $Y^{r'}\le e^{t(r'-1)}Y$ and $\int Y\,d\nu\ge1$. Take $t=dr$. For $r=1$ use a smooth cutoff supported on an arbitrarily small enlargement.

We construct a single density on the unit interval with first derivative score of $L^r$ norm at most $C r v(r) Z$, where $Z=\sum_j1/v(2^j)$ over the allowed range. If this range ends at index $k$, extend the values $v_j=v(2^j)$ for $j>k$ by $2^{j-k}v_k$. In either case replace them by
$$
              u_j=\min_{0\le i\le j}2^{j-i}v_i.
$$
These are nondecreasing, grow by at most a factor two at each step and satisfy $\sum_j1/u_j\le4Z$ by the geometric series.

On the middle part of the interval use height $e^{-1}$. Proceeding outwards on each side use successive intervals of lengths $1/(16Zu_j)$, on which the log height decreases linearly from $-2^j$ to $-2^{j+1}$. Use zero beyond their limit and normalize. The central plateau has length at least $1/2$, so normalization is bounded. The density is absolutely continuous because on each flank the integrated absolute derivative equals the entire drop by telescoping. On flank interval $j$ the absolute score is $16Zu_j2^j$, with probability at most $C e^{-2^j}$. For $2^k\le r<2^{k+1}$, the norm from $j\le k$ is bounded by $16Z v(r)r$. The triangle inequality for the other intervals adds at most
$$
        C Z v(r) r\sum_{l\ge1}4^l e^{-2^{l-1}} .
$$
This proves the claimed estimate. For a single power $r$ take the density proportional to $[x(1-x)]^r$. Its score norm is at most $C r$, since the integral before normalization of the $r$th power of the score times the density is at most $r^r$, and the normalizing integral is at least $(3/16)^r/2$. Thus $J_{1,r}^{1/r}\le C r$.

Use independent rescaled copies of the constructed density in the dyadic block convolution above. The proof of (2) works by Hölder with the product of the scores in $L^r$, including $r=1$. This proves the asserted product bound on the interval energies. Likewise for a single power the density proportional to $[x(1-x)]^r$ on $d$ equal subintervals, convolved after translation to start each interval at zero, gives $J_{d,r}^{1/(dr)}\le C dr$. For fixed $r$ the lower bound in the cost theorem follows by repeating (3) and the bin argument with $I_{d,r}^{1/r}$ and $C dr$ replacing $I_d^{1/2}$ and $2\pi d$. Cosine tests are valid for $r=1$ with a cutoff of supremum one.

### Necessity in the loss parameter

Take any limiting auxiliary law $\nu$ of a candidate sequence. The homogeneous lower bound transfers all performance bounds to it. Suppose for the dyadic powers $r=2^j$, $j\ge1$, we have $I_{1,r}(\nu)^{1/r}\le A r v_j$. Already the first such bound implies that $\nu$ has an absolutely continuous density $f$ vanishing at both endpoints. Indeed its distributional derivative is a finite signed measure $g\,d\nu$ by duality, so $\nu$ is the density given by the cumulative integral of that measure (their difference is a constant distribution vanishing on the negative axis). Thus the derivative itself is an integrable function. For each required $r$, $\int |f'/f|^r f\le (Arv_j)^r$ by duality, using zero score on the zero set.

From a point of maximum height at least one, travel towards zero at an endpoint. Take disjoint successive intervals of lengths $\ell_j$ between the first hits of heights $e^{-r}$ and $e^{-2r}$ for successive dyadic $r$. Throughout such an interval $f\ge e^{-2r}$. Integrating the absolute logarithmic derivative and applying Hölder yields
$$
               r\le e^2 A r v_j\,\ell_j^{1-1/r}.
$$
Hence $1/(A v_j)\le e^2\ell_j^{1-1/r}$. If $\ell_j\ge e^{-r}$ then $\ell_j^{1-1/r}\le e\ell_j$ and otherwise it is bounded by $e^{1-r}$. Summing gives $\sum_{j\ge1}1/v_j\le C A$, also for every truncated range. The bound at $r=1$ separately forces performance at least one. Using $J_{1,r}^{1/r}\le C r$ proves necessity and the finite logarithmic lower bound.

### A common sequence of lists

For clarity we justify passage from the convolution bounds to simultaneous performance over arbitrary real powers. Use the canonical cost
$$
 c_r(a,b)=\frac{|a-b|^r}{((a+b)/2)^{r-1}}
$$
with value zero at the origin. For sorted matching this is the $r$th moment of $|a-b|/((a+b)/2)$ under the probability assigning weights $(a+b)/2$ to matched entries.

First realize the convolution upper bounds for every rational power in the requested range, including the upper endpoint separately if finite, using also that endpoint plus one to control tails. For this last exponent use the finite score bounds available from the geometric extension of the density, with arbitrary finite constants. The fixed-power construction also has finite score norms in a neighborhood to the right of its chosen power, since the endpoint exponent equals that power. There it suffices to include just one slightly larger exponent.

Here the simultaneous construction is the same diagonal argument used for (6). At stage $h$ take the first $h$ exponents in an enumeration and orders at most $h$ in $D$. Smooth and contract the profile, mixing in a polynomial-endpoint density of exponent greater than every $dr+d+2$ in this finite list. As in [the homogeneous theorem](Homogeneous.md), all finitely many energy bounds hold to within $1/h$ by taking the contraction and mixing sufficiently small. Use one reserve and rounding shift large enough for every exponent and order at this stage. For each fixed stage the profile upper bounds apply uniformly to pairs of the stated orders with positive entries at least $1/h$ and $|\Delta|\ge1/h$. Indeed the fixed-profile Taylor and endpoint estimates in the homogeneous proof use only bounded information shifts, finitely many exponents and the chosen profile. Equivalently extract converging probability lists from any attempted countersequence and apply those same Taylor bounds with the convergent leading coefficient. Increasing the starting cutoffs gives all asserted upper bounds on the scaled canonical moments.

For an intermediate real $r$ use the probability norm inequality with a larger rational power less than twice $r$, or the included endpoint. To avoid any loss from a jump of $v$, take that larger power strictly below the next dyadic boundary, so that the bound proved using $v_k$ at the left endpoint still applies. The first moment estimates for the convolution factors used exactly this left endpoint value. This proves the desired canonical upper estimates with absolute constants for all powers.

Finally any fixed admissible cost of contact $r$ is at most $(\kappa+\epsilon)c_r$ when the relative difference is sufficiently small, and at most $C(a+b)$ elsewhere. The latter region contributes $o(L^{-dr})$ by the canonical bound at a strictly larger exponent and Markov's inequality. Let $\epsilon$ decrease to zero. This completes the two range laws.
