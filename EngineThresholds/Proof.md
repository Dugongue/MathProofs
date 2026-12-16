# Counting threshold intervals to bounded additive error

Consider ordered observation cells $[u,v]$ in a compact interval $I$ of positive length. Suppose the smallest worst absolute error of a constant answer in that cell is

$$\frac{v-u+g(u)+g(v)}2.$$

This holds if a scalar target at coordinate $u$ has lower and upper limits $u-g(u),u+g(u)$ and both are nondecreasing. It also applies to inflated noisy cells as shown below. Endpoints may be limits. Suppose $g\ge0$ is twice continuously differentiable and its maximum $F$ exceeds both endpoint values. Let $d=F-g$.

**Counting theorem.** The least number $N(\delta)$ of intervals in a partition attaining error at most $F+\delta$ satisfies

$$N(\delta)=\int_I\frac{du}{2(\delta+d(u))}+O(1),\qquad\delta\downarrow0.$$

The additive error stays bounded even with infinitely many worst locations. Cells can be shortened without increasing their error, since both endpoint functions are nondecreasing. This monotonicity is assumed throughout.

### Proof

Set $h=2(\delta+d)$. A step from $u$ to $v$ is affordable exactly when
$$\Delta=v-u\le H=(h(u)+h(v))/2.$$
Near the maximum set the derivative of $d$ vanishes at the maxima and is uniformly small in a neighborhood. Choose finitely many closed subintervals whose interiors cover that compact set and on which $|h'|\le1/2$, merging overlaps. On the complementary intervals $d$ is bounded below by a fixed positive number, so they cost a bounded number of steps and contribute a bounded integral. Cutting any partition at all these fixed boundaries adds only a bounded number of pieces.

On the selected intervals $(h')^2\le C h$ uniformly in $\delta$. To see this, the intervals may be chosen away from the ends of $I$. If $M>0$ bounds $|d''|$, Taylor's estimate at the point displaced by $-d'/M$ gives $d\ge(d')^2/(2M)$ wherever this displacement stays inside $I$. This is guaranteed by shrinking the neighborhood of the maximum set or increasing $M$.

Write $m=\min_{[u,v]}h$. On an affordable piece, $\Delta\le\max h\le m+\Delta/2$, so $\Delta\le2m$. Differentiating twice gives $|(1/h)''|\le C'/m^2$. The midpoint rule with the second derivative bound and Taylor expansion of the two endpoint values yield

$$\int_u^v \frac{dz}{h(z)}
=\frac{\Delta}{h((u+v)/2)}+O(\Delta^3/m^2)
=\frac{\Delta}{H}+O(\Delta).$$

Here $|H-h((u+v)/2)|=O(\Delta^2)$ and both denominators are at least $m$. The integral is at most $1+O(\Delta)$ on every affordable piece. Summing proves one inequality since the total lengths are bounded. Conversely, on each selected interval take the farthest affordable endpoint at each step. This terminates for $\delta>0$ because any step of length at most $2\delta$ is affordable. All steps except possibly the last satisfy equality by continuity. Their integrals are $1+O(\Delta)$. Summing and adding the bounded number of remaining pieces proves the other inequality.

### Consequences for arbitrary sets of worst locations

Let $V(s)$ be the length of $\{u:d(u)\le s\}$. If $V(s)\sim C s^p$ as $s\downarrow0$ with $C>0$ and $0\le p<1$, then

$$N(\delta)\sim K\delta^{p-1},\qquad
 K=\frac C2\int_0^\infty \frac{z^p}{(1+z)^2}\,dz.$$

Integrate the identity $1/(\delta+d)=\int_d^\infty(\delta+s)^{-2}\,ds$ and substitute $s=\delta z$. After scaling, dominated convergence applies since $V(s)\le C' s^p$ globally. By monotonicity the smallest excess error at $N$ intervals is asymptotic to $(K/N)^{1/(1-p)}$. Optimal endpoints exist by compactness of ordered tuples, allowing duplicates and deleting any zero-length intervals.

A positive-length maximum set gives excess asymptotic to its length divided by $2N$. A single interior maximum with $d(u)\sim c|u-u_0|^{2k}$ gives exponent $2k/(2k-1)$. Several isolated maxima of this type contribute additively to $V$, and the largest order determines the exponent.

## Noisy Hilbert measurements

Let the unknown lie in the closed unit ball of a real Hilbert space. The sensor is its coordinate $x$ along a unit vector. The scalar target's representing vector has parallel coefficient $\alpha\ge0$ and perpendicular norm $\beta\ge0$. A negative parallel coefficient can be handled by changing the target sign. At a fixed sensor value $x$ the target ranges between
$$\alpha x\pm\beta\sqrt{1-x^2}.$$
This follows by orthogonal projection and equality in Cauchy–Schwarz.

A bit tests whether $x+\eta\le t$ at a chosen threshold, with $|\eta|\le e$. Errors are adversarial and may differ by purchase. Write $R=\sqrt{\alpha^2+\beta^2}$. Zero target is immediate. For $R>0$ set $\rho=\alpha/R$. If $e\ge\rho$, error $R$ is unavoidable. Take a transcript generated at $x=0$ without errors. Inputs with $x=\pm\rho$ can give exactly this transcript by canceling their sensor values, and include both target extrema.

