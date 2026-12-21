# Sparse copies in hosts defined by nonlinear phase tests

An open phase test on $(0,1)$ removes
$$
 H=\{y: \Phi(y)\bmod1\in J\},
$$
where $J$ is an open circular arc and $\Phi$ has a nonzero rational derivative. More precisely, for two nonzero real polynomials $P,Q$ of degree at most $d$ and $\lambda>0$ write
$$
   \Phi'(y)=\lambda P(y)/Q(y),\qquad
   \|P\|_{\infty,[0,1]}=\|Q\|_{\infty,[0,1]}=1 .
   \tag{1}
$$
Use the phase off the real zeros of $Q$, allowing a separate integration constant on each component. Thus $H$ excludes the possible poles, and is open. Fix $d\ge1$.

**Theorem.** Every positive null sequence with distinct terms has a subsequence $(a_i)$ with the following property, simultaneously for every positive-length host
$$
 E=[0,1]\setminus\bigcup_j H_j,\qquad
 \sum_j\big[\chi(|J_j|)+\chi(|H_j|)\big]<\infty,
 \qquad \chi(u)=u\log(e/u),\quad \chi(0)=0.
 \tag{2}
$$
Here all tests have the form (1), with no upper bound or spacing condition on the $\lambda_j$. For every $\eta>0$ the set
$$
 \{(x,t):0<t<\eta,\ x\in E,\ x+t a_i\in E\text{ for all }i\}
$$
has Hausdorff dimension two. One may require infinite Hausdorff $g$-measure as well, for any gauge with $g(r)/r^2\to\infty$ prescribed before taking the subsequence.

In particular this handles arbitrary families of holes logarithmically periodic about unrelated centers, with phases
$$
 \Phi_j(y)=u_j\log|y-c_j|,\qquad
 |u_j|\ge\max(|c_j|,|1-c_j|).
$$
In this example only $\sum_j\chi(|J_j|)<\infty$ is needed. Indeed the pushforward of length modulo one has bounded density, by the monotonicity of the derivative on each side and its absolute lower bound one. On a monotonicity interval, substitute the phase variable and sum the inverse derivative over integer shifts of each residue. The sum of the resulting monotone nonnegative weights is at most their integral plus their supremum. Each of these two quantities is at most one. These deletions can have infinitely many components even in a single test.

The theorem uses the weighted torus result and selection lemma of [Periodic hosts](PeriodicHosts.md), with the same dependence there on [the weighted finite-field proof](WeightedPeriodicTests.md). The new issue is that the high-frequency relations are between functions, and the projection of length by a test can become singular at critical points. We treat both effects and allow poles inside the host interval. This is an embedding theorem on the class (2), with no assertion that all positive-length hosts lie in that class.

## 1. Elementary estimates on phases

Constants below may depend on $d$. The following estimates hold uniformly over all normalized polynomials in (1).

* For $0<u\le1$ the length of $\{|P|\le u\}$ is at most $C_d u^{1/d}$. Indeed if that set has positive length $w$, one can choose $d+1$ points in it with mutual distances at least $w/(3d)$ by successive removal of intervals. Lagrange interpolation gives $1\le C_d u w^{-d}$.
* If $\lambda\ge1$, then for every measurable $B$ on the circle
$$
 |\{y\in(0,1):\Phi(y)\bmod1\in B\}|
        \le C_d |B|^{1/(d+1)} . \tag{3}
$$
Indeed remove $|P|\le u$. Elsewhere the derivative has magnitude at least $u$ and one can partition the remainder into boundedly many intervals where the derivative has constant sign and is monotone. Split at poles, endpoints and zeros of $P'Q-PQ'$ when that polynomial is nonzero. The same substitution argument as for logarithms bounds the preimage by $C_d|B|/u$ on this remainder. Optimize $u=|B|^{d/(d+1)}$ and use a limit at zero.
* For every fixed $L$, the family of physical deletions $H$ with $0<\lambda\le L$ is precompact in $L^1(0,1)$, in the metric of symmetric difference. Remove $|Q|\le u$ at cost $O_d(u^{1/d})$. The phase is now monotone on boundedly many pieces with derivative at most $L/u$ in magnitude. Each arc preimage there is a union of boundedly many intervals, with bound depending on $L,u,d$. Such unions are precompact by taking convergent subsequences of endpoints. Taking $u$ arbitrarily small gives the assertion.

