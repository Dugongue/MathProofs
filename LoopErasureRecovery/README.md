# An effective Brownian reconstruction and a rational series for the three-dimensional loop-erasure exponent

This note addresses [ProofAtlas entry 395](https://www.proofatlas.ai/open-problems/#problem-exact-growth-exponent-of-the-three-dimensional-loop-erased-random-walk). The proposed answer is a convergent series. It uses no decimal estimates for any critical exponent. This is an informal proof for independent review.

## 1. Result and strategy

Write $\beta$ for the three-dimensional loop-erased random walk growth exponent, equivalently the almost sure Hausdorff dimension of its scaling limit. We specify rational numbers $b_j$ by finite tests, terminating for every $j\ge1$, such that

$$
 \boxed{\displaystyle \beta=b_1+\sum_{j=1}^\infty (b_{j+1}-b_j),\qquad
               |b_j-\beta|\le2^{-j}.}
$$

The series is absolutely convergent. The definition in §8 uses only a Brownian reconstruction on the closed unit ball, two tests on pairs of compact sets and rational enclosures. Neither a mesh threshold for convergence of loop erasure nor the constants in its power laws are inputs. No tractability or elementary closed form is asserted.

The issue with simply taking ratios at two lattice scales is that even a power saving with unspecified constants gives no particular guaranteed cutoff. Here the two sides come from *different* events. The upper event permits all intersections inside a small ball. The lower one also prescribes the locations of the two traces in two collars. The price of concatenating copies of a block is explicit. Qualitative separation estimates ensure that the two events have the same exponential rate. This distinction lets us use estimates with unknown constants only to prove termination.

The second ingredient is an effective version of the recovery characterization of the scaling limit. We first show how to choose a uniform probability of hitting loop erasure from nearby, on macroscopic scales. We then replace the discontinuous intersection test in the loop decoration by a continuous one. This gives closed constraints on an effectively compact space of laws with a unique solution.

### Inputs and conventions

For simple random walk on $\mathbb Z^3$ use open Euclidean balls $B(t)$ about zero and include the first vertex outside in a stopped walk. Let $K_R$ denote the chronological loop erasure of a walk from zero stopped on leaving $B(R)$ and $W_R$ an independent ordinary walk with the same start and stopping rule. Use vertex sets for lattice intersections. Let $E_R$ be the probability that $W_R$ after time zero avoids $K_R$. Let $E_R^\infty$ use instead the first-exit prefix of infinite loop erasure. A suffix at $h$ starts with the **last** vertex in $B(h)$, included. Write $E(h,R)$ for the probability that $W_R$ avoids the suffix of $K_R$ at $h$.

Here are the non-effective results used in the argument.

* With $\alpha=2-\beta\in(0,1)$ one has $E_R^\infty\asymp E_R\asymp R^{-\alpha}$ and $E(h,R)\asymp (h/R)^\alpha$ at dyadic scales. We only need the upper estimate for the latter. We use [Shiraishi, §§6–7](https://arxiv.org/pdf/1310.1682), in particular Propositions 6.2.1, 6.2.2 and 6.2.4 for the comparisons, and [Li and Shiraishi, Theorem 1.2](https://arxiv.org/pdf/1807.00541) for the sharp escape estimate. For the Hausdorff dimension identification see [Shiraishi](https://arxiv.org/abs/1604.08091).
* By Shiraishi's Theorem 6.1.5, the avoidance event for $E_R$ has a subevent of probability at least $cE_R$ on which all vertices of $K_R$ outside $B(3R/4)$ have first coordinate at least $2R/3$, and all such vertices of $W_R$ have first coordinate at most $-2R/3$. Reflect the first coordinate if necessary.
* Write $D=B(1)$ in Euclidean space. The rescaled ranges converge in law in Hausdorff distance to $K$ and $W$, respectively. Here $W$ is the range of Brownian motion stopped on leaving $D$. The law of $K$ on connected compact subsets of $\overline D$ containing zero and meeting the sphere at a single point is characterized by adjoining all loops of an independent intensity-one Brownian loop soup in $D$ hitting $K$, and taking closure. The resulting set has law $W$. We use [Cai, Croydon, Li and Shiraishi, Theorems A′ and B](https://arxiv.org/pdf/2612.24071), abbreviated CCLS below. See also [Cai, Li and Shiraishi](https://arxiv.org/abs/2610.12047) and the original scaling theorem of [Kozma](https://arxiv.org/abs/math/0508344).

All comparisons below with explicit factors are for sufficiently large lattice scale at **fixed** shape ratios. The threshold need never be known. This convention is important, for example when a fixed ratio is exceptionally small. For radii within bounded factors of dyadic ones we will spell out comparisons or round with slack. The constants in $\asymp$ and $\lesssim$ never enter a test.

## 2. Macroscopic walk estimates

We collect some details to keep the constants in the two constructions independent of implicit rates. The free Green function counting visits satisfies

$$
 G(x,y)=(3/(2\pi)+o(1))\,|x-y|^{-1}
$$

as the distance tends to infinity, uniformly in direction, by the simple walk Green asymptotic, for example [Lawler and Limic, Chapter 4](https://www.math.uchicago.edu/~lawler/srwbook.pdf). For a killed Green function subtract the expected free Green function at the exit. These facts imply the following rules.

1. From distance $d$ the chance of ever hitting a ball of radius $a<d$ is at most $(1+o(1))a/d$, by stopping the free Green function with pole at the center. A nonnegative harmonic function on $B(t)$ with nonnegative exit data has ratio at most $100$ between any points in $B(t/2)$. Indeed for an exit distribution, reverse the killed Green function from the inner neighbor of the exit to the pole in $B(t/2)$, first stopping on entering $B(3t/4)$. From there the killed Green function to this pole is between $0.032/t$ and $3/t$, by the ball Green formula below. For clarity, the latter formula on scaling to the unit ball is

$$
 \frac{3}{2\pi}\left(|x-y|^{-1}-
 (|x-y|^2+(1-|x|^2)(1-|y|^2))^{-1/2}\right).
$$

It follows by the invariance principle and subtraction, uniformly for separated points on these compact sets by subsequences. The displayed lower estimate uses $|x-y|\le5/4$ and $(1-|x|^2)(1-|y|^2)\ge21/64$.
2. A corridor with a center line of length at most $10^4 l$ and clearance $10^{-16} l$ yields a killed Green function between its ends of at least $2^{-10^{30}}/l$. Here the corridor contains the entire neighborhood of the center line of the indicated radius. To see this use steps of at most $a=10^{-19}l$ along the line. From within $a/4$ of one center, the chance of reaching the $a/4$-ball at the next before leaving its $10a$-ball is at least $1/100$, by optional stopping of the Green function with pole at the next center (and probability one for starts already inside). At the last center the Green function from this distance killed at $10a$ is at least $1/(10a)$ by subtraction. For distances $o(a)$ use the positive free Green function also at bounded distances. There are at most $2\cdot10^{23}$ steps. The same argument gives some positive constant for any fixed positive clearance and bounded length in units of $l$.
3. At a vertex $x$ on the free side of a spherical cut, suppose forbidden sites $F$ are on the far side. With $e$ the unit direction pointing normally into the free side, assume

$$
 e\cdot u\le |u|^2/(2s)\quad(x+u\in F,\ |u|\le 2a),
 \qquad a\le s/1000.
$$

The condition holds for a supporting plane, or for an obstacle exterior to a sphere when $x$ is inside, with $s=|x|$ in coordinates about its center. Given exit from the ball of radius $a$ at $x$ without hitting $F$, the chance that $e\cdot u\ge a/100$ at exit is at least $1/100$. Indeed the lattice harmonic polynomial

$$
 H(u)=e\cdot u+\frac{3(e\cdot u)^2-|u|^2}{16a}
$$

vanishes at zero, is nonpositive on the obstacle, is at most $-a/30$ on the unfavorable exit and at most $2a$ on the rest. Stop at the obstacle or exit. The same proof works when a return to the starting site is forbidden. Exit sites that are forbidden count as failures of survival.

## 3. A uniform hitting test with specified parameters

We need the following precise consequence of the multiscale method of CCLS §5. We include the parameter choices and details, since merely knowing that some positive power works would be insufficient. Lengths in this paragraph are in the unit ball after division by $N$. Given rational $0<d<1/10$ and $0<\varepsilon<1$, one can specify a rational $0<\rho<d/100$ such that, for all sufficiently large $N$, except on a set of $K_N$-probability at most $\varepsilon$,

$$
 \sup_{\operatorname{dist}(y,K_N/N)\le \rho}
 P_y(\text{miss }K_N/N\text{ until leaving }B(y,d))\le\varepsilon. \tag{1}
$$

Here $y$ is any lattice point in mesh units, and the test walk is unrestricted by the unit ball. We give the proof in unscaled units until the last step.

### Capacity in one visit

Use capacity relative to the visit-count Green function, so the equilibrium charge at $v$ of a finite set is the probability from $v$ of no positive-time return to the set. Last exit gives the hitting probability as the Green potential of these charges. The same convention with killing gives larger charges.

We first record the numerical content of the persistent-piece argument of CCLS Lemma 5.4. From $a$ take a walk $X$ stopped at exit of a finite region containing $B(a,4L)$, and allow a prior simple list ending at $a$, contained in $B(a,L/64)$. The list need not have adjacent entries. Let $\sigma$ be first exit from $B(a,L/2)$. In the erasure at $\sigma$, retain the prefix through the **earliest** vertex subsequently visited by $X[\sigma,T]$, including $X_\sigma$ as a possible choice, with $T$ the final exit time. This piece $J$ is in the current erasure at every time from $\sigma$ to $T$. With probability at least $q=2^{-200}$ it has capacity at least $qL$.

Here is a verification. Start $Y$ independently at distance between $3L/4$ and $L$, and let $Z$ count equal-site pairs at times $i<\sigma$ and $j$ before $Y$ exits $B(a,2L)$. Both killed Green functions are at least $1/(10L)$ on $B(a,L/32)$ by subtraction (for the second use a ball about the target inside $B(a,2L)$). Thus $\mathbb E Z\ge 2^{-26}L$. The sum of squared free Green functions from any point of $B(a,2L)$ over that ball is at most $10^4 L$ for large $L$, by the Green asymptotic and unit cube volume comparison in distance shells. Ordering the two times for each walk bounds its expected product of local times at $u,v$ by $G(u,v)(G(x,u)+G(x,v))$ for start $x$. Hence $\mathbb E Z^2\le 4(10^4 L)^2$ by $2ab\le a^2+b^2$ applied to the two sums.

At a counted meeting, given the histories, the two futures run to exit of the same region are exchangeable. With probability at least half the earliest index they hit on the current erasure of $X$ is attained by $Y$ no later in list order than by $X$. The prefix through the earliest index hit by the future of $X$ persists and lies in $J$. Thus $Y$ hits $J$ with probability at least $(\mathbb EZ)^2/(4\mathbb EZ^2)$, by summing over pairs then applying Cauchy–Schwarz. Given $X$, this probability is at most $10\,\operatorname{cap}(J)/L$ by last exit. These bounds imply the stated claim.

Fix $z$ and a scale $r$. Put $A_1=\{r\le |x-z|<2r\}$, $\Omega=\{r/2\le|x-z|<4r\}$ and $A_2=\{r/3\le|x-z|\le5r\}$. For $F\subset A_2$ let $u(F)$ be the probability from $z$ to hit $F$ before exiting $B(z,8r)$. Then

$$
 u(F)\ge \operatorname{cap}(F)/(100r),\qquad
 P_x(T_F<\infty)\le 100r\,u(F)/b
 \quad(\operatorname{dist}(x,F)\ge b)
$$

for fixed positive $b/r$, by subtraction at the center and last exit.

Consider a single visit starting in $A_1$ and ending on exiting $\Omega$. Run chronological erasure with the previous stack restricted to $A_2$, preserving its order. Restriction commutes with subsequent updates during this visit, since all appended sites belong to $A_2$. Write $f(x)=\pm|x-z|$, choosing either direction. Fix two levels $s,s+\xi r$ within the range of $f$ between radii $r$ and $2r$, with $0<\xi<1/10$. Suppose at some time the stack lies entirely in $\{f\le s+1\}$ and the stack at the end of the visit reaches $s+\xi r$. Let $P$ be its prefix through the first such reach. For any rational $0<p<1/10$ we have

$$
 \Pr(\text{both conditions and }u(P)<\delta)\le p, \tag{2}
$$

where the following choices suffice. Choose $m\ge3$ with $(1-q/200)^m<p$, put $\Delta=\xi r/(m+2)$, $L=\Delta/1000$, $a=L/1000$ and $\delta=q a/(10^8 r)$.

Indeed use successive levels $s+i\Delta$, $1\le i\le m+1$. For the event that the final stack first crosses a level with a specified prefix $(F,v)$ of low hitting probability after the stack has been in $\{f\le s+1\}$, condition on its last creation, as in CCLS (5.55). More explicitly, at time $t$ the stack is $F$, the low-level containment has already occurred, the next site is $v$ beyond the level, and the remaining walk avoids $F$. These alternatives are disjoint, and exhaust the event by taking the last time the prefix was absent. Here $F$ is nonempty since the initial element of the restricted stack persists. Conditionally the walk from $v$ is conditioned only to avoid $F$ until exit of $\Omega$.

At its first exit from $B(v,a)$, conditional just on avoidance to that exit, the directional estimate of §2 puts it with probability at least $1/100$ at a point $x$ beyond the level by at least $a/200$. Use the direction of increasing $f$ and the spherical inequality there, since $v$ is the first vertex beyond the level. If $u(F)<\delta$, the probability of subsequently hitting $F$ from such $x$ is at most $20000r\delta/a<q/2$. The persistent-piece estimate from $x$ at scale $L$ applies to the new portion of the stack from $v$ onward, which is contained in $B(x,L/64)$. It works with exit from $\Omega$, which contains $B(x,4L)$. With probability at least $q/2$ the continuation avoids $F$ and retains a piece of capacity at least $qL$ before the next level. Conditioning on avoidance for the whole visit costs no further factor in this lower bound, since its probability is at most that of avoidance until the first small exit. The piece lies in the final prefix before any crossing of the next level, since it persists from its creation and the stack at that time has not reached the next level. It gives $u\ge qL/(100r)>\delta$. Iterating over the $m$ transitions proves (2). The levels used here are separated by macroscopic distances, so unit overshoots cause no change in these inequalities.

### From visits to all near starts

Here are details of the visit summation, following CCLS Lemmas 5.8–5.9 and Theorem 5.10. Take even $I\ge 12$ scales $r_i=64^i s_0$, $1\le i\le I$. For the underlying infinite walk count successive visits, entering any $A_1$ and continuing to exit of its $\Omega$ before looking for the next entrance. The enlarged annuli $A_2$ are disjoint. For the total count $V$,

$$
 \Pr(V\ge m)\le 4\cdot 64^{I/2}(99/100)^{m-1}.
$$

Indeed the free Green function with pole $z$ along the walk is a nonnegative supermartingale. Between visit entrance and exit its ratio $D'$ lies outside $(2/3,3/2)$ by the Green asymptotic. Since $2\sqrt{D'}/(1+D')\le 2\sqrt{6}/5<99/100$, the expected square root contracts by $99/100$ at each visit, and cannot increase in expectation between visits. Compare its possible entrance values, counting zero at infinity.

Fix $\lambda=10^5$, $M=24\lambda$, $\xi=1/(M+2)$, $p=2^{-100\lambda}$. Use (2) with these parameters. At each scale take the sign so the walk starts on the low side of the annulus, discarding a scale containing the start in $\Omega$. At the $j$th visit to this scale, $j\le M$, test (2) for levels

$$
 h_{j-1}, h_j,\qquad h_i=h_0+i\xi r,\qquad
 h_0=r\text{ for the plus sign},\quad h_0=-2r\text{ for the minus sign}.
$$

Conditionally on the entrance history the probability of failure in (2) is at most $p$. By iteration and a union bound the probability that $V>\lambda I$ or at least $I/12$ failures occur among the first $\lambda I$ visits is at most

$$
 4\cdot64^{I/2}(99/100)^{\lambda I-1}+2^{\lambda I}p^{I/12}
 \le 2^{-100 I}.
$$

Outside this exceptional event consider the final loop erasure at any stopping time, meeting $B(z,s_0)$ and also leaving $B(z,8r_I)$. Discard scales with more than $M$ visits, a failure, or either endpoint in $\Omega$. At least $I/2$ remain. On each remaining scale, in the final path take the first vertices strictly beyond $h_0,\ldots,h_M$. Their last visits by the walk are strictly ordered and belong to nondecreasing visit numbers $b_0,\ldots,b_M$ in $[1,M]$. At the least $j$ with $b_j\le j$ we have $b_{j-1}=b_j=j$. At the earlier last visit the entire current erasure is the prefix ending there, hence lies below $h_{j-1}+1$. At the later last visit the prefix now reaches beyond $h_j$ and persists through the end of that visit, since all its vertices have had their last visit. Restricting to $A_2$ gives the conditions of (2), and the tested prefix is contained in the final path. Thus the part there has $u\ge\delta$.

From every point within $r_i/6$ of $z$ the chance to hit that part before leaving $B(z,8r_i)$ is at least $\delta/100$ by the harmonic comparison of §2 on $B(z,r_i/3)$. Successive exits therefore bound the miss probability from anywhere in $B(z,s_0)$ by $(1-\delta/100)^{I/2}$.

Finally set $s_0=dN/(100\cdot64^I)$ and $\rho=s_0/(10N)$. Take a grid of lattice centers covering $B(2N)$ within $s_0/3$ with at most $(100N/s_0)^3$ members. Choose the first even $I\ge12$ for which $(100N/s_0)^3 2^{-100I}$ and $(1-\delta/100)^{I/2}$ are each less than $\varepsilon$. The ratio $N/s_0$ is specified independently of $N$. A relevant grid center sees a path crossing the required radii because the end vertices are at least $N$ apart. The last test ball is inside $B(y,dN)$. This proves (1).

## 4. Effective recovery

Effective evaluation means rational enclosures to any prescribed rational accuracy. We detail the stopping rules.

For free Brownian motion independent of $K$ and any fixed start, the probability of approaching within strictly less than $3\rho/4$ of $K$, then moving strictly more than $2d$ from the approach point while missing $K$ throughout a fixed finite observation interval, is at most $2\varepsilon$. Indeed in the walk approximation use the first approach within $\rho$ and (1) with the strong Markov property. If the approach and later displacement occur at times $u,v$, at least one of these positions is farther than $d$ from that first approach. The limiting event with strict inequalities and a miss is open in path and compact-set variables. Joint convergence and the open-set inequality give the assertion. The strict slack permits passage to lattice vertices.

For Brownian loops of duration $t$ rooted at $x$, take free bridge probability times $(2\pi t)^{-3/2} dx\,dt/t$ and restrict to paths in $D$ as in CCLS (2.1). For $t\in[a,A]$, $0<a<1<A$, the expected loop measure missing $K$ but coming within $\rho/2$ is at most

$$
       1000 a^{-2}\big(\varepsilon+100d^3 a^{-3/2}\big). \tag{3}
$$

By reversal take the approach in the first half at cost two. Up to $3t/4$ the free bridge has density at most $8$ relative to free motion. For free motion, from first entry at distance at most $\rho/2$ before $t/2$, either there is displacement greater than $2d$ by $3t/4$, or the position $t/4$ after entry lies in a ball of radius $2d$, of probability at most $100d^3t^{-3/2}$ by the Gaussian density. In the first alternative apply the preceding bound through $3t/4$. Integration gives (3).

Use the space $\mathcal H$ of nonempty compact subsets of $\overline D$ with Hausdorff distance. For rational $\eta\in(0,1)$ make the following choices.

* Omit durations $>A$ at expected count at most $10 A^{-3/2}$. Below duration $a$, attached loops of diameter at most $\eta$ change the set by at most $\eta$. The expected number of larger loops there is at most

$$
 1000\int_0^a t^{-5/2}\exp(-\eta^2/(100t))\,dt.
$$

Use the representation of a free bridge as Brownian motion minus its linear endpoint interpolation and the coordinate reflection principle. Choose dyadic $A,a$ making both count bounds less than $\eta$, using $e^{-x}\le6/x^3$ in the integral.
* Choose dyadic $d<\eta,\varepsilon$ making (3) less than $\eta$ and take $\rho$ from (1). Keep loops of durations in $[a,A]$ in $D$ by independent thinning with probability $(1-2\operatorname{dist}(\ell,F)/\rho)_+$ for test compact $F$. Adjoin the retained loops to $F$. Let $T_\eta f(F)$ denote the expectation of $f$ of this union.

For $0\le f\le1$ of Lipschitz constant at most one, recovery and the preceding estimates give

$$
 \left|\int T_\eta f\,d\nu-\mathbb E f(W)\right|\le4\eta,
                  \qquad \nu=\mathcal L(K).                  \tag{4}
$$

Moreover $T_\eta f$ is Lipschitz with constant at most $1+20a^{-2}/\rho$ by using the same loops and uniform thinning variables and bounding the probability of any different acceptance. For **any** fixed $F$, as $\eta\downarrow0$ with $a\to0$ and $A\to\infty$, these expectations tend to those for exact decoration of $F$. Above any fixed diameter the loop list is almost surely finite, so the tests eventually agree on it. Smaller retained loops are within that diameter plus $\rho$ of $F$.

### Finite enclosures

Use bounded Lipschitz tests built by distances, extrema and linear interpolation. Here are details ensuring that no probability oracle is involved.

1. Free Brownian motion on $[0,T]$ can be replaced by polygons through Gaussian increments on equal intervals of length at most $h$. With $\lceil T/h\rceil$ intervals the probability of uniform error exceeding $u$ is at most $12\lceil T/h\rceil \exp(-u^2/(24h))$ by the coordinate reflection principle. For bridges subtract the linear endpoint term. Gaussian integrals on boxes and the duration and root weights have rational enclosures by interval subdivision, truncating tails by Gaussian bounds. Use unit-time paths scaled for variable durations. Square roots, exponentials, logarithms and $\pi$ admit elementary rational intervals.
2. In (4) take potential loops with roots in a bounding cube and test their maximum radius. The unrestricted count is Poisson with explicit finite mean, truncated by Markov's inequality. Given the count the loops are independent with the normalized root, duration and bridge distributions above. Refine the boxes so the accumulated polygon uncertainty tends to zero, for instance using increment widths at most the requested spatial tolerance divided by ten times the number of intervals per path. On each box of variables use upper and lower bounds, assigning the whole range when a comparison is ambiguous. The bridge maximum has no atom at radius 1 for almost every root, by absolute continuity before its terminal time and immediate crossing upon hitting. Uniform acceptance variables have null equality events. Thus ambiguity bounds tend to zero by bounded convergence as polygon errors and exceptional probabilities tend to zero and boxes are refined. For the stopped Brownian range truncate the time at $T$ with error at most $10T^{-3/2}$ by the endpoint density. Bracket the exit by first possible and first certain crossings for the polygon enclosure. These times coalesce almost surely by immediate crossing and continuity, hence the ranges converge in Hausdorff distance. This works also with other fixed rational stopping radii. Stop when the rational gap is small enough. Extrema and distances on finite polygons and balls can be bounded by subdivision or real closed field tests.
3. Use all dyadic tolerances and a countable determining class of tests in (4), such as finite minima of truncated distance cones about finite rational sets with rational levels and slopes, rescaled to range in $[0,1]$ and Lipschitz constant at most one. These determine laws by uniform approximation of Lipschitz functions. Also impose support on connected sets containing zero and meeting the sphere. For an explicit test use

$$
 c(F)=\inf\{t>0:\text{any two points in }F
                 \text{ can be joined in }F\text{ by steps of length }<t\}.
$$

This is $2$-Lipschitz by transferring chains and vanishes precisely for connected compact sets by separation. Require zero integral of $c(F)+\operatorname{dist}(0,F)+1-\max_{x\in F}|x|$.
4. The resulting compact family of laws is a singleton. Indeed (4) at all accuracies and bounded convergence imply exact recovery. Since the original set is contained in its decoration, almost surely it meets the sphere only at the unique Brownian exit point. Thus CCLS Theorem B applies.

To enclose the integral of a further such test, use finite nets in $\mathcal H$ formed by all nonempty subsets of a finite rational net in $\overline D$. Take probability weights on the net and impose the first $m$ constraints, allowing the net radius times each Lipschitz constant plus rational coefficient errors. Take errors totaling at most $1/m$ per constraint including the objective. This uses only rational linear inequalities. Rounding an actual law to the net shows inclusion. Conversely any sequence of feasible weights has weakly converging subsequences by compactness, each limit satisfying every constraint and hence equal to $\nu$. Thus the objective intervals including rounding errors shrink to a point. Enumerations may use increasing description length with lexicographic tie breaking.

In particular the joint law of $K$ and an independent stopped Brownian range admits increasing lower bounds for the probabilities of the open conditions below. Use Lipschitz cutoffs increasing to their indicators. For forbidden simultaneous membership in a closed region $A$ use the positive margin

$$
 \min_{x\in A}\max(\operatorname{dist}(x,K),\operatorname{dist}(x,W)),
$$

restricting to a fixed bounding ball. Single-trace exclusions are similar.

## 5. Changing endpoints and connecting two paths

We specify constants generously. Put

$$
                C=2^{10^{60}}.
$$

We use this constant for each **complete** comparison in (9) below. We keep track of the losses to show it suffices.

### Path weights

Let $D_0$ be a finite walk domain, with killing on exiting. For a simple path $\gamma$ to a specified exit, its loop-erasure probability equals its ordinary step weight times

$$
 F_{D_0}(S)=\det G_{D_0}[S,S],
$$

where $S$ consists of its internal-domain vertices, including the start. Indeed summing erased loops at successive vertices gives successive diagonal Green functions with preceding sites removed, whose product equals this determinant by the Schur complement. See [Lawler, Schramm and Werner](https://arxiv.org/abs/math/0112234) for loop erasure and the spanning tree connection and [Lawler and Limic, Chapter 9](https://www.math.uchicago.edu/~lawler/srwbook.pdf) for path measures.

We use a bound for deleting an obstacle $A$ in $B(a)$ when $S$ lies beyond $b>a$. For $b/a\ge 8/7$,

$$
           1\le F_{D_0}(S)/F_{D_0\setminus A}(S)\le 2^{10^{15}}. \tag{5}
$$

Indeed the ratio is $\det(I-M)^{-1}$ for the substochastic transition on $A$ obtained by hitting $S$ then returning to $A$, with killing at exit. By strong Markov the hitting matrices are $G[A,S]G[S,S]^{-1}$ and $G[S,A]G[A,A]^{-1}$. Apply the block determinant identity. Row sums of $M$ are at most $0.90$ by §2. In the applications $D_0$ contains $B(b)$, which we require here. Each column as a function of the start extends harmonically to $B(b)$. On $B(a)$ its maximum is at most $100^4$ times its value at zero. Indeed, move from zero toward the target by radial steps of at most $0.48(b-|x|)$ from position $x$, shortening the last step to reach the target. Use balls of radius $0.99(b-|x|)$ in §2. Four steps suffice since $1-0.52^4>7/8$, with slack for lattice rounding. Thus $\operatorname{tr}(M^j)\le100^4(0.9)^j$ for $j\ge1$, by applying the same column domination after multiplication. Summing $\operatorname{tr}(M^j)/j$ bounds the logarithm by $100^4\log 10$, proving (5). For deleting the exterior of a ball, interchange $S,A$ in the determinant ratio, which is symmetric by the block identity.

In particular the distributions of first-exit prefixes at $a$ for loop erasure stopped at $b$ or at infinity are within factors $2^{10^{16}}$ when $b/a\ge8/7$. For a prescribed prefix the weight is its step weight, times $F$ on the vertices **before** the tip, times the probability from the tip of escaping to the terminal boundary without hitting those vertices. This follows by the same summation or the domain Markov property. The latter factor for the larger domain is between $1/10$ and $1$ times the smaller-domain factor by the return bound. For the former use (5) and pass to the transient limit. The comparisons also hold between two finite outer radii at least $8a/7$ by the same proof.

### Suffix comparison

Work with $D_0=B(R)$, and fix $r,h$ with $h=8r$, $R\ge 100h$. Given a first-exit prefix at $r$ with tip $x$, denote its sites before $x$ by $A$. The rest of the loop erasure has the law from $x$ with killing on $A$, conditioned to exit at the outer boundary. For a suffix $\eta$ from the last vertex $z$ in $B(h)$ to the exit let $S$ be its vertices after $z$ excluding the exit. The conditional mass is

$$
 \frac{q(\eta)F_{D_0\setminus A}(S)
          G_{D_0\setminus(A\cup S)}(x,z)}
      {P_x(T_A>\tau_{D_0})}.                              \tag{6}
$$

Here $q$ is ordinary step weight. To verify this, factor the determinant of each full simple path by first removing $S$. Summing its remaining prefix through $z$ gives the Green function: ordinary walks ending at $z$ have arbitrary earlier visits there, and the loop factor includes $z$. In particular, **restricting the raw walk bridge in this Green function to a corridor gives a lower bound for requiring its erasure to lie there**. The fresh suffix law from zero has (6) with $x=0,A=\varnothing$. For the ordinary walk use the same formulas omitting $F$, with $A=S=\varnothing$ in the Green function and denominator one, because earlier visits to the future path are allowed.

For either path, any suffix has conditional mass at most $10^5$ times its fresh mass. Stop the Green function from $x$ at first exit from $B(2r)$. The probability of reaching that sphere before $A$ is at most three times the denominator by §2. From there drop $A$ and compare the remaining Green function to its value at zero by harmonic comparison in $B(6r)$. The determinant factor can only decrease. These bounds hold also for $h\ge8r$ and $R\ge2h$, with the same proof.

We will also need a reverse comparison with spatial restrictions. Call the pair of prefixes at $r$ good if they avoid each other after the start (the ordinary walk may not revisit the start), and above radius $0.94r$ the first coordinate of the erased path is at least $0.5r$, that of the walk at most $-0.5r$. Assign the signs $+$ to the erased path and $-$ to the walk, so a positive signed coordinate means the prescribed side.

Suppose that two disjoint suffixes at $h=8r$ each have signed first coordinate greater than $0.8$ times the radius on the part of radius at most $12r$. For given good prefixes, the conditional mass of this pair **including disjoint connections** is at least $2^{-10^{40}}$ times the product of their fresh suffix probabilities. Require each connector to stay at radii in $(0.95r,9r)$ on its assigned side with signed coordinate greater than $0.3r$. This keeps it off the opposite prefix, connector and suffix. For the erased path the obstacle $A$ must also be avoided, and its own future $S$ is removed as in (6).

Here are details to account for possible boundary irregularities of $A$ and $S$. Put $a=10^{-4}r$. Let $p_x,p_z$ be the probabilities of getting out of the $a$-balls at $x,z$ before hitting the respective forbidden sets $A,S$ (one for empty sets). The denominator of (6) is at most $p_x$, and the fresh Green function to $z$ is at most $10p_z/r$ by reversal and first exit. In the restricted Green function start segments from each end up to these small exits. By §2, with factors at least $1/100$ each relative to $p_x,p_z$, these emerge at radius greater than $r+a/200$ and less than $8r-a/200$, respectively. At $x$ use the outward supporting plane and at $z$ the inward direction. In the ordinary walk case use the same directional events with no obstacle. Connect these exit points by going radially to radius $4r$, then by shorter arcs through the assigned axis on that sphere. This route has length less than $100r$, and clearance more than $10^{-16}r$ from obstacles and the corridor boundary. Indeed the signed direction cosine at the smaller end exceeds $0.49$, and at the larger end exceeds $0.79$. The two short starting pieces already obey the corridor restrictions. The middle Green function is at least $2^{-10^{30}}/r$ by §2. Multiplying counts only distinct walks since the initial and reversed final pieces are cut at their first small exits in disjoint balls. In (6) the factors $p_x,p_z$ therefore cancel in the lower comparison. Applying (5) to the determinant loss and multiplying the two comparisons gives the asserted factor.

We record two related consequences for fresh suffixes.

* Given a suffix at $h$, one can require the preceding path from zero to stay in $B(2h)$ at conditional cost at most $2^{10^{35}}$ in reciprocal probability. Apply just the $z$ part of the preceding comparison with $a=10^{-4}h$, joining its inward exit radially to zero. For the ordinary walk the same argument omits the obstacle.
* Given disjoint suffixes at $H=128r$, suppose each initial site has distance at least $\kappa H$ from the opposite suffix, for a fixed $0<\kappa<1/10$. At probability cost bounded by a constant depending only on $\kappa$ the two preceding paths from zero can be chosen so that their full traces do not meet at radii at least $2r$, and in $[2r,14r]$ both have signed direction cosine greater than $0.9$. They stay inside $B(2H)$ before their initial suffix sites. Indeed take disjoint small balls at the tips of radii $\kappa H/1000$ and use the inward exits as above. Connect the exits to their respective axes inside the sphere, by disjoint tubes outside $15r$, then follow the axes inward. No order condition on the two tips is needed in three dimensions. More explicitly, make short inward radial moves, stay away from the other tip ball, and join the resulting endpoints to the two axis points at radius $16r$ by polygonal arcs in the open intervening annulus. The radial moves can end at radius $(1-\kappa/10)H$. Perturb the interiors of the polygonal arcs to avoid each other and the two radial segments, which is possible by general position in dimension three. Small initial pieces at the tips have no contact with the opposite suffix. The rest stays strictly inside the sphere. For any fixed configuration of normalized tips and allowed small exits, one has positive clearance along the middle pieces and all the strict geometric conditions persist on a neighborhood, moving endpoints by short segments. Compactness over normalized tips separated by at least $\kappa$ and exit directions with inward projection at least $1/200$ gives a uniform positive clearance and finite length bound. Unit overshoots are absorbed by these margins for large $r$. Apply §2 and the cancellation of $p_z$ for each bridge. No bound for this last constant is needed in the formula.

## 6. The two tests

Take $s=2^k$, $k\ge 20$, and $R=sr$. All trace sets in the tests are scaled to the closed unit ball. Use $\varepsilon=s^{-2}$ and $d=s^{-8}$ in (1), and let $\rho$ be its specified radius. With $W$ independent of $K$ and $W'$ its part through first exit from radius $1/3$, put

$$
 M(K,W)=\min_{20/s\le|u|\le 2}
       \max\{\operatorname{dist}(u,K),\operatorname{dist}(u,W)\},
 \qquad U_s=100s^{-2}+\mathbb E\min(1,10 M(K,W')/\rho).       \tag{7}
$$

Define $L_s$ as the probability of these open conditions on the pair $K,W$ to radius one.

* No common point has radius at least $3/s$.
* At radii in $[3/s,12/s]$ the signed direction cosine of each trace is strictly greater than $0.8$.
* At radii at least $0.80$ the signed coordinate is strictly greater than $0.55$.

The signs are those of §5. By §4, $U_s$ can be enclosed from both sides and $L_s$ from below. For the latter increase the cutoffs on the positive margins for the stated conditions, including equality in the forbidden sets.

We first prove

$$
                       U_s\lesssim s^{-\alpha}.            \tag{8}
$$

We give details of an extension argument, since the Brownian test ends strictly inside the domain.

**Outward continuation.** From a first-exit tip at radius $a$ of loop erasure in $B(b)$, $b\ge 4a/3$, condition on any prefix. With probability at least $2^{-10^{35}}$ the rest stays outside radius $0.9a$. Use its generating walk conditioned to avoid the prefix before the tip. By §2 exiting the $10^{-4}a$-ball at the tip in the outward directions costs at most a factor $100$ relative to the probability of escaping that ball without meeting this obstacle, which dominates the conditioning denominator. From such an exit, follow the outward radius to $5a/4$ within clearance $10^{-8}a$ (using the ball chain of §2), then never return to $B(a)$, with chance at least $1/10$. This also forces the erasure of this continuation to stay outside $0.9a$.

Let $f(h,R)$ be the probability that $K_R$ and $W_{R/3}$ have no intersection at radius at least $h$. We show $f(h,R)\lesssim(h/R)^\alpha$ for dyadic $h,R$, $R\ge 64h$, in the limsup with ratio fixed. Write $a=R/16$. A necessary condition is avoidance outside $h$ by the two prefixes stopped at $a$. Its probability is at most $C f(h,a)$. Indeed keep the erased prefix only up to $a/2$ and the ordinary walk through $a/3$. Change the erased prefix law to that for $K_a$ by §5. By outward continuation the remainder can be forced to stay beyond $a/3+1$.

Given both original prefixes to $a$, reveal the ordinary walk to its first exit point $v$ at radius $R/3$. The erased continuation is generated independently by a walk from its tip conditioned on avoiding the past. Up to radius $2a$ this generating walk cannot reach the outward radial segment from $v$ to radius $2R$. Beyond $2a$ its law is dominated by three times the unconditioned law from its random exit point, by the return estimate. For each $p>0$ a sufficiently thin tube of radius $\gamma R$ about this segment therefore meets the erased path with conditional probability at most $p$, uniformly for large $R$. Indeed Brownian motion from radius $1/8$ almost surely misses any fixed such segment after scaling, by projection onto the plane perpendicular to its line. Its trace until exiting the unit ball is compact. The invariance principle and subsequences of starting points and directions give uniformity. On the complement the ordinary walk can continue inside the tube to exit with chance at least $q_p>0$, uniformly by §2. A successful continuation of an avoiding pair avoids the erased suffix at $2h$. Hence

$$
 f(h,R)\le q_p^{-1} E(2h,R)+p C f(h,R/16).
$$

The exceptional probability was charged only on the necessary prefix event. Choose $pC<1/32$ and iterate until the ratio is bounded. The geometric sum proves the bound since $\alpha<1$. All steps involve only finitely many ratios for fixed $R/h$.

The bounded continuous expectation in (7) is the limit of its lattice analogues. It is at most the limsup of $f(32r,R)$ since any common vertex at radius at least $32r$ makes the margin zero. This proves (8).

Conversely the limsup of the probability that $K_R,W_{R/2}$ have no common vertex at radii at least $16r$ is bounded by $U_s$. Indeed, if the lattice margin tested with $W_{R/3}$ is less than $\rho/10$, the walk comes within $\rho$ of the erased path in scaled units at radius at least $19/s$. Take the first such approach before or at exit at $1/3$. By (1) and the strong Markov property a miss through radius $1/2$ outside $16/s$ costs at most $2\varepsilon$ in probability, since the walk must leave the local ball before then. This proves the limsup bound.

### Explicit comparison with the exponent

We claim

$$
       \frac{-\log(C U_s)}{\log(3s/4)}\ \le\ \alpha\
            \le\ \frac{-\log(L_s/C)}{\log(7s/8)}.          \tag{9}
$$

A zero lower-event probability initially gives a vacuous right bound.

For the first inequality change the erased prefix in $E^\infty_{3R/4}$ to the prefix in $K_R$, at cost at most $2^{10^{16}}$. Shorten the ordinary walk to $R/2$. By outward continuation require the rest of the erased path to stay outside $0.9(3R/4)$ at cost at most $2^{10^{35}}$. The resulting full $K_R$ must avoid the ordinary walk after the start. Condition on their prefixes through $r$, whose necessary avoidance has probability at most $2^{10^{16}}E_r^\infty$ by §5. Given any such prefixes, the erased suffix at $8r$ has conditional mass bounded by $10^5$ times its fresh mass. For fixed suffix, avoidance by the ordinary walk from its prefix tip through $R/2$ has probability at most $100$ times that from zero by harmonic comparison. The suffix stays outside $B(8r-1)$. Thus we need only fresh ordinary walk avoidance of this fresh suffix. By §5 the erased path preceding the suffix can be restricted to $B(16r)$ at cost at most $2^{10^{35}}$, giving no common vertex outside that ball. The preceding limsup bound gives for sufficiently large $r$

$$
                      E^\infty_{3sr/4}\le C U_s E^\infty_r.
$$

The fixed factor $C$ absorbs all displayed factors and a factor two for passage from the limsup since $U_s>0$. Iterate with $r$ multiplied by $3s/4$ each time. The power estimate for $E^\infty$ holds at arbitrary radii by monotonicity and dyadic rounding. Taking roots gives the first inequality in (9).

For the other inequality let $G_t^*$ be the probability of good prefixes at $t$ in the infinite experiment. In fresh finite paths to $R$ the lattice conditions defining $L_s$ have liminf probability at least $L_s$ by joint convergence and openness, using the same exclusions in a slightly larger ambient ball. These conditions imply disjoint suffixes at $8r$, in the required caps up to $12r$. Given any good pair at $r$ in the finite experiment, the reverse comparison of §5 transfers these suffixes with their connections at cost at most $2^{10^{40}}$. The resulting paths are disjoint after the start, and good at $7R/8$: the outer requirements apply since $0.94(7/8)>0.80$ and $0.55> (7/8)/2$. The new connectors never reach this outer region. Change the prefix law at $r$ and the joint event through $7R/8$ between finite and infinite by §5. Thus for all sufficiently large $r$

$$
                     G_{7sr/8}^*\ge (L_s/C)G_r^* .
$$

The inequality is trivial for $L_s=0$ and otherwise uses a factor two for the liminf. A good starting event has positive probability at a large dyadic radius by separation, or by prescribing opposite straight prefixes and using transience. Iterate as before and use $G_t^*\le E_t^\infty$ to obtain (9).

## 7. Why the lower test has the right rate

We show $L_s\gtrsim s^{-\alpha}$ for all sufficiently large dyadic $s$. Only existence of positive comparison constants matters in this section. First work with dyadic $r$ tending to infinity and $H=128r$. Write $T(h,R)$ for the probability that the two fresh suffixes at $h$ are disjoint. For dyadic $h\le R/8$,

$$
                   T(h,R)\lesssim(h/R)^\alpha.              \tag{10}
$$

Indeed, given the ordinary suffix, one may require its earlier path to lie in $B(2h)$ at a bounded cost by §5. The entire ordinary path then misses the erased suffix at $4h$, so use $E(4h,R)$. For larger $h$ a trivial bound suffices.

There is probability at least $c_0 s^{-\alpha}$ of disjoint fresh suffixes at $H$ satisfying the outer caps in Shiraishi's separation event, on the suffix portions alone. To see this take the global separated avoidance event at $R$, of probability at least $c E_R$. Its two prefixes at $r$ must avoid, of probability at most a constant times $E_r^\infty$. Given any such prefixes their suffixes at $H$ are dominated by a constant times the two fresh suffix laws by (6). Dividing proves the claim.

We can further require the two initial sites of these suffixes to be at distance at least $\kappa H$ from the opposite suffix, for some $\kappa>0$ independent of $s$, keeping at least half this lower bound. The following argument keeps track of relative probabilities.

For a dyadic $u\ge JH$, consider the possibility that one path returns to $B(2H)$ after first reaching $u$ but before first reaching $2u$ or ending, whichever comes first. Here $J$ is a large fixed dyadic integer. This prefix event has probability $O(H/u)$ by the free hitting bound, since erasure is a subsequence of the generating walk. If $u<R/32$, condition on both prefixes to $2u$. Disjointness of the suffixes at $H$ implies disjointness at $16u$, whose conditional probability is at most a constant times $(u/R)^\alpha$ by (6) and (10). The same bound holds trivially for $u\ge R/32$. Consequently the probability of any such return together with disjointness is at most

$$
       C_1\sum_{JH\le u\le R,\ u\ {\rm dyadic}}
                     (H/u)(u/R)^\alpha
             \le C_2 J^{\alpha-1} s^{-\alpha}.
$$

Any return after reaching $JH$ is counted by choosing the highest dyadic radius reached before the return. Choose $J$ so that this costs less than $c_0 s^{-\alpha}/4$.

Off these returns, for $s$ sufficiently large, a close approach of either initial site to the opposite suffix within $\kappa H$ is already visible in the prefixes up to $JH$. In fact the last visits to $B(H)$ are determined by those prefixes, and the later portions cannot approach within $\kappa H$. In the unconditioned prefix pair, either such last site for the truncated prefix is independent of the opposite prefix and has radius at least $H-1$. The hitting bound for an ordinary walk, also bounding the erased path, gives probability $O(\kappa)$ of an approach. Condition on the two prefixes and use disjointness at $8JH$ as above. The joint cost is at most $C_J\kappa s^{-\alpha}$. Choose $\kappa$ sufficiently small. These choices are used only for a lower bound, with the limit in $r$ always taken at fixed $s,J,\kappa$.

Now use the last consequence of §5 to replace the preceding pieces by two connections from zero. We obtain, with probability at least $c_1 s^{-\alpha}$, no lattice intersection at radii at least $2r$, the strict inner caps with cosine greater than $0.9$ throughout $[2r,14r]$, and the outer caps of separation above $3R/4$. The last conclusion uses $2H<3R/4$.

We explain why a positive fraction passes to the **open** lower event. For fixed $s$ choose $\varepsilon$ in (1) so that $2\varepsilon<c_1s^{-\alpha}/2$, and take $d<1/(100s)$. A first approach by the ordinary walk within $\rho$ of the erased path at scaled radii in $[5/(2s),0.85]$ must be followed by a displacement of $d$ before exit. On the stated no-intersection event this local test misses, so its probability is at most $2\varepsilon$. At higher radii a near approach is excluded by the opposite outer caps. Thus with probability at least $c_1s^{-\alpha}/2$ there is a fixed positive separation margin on the annulus of radii at least $3/s$. For example the simultaneous-membership margin of §4 is at least $\rho/4$ there. There are also uniform positive margins in the two cap tests by the strictly wider radial bands and stronger coordinate bounds. These closed lower bounds on margins pass to the limit by the closed-set inequality. This proves the claim.

## 8. Rational coefficients

For each $j\ge1$ perform successive finite rounds $m\ge20$ for $20\le k\le m$. In the tests (7) choose first dyadic parameters in increasing denominator order satisfying the prescribed strict inequalities, using rational upper bounds or interval refinement with dovetailing. Use the constructions of §4 to obtain an upper bound $u$ for $U_s$ within $2^{-m}$ and a nonnegative lower bound $l$ for $L_s$ within $2^{-m}$ of the expectation of its cutoff $\min(1,m\,\text{margin})$, taking the minimum of all three condition margins. These finite bounds use the first enclosures of the indicated accuracy under a fixed ordering. Ignore $l=0$. Form the interval

$$
 \left[2+\frac{\log(l/C)}{\log(7s/8)},
       \quad 2+\frac{\log(Cu)}{\log(3s/4)}\right]
$$

rounded outwards to rationals within $2^{-m}$ per endpoint. Define $b_j$ to be the midpoint for the first pair $(m,k)$ in this order with width less than $2^{1-j}$.

Every interval contains $\beta$ by (9). With exact probabilities the widths tend to zero by (8) and §7, since the two logarithmic denominators are $\log s+O(1)$ and the constants contribute only $O(1/\log s)$. For each fixed $k$ the rational tests converge to those endpoints by §4 and monotone convergence. This proves termination, the claimed error and absolute convergence. The choices of comparison constants used only to prove termination are absent from the coefficients. The construction makes no claim to produce short expressions for their rational values.