Suppose $0\le e<\rho$ and put $s=\rho-e$. Write $U(z)=\alpha z+\beta\sqrt{1-z^2}$. It is increasing on $[-\rho,\rho]$. For ordered cuts on $[-s,s]$ the cell between $x<y$ has optimal error

$$\frac{U(e+y)+U(e-x)}2.$$

Indeed actual sensor values can range from $x-e$ to $y+e$ in closure. The lower target limit is $-U(e-x)$ and the upper limit $U(e+y)$. At the two exterior cells extending the sensor domain to $-1$ or $1$ cannot change the respective extreme, since it already reaches $-R$ or $R$.

An arbitrary adaptive strategy induces an ordered partition on $[-s,s]$ by following its zero-noise transcripts. Ignore singleton cells. Every sensor value strictly inside an inflated interval can produce the corresponding transcript by choosing allowed errors at the successive comparisons. Thus these partition errors lower bound its performance. Conversely binary search on sorted interior cuts always confines the actual sensor to the inflated interval at its leaf. Unpurchased comparisons need no assumptions. A fixed batch of comparisons can also simulate this search by ignoring unneeded replies, even when the whole bit string is inconsistent with noiseless ordering.

Consequently $b$ adaptive bits have exactly the power of $2^b$ intervals, and $b$ thresholds fixed in advance have exactly the power of $b+1$ intervals. This uses the binary leaf bound, the number of intervals cut by fixed thresholds, and balanced binary search. The guarantee is worst-case error for every response sequence.

### Sharp excess error

If $\beta=0$, equal spacing gives the exact error $\alpha(e+(1-e)/N)$ for $N$ intervals. Otherwise assume $\alpha,\beta>0$ and $e<\rho$. Define

$$F=U(e),\qquad a=\alpha-\frac{\beta e}{\sqrt{1-e^2}},\qquad
c=\frac{\beta}{(1-e^2)^{3/2}}.$$

Then the optimal error satisfies
$$R_N=F+\frac{\pi^2a^2}{2c N^2}+O(N^{-3}).$$

Indeed introduce a new coordinate and uncertainty radius
$$u(x)=\tfrac12(U(e+x)-U(e-x)),\qquad
g(u(x))=\tfrac12(U(e+x)+U(e-x)).$$
The coordinate is strictly increasing with positive derivative everywhere on $[-s,s]$, since the two derivatives of $U$ are nonnegative and cannot both vanish. It is odd with $u'(0)=a>0$. The endpoint bounds in this coordinate are monotone, and the inflated-cell formula takes precisely the form in the counting theorem. Strict concavity of $U$ gives a unique maximum at zero for $g$. All functions here are smooth since $\rho<1$. Symmetry and expansion at zero give
$$2(F-g(u))=(c/a^2)u^2+O(u^4).$$

Replacing the integral's denominator by $2\delta+(c/a^2)u^2$ changes its value by a bounded amount. Near zero the difference of reciprocals is bounded by a constant times $u^4/(\delta+u^2)^2$, and elsewhere both are bounded. Extending the quadratic integral to the real line adds only a bounded tail. Thus
$$N(\delta)=\frac{\pi a}{\sqrt{2c\delta}}+O(1).$$
Bounding $N(\delta)$ above and below by the leading expression plus or minus a constant and inverting gives the stated remainder. In particular the leading excess for adaptive bits is proportional to $4^{-b}$ while for fixed thresholds it is proportional to $(b+1)^{-2}$.

### Certified numerical synthesis

The code accepts rational $A=\alpha^2,B=\beta^2$ and rational noise. It keeps all grid points $j/M$ strictly between the two clipped ends and uses the ends symbolically. A grid cell's extreme can therefore be evaluated using only rational square roots. A clipped end contributes $R$, and the other terms have rational arguments. The radical arithmetic is described in [EngineHilbert](../EngineHilbert/README.md).

Set $H=\max(1,A+B)$. On $[-\rho,\rho]$ the slope of $U$ lies in $[0,2\alpha]$ when $\beta>0$, and the parallel case is linear. Moving each endpoint by at most $1/M$ changes the cell radius by at most $2H/M$. Rounding ordered cuts monotonically to the grid and removing duplicate cuts therefore increases the optimum by at most this amount. The maximum spacing includes the two boundary gaps and is at most $1/M$.

For a trial error the grid search takes the farthest affordable right endpoint repeatedly. This minimizes the number of intervals, by induction since shortening an interval is always allowed. Bisection on the trial error yields a feasible upper bound and a grid lower bound. Subtracting the rounding allowance gives a continuum lower bound. The chosen grid and bisection tolerance make the final width at most the requested tolerance. No dense array of grid points is needed. With $N$ allowed cells the search uses $O(N\log(2M)\log(2+H/\mathrm{tolerance}))$ radical comparisons for the nontrivial case, with $N$ capped by the number of grid intervals if smaller grids are used.