## 2. The parameter selection with nonlinear phases

We recall the precise ingredients from [Periodic hosts](PeriodicHosts.md). Use $q=1/100$ and
$$
 h(p)=p(1+\tfrac12\log_2(1/(3p)))\quad(0<p\le1/3),\qquad h(0)=0.
$$
In this range $p\le h(p)\le\chi(p)$. Take any family $\mathcal B$ of circle sets compact in symmetric difference, including the empty set and all arcs. Include its translates, still a compact family. The two types of tests on $y\in(0,1)$ used during selection are

1. phases (1) with $\lambda\ge1$ and forbidden arcs,
2. affine phases $\lambda y$, $\lambda\ge1$, with forbidden sets in $\mathcal B$.

Each test is charged
$$
                  \chi(p)+\chi(\delta),
$$
where $p$ is the forbidden circle length and $\delta$ the length of its preimage in $(0,1)$. All groups in this selection have cost at most $q$. Work on the rectangle $D=[1/4,1/2]\times[1,2]$, with $y=x+a t$ and $0\le a<1/8$. A group assigned to a single slope may have countably many tests.

**Selection claim.** Given provisional distinct positive slopes $b_j<1/8$ tending to zero and numbers $M_j\ge1$ tending to infinity, there is a subsequence of pairs such that arbitrary open tests in the indicated classes at the selected slopes, with $\lambda\ge M_j$, and one additional group at slope zero with $\lambda\ge1$, have a simultaneous passing set on $D$ of dimension two and infinite prescribed gauge measure. Openness here means the physical forbidden set in the observation variable is open.

We detail the modifications to Section 3 of [Periodic hosts](PeriodicHosts.md). Its torus property $\mathcal P(A)$ for a finite slope list $A$ starts true for $A=\{0\}$ and is preserved when adjoining any real slope except finitely many. At any finite total $h$-cost $M$ it supplies a positive lower bound $\beta(A,M)$ for passing Haar probability on each translated torus in the following situation.

* The coordinate characters $v_i$ are nonzero. Their tests use circle sets in $\mathcal B$, and the total $h$-cost in each group is at most $q$.
* There are distinguished groups at the slopes of $A$. On the real character space there exist linear functionals $U,W$ with $U(v_i)\ne0$ and $W(v_i)=a U(v_i)$ when $v_i$ is distinguished at $a$.
* We use at most one additional group. Its characters $v$ satisfy $(v,0)\notin R$, where $R$ is the span of $(-a v_i,v_i)$ over the distinguished characters and their assigned slopes.

The last condition suffices by taking $(v,0)$ as the extra representative in that property.

For a finite prefix of slopes including zero, require a bounded probability density on $D$ carried almost everywhere by the passing region and satisfying
$$
 \mathcal J(\nu)=\sup_{z,\ 0<r\le1}\frac{\nu(\overline B(z,r))}{g_*(r)}<C,
$$
with the auxiliary continuous gauge $g_*$ from Section 3 of that note. Recall that $g_*(r)/r^2\to\infty$, $g_*(r)/g(r)\to0$ and $g_*(r)=O_s(r^s)$ for each $0<s<2$. This functional is continuous under weak convergence with uniformly bounded densities by the small radius estimate and uniform convergence of ball masses on compact ranges of positive radii. During this induction allow measurable tests as well. At slope zero the area removed is at most $\sum\delta\le q$ out of $1/4$. Thus one common $C$ suffices initially.

Suppose an earlier list $A$ has this property and $\mathcal P(A)$. If the density property fails along infinitely many candidate next slopes, take failing examples. Within each group sort the tests by decreasing $\max(p,\delta)$, padding by empty tests. For any fixed number of groups the total of $p+\delta$ in the tails tends to zero uniformly by the cost bound and $u/\chi(u)\to0$. The area removed by any test is at most $\delta$ by integrating in $x$.

