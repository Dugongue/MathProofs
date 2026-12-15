# Which formulas can describe a Witsenhausen optimum?

## Results and scope

Take independent $X\sim N(0,\sigma^2)$ and $V\sim N(0,1)$, with $\sigma,k>0$, and write
$$
 J(f,g)=\mathbb E\big[k(f(X)-X)^2+(f(X)-g(f(X)+V))^2\big],
 \qquad J_*=\inf J.
$$
Here $f$ denotes the intermediate state and $g$ the second estimate. We use $k$ for the coefficient of the squared first input. In the convention of [Lu and Li, version 2](https://arxiv.org/pdf/2610.25853v2), that coefficient is the square of their parameter.

For $\sigma>1/2$ define $s_*\in(0,1)$ and $K$ by
$$
 \sigma^2 s_*(2-s_*)(1+s_*)^2=1,\qquad
 K=(2-s_*)^2(1-s_*^2).
$$
The left side of the first equation increases strictly from zero to $4\sigma^2$. For $\sigma\le1/2$ put $K=0$. Lu and Li's Theorem 1 gives a unique linear solution up to null sets for $k\ge K$. The results below for $0<k<K$ are proved directly. This includes the standard benchmark $(\sigma,k)=(5,1/25)$.

**Theorem 1 (oscillation at a prescribed scale).** Fix $0<k<K$. There exist $A>1$, $C,\delta>0$ and $r_0>0$ depending only on the parameters such that if $r\ge r_0$ and $J(f,g)-J_*\le e^{-Cr^2}$, each of
$$
 h(t)=f(t)/t,\quad g(t)/t,\quad f(-t)/(-t),\quad g(-t)/(-t)
$$
satisfies, for every monotone $m$ of either orientation,
$$
 \int_r^{Ar}\min\{1,|h(t)-m(t)|\}\,\frac{dt}{t}\ \ge\ \delta. \tag{1}
$$
In particular, if even one of the two gains has a partition into $N$ monotone intervals up to null sets on one tail starting at a fixed radius, then for sufficiently small excess $\epsilon>0$,
$$
 N\ \ge\ \frac{\log\log(1/\epsilon)}{2\log A}-O(1).
$$
Any fixed uniformly definable family of functions in an o-minimal expansion of the real field incurs a strictly positive loss gap when imposed on either controller, even if its real parameters vary freely and the other controller is unrestricted.

**Theorem 2 (local analytic obstruction).** For $0<k<K$ neither member of an optimal pair agrees on a positive-measure set with any real analytic function on an interval satisfying a nonzero linear ordinary differential equation with polynomial coefficients. This class is often called D-finite. In fact the same exclusion applies to analytic germs continuable from an ordinary base point along every path in the complex plane avoiding a fixed finite set. The finite set may depend on the germ and must omit the base point. Countably many such analytic pieces cannot cover the policy even almost everywhere on a single interval of positive length.

Fix an interval of positive length and integer bounds on the number of subintervals, equation order and polynomial degree. Requiring one policy there to solve such equations piecewise incurs a strictly positive loss gap, uniformly over coefficients, breakpoints and solutions. The results apply equally to $f(x)-x$ and to either sign of $g$.

**Theorem 3 (complex poles).** For $0<k<K$, the posterior decoder of every optimum has order $R^2$ poles in the complex disk of radius $R$, counting each pole with weight equal to its residue. The bounds are uniform over optima.

[Lu and Li, version 1, Lemmas 3–4 and Corollary 1](https://arxiv.org/pdf/2610.25853v1) discuss limiting encoder gains and o-minimality of exact policies. We use the rare input comparison from that work and the rescaling method of *Large jumps recur on both tails of optimal Witsenhausen encoders*. Here both policies may be arbitrary measurable near-minimizers in the oscillation bound, and the conclusions include a uniform cost obstruction and a local complex analytic obstruction. The theorems do not exclude every convention for elementary functions. For example, unrestricted trigonometric composition can leave both formula classes. Oscillation by itself does not prove jumps.

## 1. Posterior replacement and control at large scales

Suppose a sequence of pairs $(f_j,\ell_j)$ has excess $\epsilon_j$ and scales $R_j\to\infty$ with $\epsilon_j e^{D R_j^2}\to0$ for every fixed $D>0$. We call a nonnegative sequence satisfying this last condition negligible at these scales. Put $F_j=f_j(X)$ and let
$$
 g_j(y)=\frac{\mathbb E F_j e^{-(y-F_j)^2/2}}{\mathbb E e^{-(y-F_j)^2/2}},
 \qquad
 Q_j(x,t)=k(t-x)^2+\mathbb E(t-g_j(t+V))^2,\quad
 c_j(x)=\min_t Q_j(x,t).
$$
The first cost gives $\sup_j\|F_j\|_2<\infty$. The posterior mean $g_j$ is increasing in the weak sense, with derivative equal to posterior variance. Differentiation is justified by Gaussian damping on compact sets. Weighting by the decreasing function $e^{-(y-F_j)^2/2}$ of the squared residual can only decrease its mean. Hence $|g_j(y)|\le2|y|+B$ and $g_j'(y)\le(|y|+B)^2$ for a common $B$. The continuous objective $Q_j$ is coercive and the smallest minimizer is measurable. Indeed, adding two optimality inequalities orders all minimizers at ordered distinct inputs.

Conditional orthogonality and then minimization against $g_j$ give
$$
 \mathbb E|\ell_j(F_j+V)-g_j(F_j+V)|^2\le\epsilon_j,\qquad
 \mathbb E[Q_j(X,F_j)-c_j(X)]\le\epsilon_j. \tag{2}
$$
On every interval $[-D R_j,D R_j]$ the density of $F_j+V$ is at least $e^{-C_D R_j^2}$ eventually by Jensen and the second moment bound. Thus the Lebesgue integral of the squared decoder discrepancy on each such interval is negligible.

Call an input good if $Q_j(x,f_j(x))-c_j(x)\le1$. The probability of bad inputs is negligible, as is their Lebesgue measure on each such interval by the Gaussian density lower bound. At every good input
$$
 |f_j(x)|\le 2|x|+B_1,\qquad
 \operatorname{sign}(x)f_j(x)\ge a|x|-B_1,\tag{3}
$$
where $a>0$. Comparison with zero gives the first bound. The second loss at $t$ is at most $B_2(1+t^2)$, so trying $t=kx/(k+B_2)$ gives $k(f_j(x)-x)^2\le kB_2x^2/(k+B_2)+B_2+1$. Also for good $x_1<x_2$, adding both comparisons with exchanged actions yields
$$
 f_j(x_1)-f_j(x_2)\le 1/[k(x_2-x_1)].\tag{4}
$$

## 2. A constant gain on expanding windows would force linear optimality parameters

Suppose one of the gains $f_j(R_j u)/(R_j u)$ or $\ell_j(R_j u)/(R_j u)$ tends to a constant in Lebesgue measure on every compact subinterval of $(0,\infty)$. We derive a contradiction.

First suppose it is the encoder, with limiting gain $\alpha$. By (3), $a\le\alpha\le2$. Convergence of $f_j(R_j u)/R_j$ to $\alpha u$ is uniform on the good points of each such compact interval. Otherwise take a sequence of good points converging in scaled coordinates to $u_0>0$, bracket them by good points of convergence on either side at distances between $\eta$ and $2\eta$ from $u_0$, apply (4), then let $\eta\downarrow0$. Such bracketing points with errors tending to zero exist by convergence in measure.

For the scaled likelihood
$$
 E_j(y)=-2R_j^{-2}\log\mathbb E e^{-(R_j y-F_j)^2/2}
$$
we obtain, locally uniformly for $y>0$,
$$
 E_j(y)\to\min_{u\ge0}\{u^2/\sigma^2+(y-\alpha u)^2\}
 =L y^2,\qquad L=(1+\sigma^2\alpha^2)^{-1}. \tag{5}
$$
Indeed restrict first to good $X/R_j\in[\eta,D]$. Uniform convergence gives the upper bound on the likelihood by interval length times the maximum Gaussian integrand, including the input density. Integrating on any small interval about the positive minimizing $u$ gives the converse bound since the excluded Lebesgue measure tends to zero. For $X/R_j>D$ the probability has exponent at least $D^2/\sigma^2$ in this normalization. For good $X/R_j<\eta$ the scaled state is bounded above by $2\eta+O(1/R_j)$ by (3), so its limiting exponent is at least $(y-2\eta)^2$ when $2\eta<y$. The bad set is negligible. Take $D$ large and $\eta$ small. Local uniformity follows from $E_j'(y)=2(y-g_j(R_j y)/R_j)$ and the decoder envelope. By monotonicity of $g_j$, taking difference quotients of $y^2-E_j(y)$ on either side and shrinking the step gives locally uniform convergence $g_j(R_j y)/R_j\to\beta y$ with $\beta=1-L$.

If instead it is the original decoder gain that converges, (2) and monotonicity give locally uniform convergence of $g_j(R_j y)/R_j$ to $\beta y$ for the same gain limit $\beta$. In either case the scaled second risk at $t=R_j v$, divided by $R_j^2$, tends locally uniformly on $v\ge0$ to $(1-\beta)^2 v^2$, by the envelope and dominated convergence, including sequences $v\to0$. For scaled inputs $u$ in a compact positive interval, every good scaled action has positive cluster values by (3). Comparison against positive trials shows every cluster value at $u\to u_0$ minimizes $k(v-u_0)^2+(1-\beta)^2v^2$. Thus the preceding encoder analysis applies in both cases, and necessarily
$$
 \alpha=\frac{k}{k+L^2},\qquad
 \beta=1-L,\qquad
 R_j^{-2} c_j(R_j u)\longrightarrow k(1-\alpha)u^2. \tag{6}
$$
The last limit is locally uniform by the same trial argument applied to exact minimizers, which also satisfy (3).

For $y>1/(\sigma\sqrt L)$, change the encoder to $R_j y$ on $I_j=[R_j,R_j+1/R_j]$ and the posterior decoder to $R_j y$ on $R_j[y-\eta,y+\eta]$, with $\eta$ small enough that $L(y-\eta)^2>1/\sigma^2$ and $y-\eta>0$. Under the original law the observation interval has probability $o(\mathbb P(X\in I_j))$ by (5). Outside $I_j$ the increase in expected loss is $o(R_j^2\mathbb P(X\in I_j))$. To see this, integrate the squared residual against the full old observation density on that interval. Its conditional expectation is $O(R_j^2)$ there, by the decreasing tilt estimate from Section 1 and the triangle inequality. On $I_j$ the new second risk is $o(R_j^2)$ by the Gaussian noise tail. The old conditional cost is at least $c_j(x)$. Since the possible improvement over $(f_j,g_j)$ is at most $\epsilon_j$, division by $R_j^2\mathbb P(X\in I_j)$ yields
$$
 1-\alpha\le (y-1)^2
 \qquad\text{for every } y>1/(\sigma\sqrt L).
$$

Let $s=\sqrt{1-\alpha}\in(0,1)$. We must have $1/(\sigma\sqrt L)\ge1+s$. Squaring and using (5) yields $\sigma^2s(2-s)(1+s)^2\le1$, so $s\le s_*$. But (6) gives
$$
 k=\frac{1-s^2}{s^2(1+\sigma^2(1-s^2)^2)^2}.
$$
This decreases strictly on $(0,s_*]$. The sign of its derivative is the sign of $\sigma^2(1-s^2)^2(4s^2-1)-1$. For $s>1/2$ the positive term is bounded by $(1-s)^2(4s^2-1)/(s(2-s))<1$, using $(1-s)^2<1/4$, $4s^2-1<3$ and $s(2-s)>3/4$. Substitution at $s_*$ now gives $k\ge K$, the desired contradiction.

## 3. From constant limits to a uniform oscillation bound

If (1) failed, choose $A=e^{j^2}$, $C=j A^2$, $r_0=j$, $\delta=1/j$, and take violating pairs and radii $r_j$. Pass to a subsequence fixing the controller and direction, reflecting both policies if needed. On the log interval $[\log r_j,\log r_j+j^2]$ the gain has integrated capped error less than $1/j$ from a monotone function. We can clip the latter to a fixed bounded interval at a cost $o(1)$ in this integral. For the encoder use (3) off the bad set. For the decoder use the posterior envelope and (2) with Cauchy–Schwarz. In both cases one may use Section 1 at scale $A r_j$ since the excess is at most $e^{-j(A r_j)^2}$.

Split the log interval into $j$ consecutive intervals of length $j$. On one, the clipped monotone function has variation $O(1/j)$ by summation. Let $R_j$ be the exponential of its midpoint and pass to a subsequence where the midpoint values converge. Then the corresponding gain at $R_j u$ tends in measure to that constant on every compact positive interval, since $du/u$ is equivalent there to Lebesgue measure with bounded density and reciprocal. Section 2 rules this out.

For the interval count use adjacent geometric intervals starting at a fixed sufficiently large radius and ending by $\sqrt{\log(1/\epsilon)/C}$. Each interior needs a breakpoint. For uniformly definable families the number of monotonicity intervals of the gain is bounded uniformly by [o-minimal cell decomposition and uniform finiteness](https://www.fields.utoronto.ca/programs/scientific/08-09/o-minimal/geometry/Starchenko2.pdf). Indeed the sets of points where the function is locally strictly increasing, locally strictly decreasing or locally constant form definable families with uniformly bounded numbers of components. Their complement is finite by unary monotonicity and uniformly bounded as well. This proves Theorem 1.

## 4. Quadratically many zeros of the posterior denominator

For an optimum write $F=f(X)$ and
$$
 A(z)=\mathbb E e^{zF-F^2/2}.
$$
This entire function satisfies $|A(z)|\le A(\operatorname{Re}z)\le e^{(\operatorname{Re} z)^2/2}$. Comparison with the zero pair gives $\|F\|_2\le 2\sigma$ and $A(0)\ge e^{-2\sigma^2}$. The canonical decoder is $A'/A$, so every zero produces a simple pole whose residue is its multiplicity. Jensen's disk formula at radius $2R$ bounds the zero count up to radius $R$ by $(2R^2+2\sigma^2)/\log 2$.

Suppose the uniform lower bound fails. For integers $j\to\infty$ choose optima with functions $A_j$ and radii $T_j\ge j^2$ having fewer than $T_j^2/j^4$ zeros in $|z|\le T_j$, with multiplicity. Put $R_j=T_j/j$ and
$$
 U_j(z)=R_j^{-2}\log |A_j(R_j z)|.
$$
On every fixed disk the number of scaled zeros is $o(R_j^2)$. On the real axis the $U_j$ converge along a subsequence locally uniformly to a continuous $U$, by the bounds at zero and the derivative bound $|U_j'(x)|\le 2|x|+2\sigma/R_j$. In particular $U(0)=0$ and $|U(x)|\le x^2$.

On each disk $|z|<D$ split off the logarithmic terms
$$
 V_j(z)=R_j^{-2}\sum_{|\zeta|<D}\log\frac{|z-\zeta|}{2D}
$$
over the scaled zeros counted with multiplicity. They tend to zero in area $L^1$ there, by translating the integral of $|\log(|z|/(2D))|$ on the disk of radius $2D$. The difference $U_j-V_j$ extends harmonically throughout the open disk. These harmonic functions have uniformly bounded positive parts in area $L^1$ since $U_j\le D^2/2$. Hence they are bounded above on smaller disks by the mean value property. Their values at zero are bounded below since $V_j\le0$. Harnack's inequality applied after subtraction from a common upper bound gives local two-sided bounds. Interior derivative estimates and diagonal extraction on increasing integer disks now give $U_j\to H$ in local area $L^1$ for an entire harmonic function $H$. On overlapping disks the limits agree by uniqueness in $L^1$.

The pointwise inequality $U_j(z)\le U_j(\operatorname{Re}z)$ gives $H(z)\le U(\operatorname{Re}z)$ everywhere by continuity. Conversely the submean inequality for $U_j$ on a disk centered at any real $x$ gives $U(x)\le H(x)$ on passing to area averages. Thus $U(x)=H(x)$. The upper bound $H(z)\le |z|^2/2$ makes $H$ a harmonic polynomial of degree at most two. Indeed the absolute values of all nonconstant Fourier coefficients on the circle of radius $D$ are bounded by $D^2/2-H(0)$, by subtracting from $D^2/2$ and taking the mean. Divide by $D^n$ and let $D$ grow for each frequency $n>2$.

Consequently $U(x)=b x^2$ for some real $b$. Convexity on the real axis gives $g_j(R_j x)/R_j=U_j'(x)\to 2b x$ locally uniformly by the difference quotient argument of Section 2. This contradicts Section 2 for the exact optima, proving Theorem 3. This count concerns the full disk and allows repeated zeros. It gives no localization of the poles to a thin strip.

## 5. The inverse of the encoder stationarity equation

Fix an optimum and use its posterior mean $g$. Put
$$
 R(z)=\int_{\mathbb R}(z-g(y))^2\frac{e^{-(y-z)^2/2}}{\sqrt{2\pi}}\,dy,
 \qquad P(z)=z+\frac{R'(z)}{2k}.
$$
Both functions are entire by locally uniform Gaussian domination. For real $t$, $0\le R(t)\le B(1+t^2)$ and $|P(t)|\le B'(1+t^2)$, the latter by differentiating under the integral and centering at $t$. The first-order condition is $P(f(x))=x$ almost everywhere. Also
$$
 \int_0^T P(t)\,dt=T^2/2+(R(T)-R(0))/(2k).
$$
Thus $P$ is unbounded above on the positive real ray. It cannot be a polynomial. If it were, the two-sided quadratic bound on $R$ would make $R$ at most quadratic and $P$ affine. Then $f$ would be affine almost everywhere, contradicting Theorem 1.

Suppose an analytic function agrees with $f$ on a positive-measure set and its germ continues analytically along every path avoiding a finite set $S$. The identity theorem gives an inverse germ $h$ satisfying $P(h(w))=w$ at an ordinary point $w_0\notin S$. The identity persists along all continuations. In particular **every** inverse germ at a regular preimage of any $w\notin S$ is accessible. Indeed join $h(w_0)$ to that preimage by a path in the $z$-plane avoiding $P^{-1}(S)$ and the zeros of $P'$, a closed discrete union. Project by $P$ and use uniqueness of local inverse continuation along that path. Further, no critical point can map outside $S$. Otherwise take such a path ending at the critical point, avoiding the forbidden sets except at its last point. Continuation at the endpoint would give an inverse with $P'(h(w))h'(w)=1$ there, impossible.

Choose a positive $D$ larger than $|P(0)|$ and all $|w|$ in $S$. On each component of $\{t>0:P(t)>D\}$ the derivative has no zeros. Such a component cannot be bounded since both endpoints would have value $D$. The set is nonempty, so a final interval maps increasingly onto $(D,\infty)$. Start with its real inverse. By accessibility and the monodromy theorem applied to $w=e^u$, it lifts to a holomorphic function $H$ on $\operatorname{Re}u>\log D$ satisfying
$$
 P(H(u))=e^u.
$$
For real $u\to+\infty$ the lifted branch stays on that real interval and $H(u)\ge c e^{u/2}$ eventually by the quadratic growth bound for $P$.

If $H$ is injective, the [growth theorem for univalent functions](https://uregina.ca/~kozdron/LectureNotes/univalent.pdf) gives $|H(u)|=O(1+u^2)$ on the positive real ray. Indeed use the disk map $u=\log D+(1+z)/(1-z)$ and the bound $|z|/(1-|z|)^2$ after normalization. This contradicts the lower bound.

Otherwise any two equal values come from arguments differing by $2\pi i n$ for a nonzero integer $n$. Since $P'$ is nonzero at the common value, local inverse uniqueness and analytic continuation make $2\pi i |n|$ a period. Thus $H(u)=Q(e^{u/|n|})$ with $Q$ holomorphic outside the disk of radius $D^{1/|n|}$ and $P(Q(w))=w^{|n|}$. Necessarily $|Q(w)|\to\infty$ as $|w|\to\infty$, so $Q$ has a pole at infinity. Its image near infinity covers a neighborhood of infinity, and all preimages there of sufficiently large $z$ satisfy $|w|=O(|z|^{1/d})$ for the pole order $d$. This gives polynomial growth of $P$ in all directions and forces it to be a polynomial. The contradiction proves the encoder exclusion.

For the decoder the corresponding exclusion follows directly from Theorem 3. Any germ agreeing with $g$ on a positive-measure set coincides locally with $A'/A$ by analyticity. A path to a pole outside $S$ avoiding the other poles and $S$ would contradict continuation. Solutions of a nonzero linear differential equation with polynomial coefficients can be continued along every path avoiding the finite zero set of the leading polynomial by the linear ODE existence theorem. An equation of order zero forces the zero function. Adding the entire identity function or changing the sign preserves finite-exception continuation. This proves the exact assertions of Theorem 2.

## 6. Positive gaps at fixed differential equation complexity

Consider any minimizing sequence $(f_j,\ell_j)$. As in (2), its posterior replacements $g_j$ have a uniform linear envelope and local derivative bounds. Extract a locally uniform limit $g$. The conditional objectives $Q_j$ converge locally uniformly to $Q$ formed with $g$, by truncation of the Gaussian noise, and $c_j$ converge locally uniformly to the corresponding minima $c$, by coercivity uniform on compact input sets. Put $f$ equal to the smallest minimizing response. The sets of minimizing states at different inputs are ordered, so the open intervals between their extremal points at ties are disjoint. Only countably many inputs have ties.

By (2), after further extraction the conditional excess tends to zero almost everywhere. At each such input the actions are bounded by coercivity and every cluster point minimizes $Q$, proving $f_j\to f$ almost everywhere off the countable set. Fatou on the coupled input and noise now gives $J(f,g)\le J_*$, hence equality. On every compact real interval $f_j\to f$ in Lebesgue $L^1$ by the uniform second moment bound and positive Gaussian density there. Also $\ell_j\to g$ locally in Lebesgue $L^2$ by (2) and the common lower density bound on compacts.

Pass to a bounded nonempty open subinterval of the prescribed interval. If the complexity restriction allowed a minimizing sequence, pass to a subsequence where the boundedly many breakpoints converge, padding with endpoints if needed. A fixed smaller open interval eventually misses all breakpoints. Normalize the coefficient arrays of the equations valid there to have Euclidean norm one, padding with zeros to the fixed order and degree. Pass to a convergent subsequence. The limit equation is nonzero and holds distributionally for the corresponding limiting policy on that interval. Indeed move each derivative onto the product of its coefficient and a compactly supported smooth test function and use local $L^1$ convergence.

Away from zeros of the limiting leading coefficient, the distributional solution is analytic. For positive order, form the companion first-order system of distributions and multiply by the inverse of a local analytic fundamental matrix. The resulting derivative vanishes, hence the vector is constant. Order zero again gives zero locally. We obtain agreement with an analytic D-finite function on a positive-measure set, contradicting Section 5. This proves the uniform positive gap without an effective numerical lower estimate.