Take a subsequence on which each position has fixed type, convergent forbidden set in measure, and frequency either converging finitely or diverging in magnitude. For bounded-frequency positions the limits give actual allowed tests at the old slopes. In the affine case this uses $L^1$ approximation of the forbidden set by continuous functions and the uniform bound on preimages for $\lambda\ge1$. For type 1 take coefficient limits $P,Q$ of the normalized polynomials, again both of norm one. On each component away from limiting denominator zeros take a convergent subsequence of phase values modulo one at one interior point. Derivatives converge locally uniformly there. Thus phases converge locally uniformly modulo one on those components. Boundary values of the limiting arc have preimages of measure zero because the phase is strictly monotone on finitely many pieces. This proves convergence in measure of the physical tests and convergence of their costs. Empty padding can be represented as empty affine tests. The limiting bounded-frequency positions respect the costs by finite partial sums. By induction they admit a passing bounded density $f$ with $\mathcal J<C$. The corresponding positions of the examples remove $o(1)$ mass from $f$, first for finite lists and then using the uniform tail bound.

### Diverging tests

Let $G_l$ be the passing indicator at all the diverging positions of example $l$. Take a subsequence converging weak-* to $w$ in $L^\infty(D)$. We show that
$$
                     w\ge\beta(A,(|A|+1)q)>0
                     \quad\text{almost everywhere}. \tag{4}
$$
By the uniform tail bound it suffices to prove the asserted lower limit against each fixed bounded nonnegative test function for any fixed finite truncation, with the same lower bound for all truncations.

Write the phases in this truncation as $\Psi_{i,l}(x,t)=\Phi_{i,l}(x+a_{i,l}t)$, with the affine type using $P=Q=1$. The gradients are
$$
 \nabla\Psi_{i,l}=\lambda_{i,l}
 \frac{P_{i,l}(x+a_{i,l}t)}{Q_{i,l}(x+a_{i,l}t)}(1,a_{i,l}).
$$

Pass to coefficient limits and slope limits. In any integer linear combination of the gradients, use the product of all denominators as a common denominator. It has bounded degree and a nonzero limiting polynomial, since every factor retains a nonzero limiting polynomial. By diagonal extraction for each integer combination and each of its two numerator polynomials, the coefficient vectors are bounded or their norms tend to infinity with converging normalized vectors. Let $\Lambda$ be the lattice of combinations with both numerators bounded. It is saturated, and excludes each individual coordinate character because $\lambda_{i,l}\to\infty$ and the factor multiplying it in its numerator has a nonzero limit.

For every integer vector $c$ outside this lattice,
$$
             \exp(2\pi i\textstyle\sum_i c_i\Psi_{i,l})
                     \longrightarrow 0\quad\text{weak-* on }D. \tag{5}
$$
To see this, choose the derivative with a diverging numerator. Off the zero sets of its limiting normalized numerator and the limiting denominator, this derivative tends to infinity in absolute value uniformly on compact subsets. On each closed subrectangle away from these zero sets the integral tends to zero by slicing in the chosen direction. Each slice splits into a bounded number of intervals with monotone derivative by bounded rational degree, including the possibility of a constant derivative. On each interval the exponential integral is bounded by a constant times the reciprocal of the least absolute derivative by integration by parts. No pole occurs on the subrectangle for large $l$. The omitted polynomial zero sets have area zero. Approximation in $L^1$ by steps on the remaining rectangles proves (5), with arbitrary phase values assigned on the null pole sets.

Let $H$ be the annihilator torus of $\Lambda$ and let $v_i$ be the restricted coordinate characters. Fix a point of $D$ where no limiting individual numerator or denominator vanishes. Evaluate the two columns of derivatives there. For a basis of relations of $\Lambda$, each paired linear combination is bounded. Orthogonal projection of the columns onto the common kernel of these relations changes them by bounded amounts. The resulting two columns define functionals on the real character space of $H$.

Project the pair of functionals further onto the fixed equations $W(v_i)=a U(v_i)$ for the earlier groups at slope $a$. This again changes them by a bounded amount since the original derivatives obey those equations exactly. Here both projections use the bounded inverse of a fixed linear map restricted to the orthogonal complement of its kernel. Each first-column entry still diverges in magnitude. At a sufficiently late index this proves all the distinguished requirements above and also $(v,0)\notin R$ for every extra character, by evaluating with the resulting functional pair.

The limiting circle tests have total $h$-cost at most $(|A|+1)q$ and at most $q$ per group by the original $\chi$ bounds. Consequently their passing indicator has average at least $\beta(A,(|A|+1)q)$ on every coset of $H$. By (5), replacing a continuous function on the phase torus by its $H$-average changes its pullbacks by a weak-* null sequence. This holds first for characters then by uniform approximation. Approximate each limiting indicator by continuous functions between zero and one in $L^1$ on the circle. This costs uniformly little in the coset averages by Haar coordinate marginals. For the pullbacks, (3) gives the corresponding estimate for simple indicators and then for errors in $[0,1]$ by splitting at a small threshold. The varying circle sets can therefore be replaced by their limits as well. This proves (4).

With $F_l$ the indicator of passing the bounded-frequency positions, the densities $fF_lG_l/w$ are uniformly bounded and converge weakly as measures to $f\,dx\,dt$. Indeed one may omit $F_l$ with vanishing cost under $f$, and apply weak-* convergence to the fixed bounded factor $f/w$. Normalization now preserves the strict $\mathcal J$ bound eventually, contradicting failure. Thus all sufficiently late candidates work. At each step retain $\mathcal P$ by avoiding the finitely many exceptions. For any assignment of open tests a weak limit over finite prefixes then passes every test almost surely by openness of its failure region. The ball bound with $g_*$ gives the asserted dimension and gauge conclusion, proving the selection claim.

## 3. Applying one deletion family at every row

First suppose the sum in (2) is less than $\kappa_d$, to be chosen sufficiently small. Use provisional slopes $0<b_i\le2^{-i^4}$ from the given sequence, starting with a sufficiently large integer $i$, and supplied thresholds $M_i=i$. Put $\alpha=1/(2d+4)$. All observation points lie in $(0,1)$ on $D$.

When $\lambda_j\ge i$ use the actual phase test at slope $b_i$. This costs at most $\kappa_d$ per group. For lower frequencies we have to control possible poles and very narrow holes. The relevant size for the next split is
$$
 m_j=\begin{cases}
           |J_j| &\lambda_j\ge1,\\
           |H_j| &\lambda_j<1.
         \end{cases}
$$
For the second case alone the following modification is needed. A small physical displacement across the infinitely many components of $H_j$ could invalidate a direct arc enlargement. We instead use the uniform bound on the volume of a neighborhood of its boundary stated next.

If $\lambda_j<1$ and $0<r<1$, the open $r$-neighborhood of $H_j$ inside $(0,1)$ has length at most
$$
                    |H_j|+C_d r^{1/(d+1)}.
$$
Indeed remove $|Q_j|\le u$ at cost $O_d(u^{1/d})$. This set is a union of boundedly many intervals. On the rest the test has at most $O_d(1+1/u)$ interval components by the argument of Section 1. Use $u=r^{d/(d+1)}$. The family of these neighborhoods, over all $r$, is precompact in measure. For small $r$ use the estimate and the precompactness of the original sets. For $r$ bounded below use a uniform bound on the number of components in the neighborhoods.

For every $j$ always impose a base test at slope zero. When $\lambda_j<1$, use $H_j$ as a circle set at frequency one. If some provisional rows have $m_j\ge b_i^\alpha$, enlarge $H_j$ to its open neighborhood of radius $3\sup b_i$ over these rows. The radius is at most $3m_j^{1/\alpha}$, so the total base cost for this test is $O_d(\chi(m_j))$. Avoidance of this neighborhood takes care of all such rows since $t\le2$.

For $\lambda_j\ge1$ the base test uses the original phase and an arc extended at each end by $m_j^{d+1}$. By (3) its added physical length is $O_d(m_j)$. At the base also exclude $|Q_j|<2m_j^d$ using a test at frequency one. Its length is $O_d(m_j)$ by the polynomial sublevel estimate, and it is a union of boundedly many intervals. Thus these base tests together cost at most $C_d[\chi(m_j)+\chi(|H_j|)]$ for small enough $\kappa_d$, by monotonicity and subadditivity of $\chi$ on its domain. Zero-width arcs are omitted.

These tests cover every row with $1\le\lambda_j<i$ and $m_j\ge b_i^\alpha$. Indeed $Q_j$ has derivative bounded by a constant depending only on $d$, by finite-dimensional norm equivalence. At an allowed base $x$ it therefore has magnitude at least $m_j^d$ all along $[x,x+t b_i]$ for $i$ sufficiently large, since $b_i=o(b_i^{\alpha d})$. The change of phase is at most
$$
                  2i b_i m_j^{-d}\le m_j^{d+1},
$$
by the choice of $\alpha$. Hence no violation at that row is possible.

The remaining low-frequency tests at row $i$ have $\lambda_j<i$ and $m_j<b_i^\alpha$. Take the union $U_i$ of their physical holes. Each of those holes has length at most $C_d b_i^{\alpha/(d+1)}$ by (3) or the definition of $m_j$. Thus
$$
 |U_i|\le C_d\kappa_d/\log(1/b_i)
$$
for large $i$, by the entropy bound on the physical lengths. Forbid the open set $B_i=\{iy\bmod1:y\in U_i\}$ by a single test at frequency $i$. It has length at most $i|U_i|$ and physical cost in length exactly $|B_i|$ on $(0,1)$ since $i$ is integer. Its total charge tends uniformly to zero.

For each fixed $i$ the family of possible $U_i$ is precompact in measure. Dropping all physical holes of length below $\delta$ costs at most $\kappa_d/\log(e/\delta)$ in length. The remaining list has bounded size, and its entries are precompact by Section 1 with $L=i$. The map taking images by multiplication by $i$ increases symmetric differences by at most a factor $i$. Hence the $B_i$ form a precompact family at each fixed $i$ and also jointly, by their uniformly vanishing lengths at large $i$. Together with the precompact base sets already described, all arcs and their translates, they lie in one compact family $\mathcal B$ independent of the individual deletion assignment.

Choose $\kappa_d>0$ small enough for the total base cost and the row costs to stay below $q$, taking the provisional starting index sufficiently large. Apply Section 2 to this fixed compact family and the provisional slopes. This proves the assertion for the small budget on $D$, uniformly in the deletion assignment.

## 4. Reduction of a positive host to small budget

For $0<L<1$ and $z\in E\cap[0,1-L]$, pull the holes back under $y\mapsto z+Ly$ to $(0,1)$. The normalized derivative representation persists after normalizing the two polynomials anew. Put
$$
 \delta_{j,z,L}=|H_j\cap(z,z+L)|/L .
$$
By Fubini over the available $z$ this has integral at most $|H_j|$. Extending by zero to all other $z\in[0,1]$ and applying concavity yields
$$
             \int\chi(\delta_{j,z,L})\,dz\le \chi(|H_j|).
$$
For each fixed $j$ that integral tends to zero by differentiation at almost every retained base. The sum therefore tends to zero.

Use the original arc $J_j$ unless the physical pullback is empty, in which case omit the test. For each fixed $j$, the boundary of $H_j$ is countable. Away from the finitely many poles and derivative zeros the phase is strictly monotone on each component, so each lift of an arc endpoint has at most one preimage per component. Almost every retained $z$ thus eventually has an empty physical pullback. By dominated convergence using $\sum_j\chi(|J_j|)<\infty$, the integral of the sum of retained arc charges also tends to zero. The available base set has length tending to $|E|>0$. We may choose $z$ for every sufficiently small $L$ giving the required small budget.

The parameter map $(x,t)\mapsto (z+Lx,Lt)$ is a similarity of ratio $L$, and $2L<\eta$ gives the desired scale range. For the gauge assertion, before applying Section 3 use in place of $g$ a smaller gauge $g_0$ with $g_0(r)/r^2\to\infty$ and $g_0(r)\le g(r/n)$ eventually for every positive integer $n$. As in the localization of [Periodic hosts](PeriodicHosts.md), take $r_k\downarrow0$ with $r_{k+1}<r_k/2$ so that $g(r/k)\ge k r^2$ whenever $r\le r_k$. Interpolate the values $(k-1)r_k^2$ linearly in $r^2$ for $k\ge2$, with value zero at zero, extending increasingly at larger radii. Between $r_{k+1}$ and $r_k$ the ratio to $r^2$ is between $k-1$ and $k$, giving both desired bounds. For the chosen $L$, take $1/n\le L$ and pull back fine covers. Infinite $g_0$-measure implies infinite $g$-measure of the image. This completes the proof. $\square$
