# The rightmost zero from a polynomial family of prime counts

Write $\Theta$ for the supremum of real parts of the nontrivial zeros of $\zeta$. We recover it from polynomially many choices of bands at each scale, specified before seeing the primes. A rational grid prevents two simultaneous boundary losses. Bounded independence reduces the number of choices.

This builds on persistent prime excess and random fundamental domains in OpenAI, *The extended Riemann hypothesis for Dedekind zeta functions* (11 December 2026), §3. The final deduction uses that manuscript's tensor theorems as external inputs. The spectral formula itself needs none of them.

## The statistic

Fix an integer $q\ge2$, $b=\log q$, $T=\log X$, and integers $C\ge j\ge100$. For large $X$ use these choices.

* Set $D=\lceil X^4\rceil$, $M=\lceil X^6\rceil$. Partition $[1+1/(DM),q(1+1/(DM))]$ using the cuts $(i+1/M)/D$ for integers $D<i<qD$, including the endpoints as additional cuts. Lift each closed cell by a power $q^k$ into $[X^{-1/j},X^{1/j}]$. Call the union $L$. Trim logarithmic width $X^{-30}$ from both ends of each lifted cell and retain the closed middles as $L^\circ$.
* Take log intervals of length $1/C$ centered at $v+nr$ for integral $n$, retaining those contained in $[-T/C,T/C]$. Choose $4/C\le r\le C$, $0\le v\le C$ on the mesh $1/\lceil T^2\rceil$. Exponentiate the union to obtain $H$.

Use the restricted list of lifts below. Define over primes $p$
$$
 E_{j,C}(X)=\max_{L,H}\inf_{s\in H}
 \left(\sum_{sp/X\in L^\circ}\frac{p-1}{p^2}\log p-b\right),
 \qquad F_{j,C}=\max(X^{-1/2},E_{j,C}).
$$

**Theorem.** For every fixed $q$,
$$
 \Theta=1+\lim_{j\to\infty}\sup_{C\ge j}
 \liminf_{X\to\infty}\frac{\log F_{j,C}(X)}{\log X}.
$$
The same holds with limsup or along any sequence tending to infinity. The floor records the classical lower bound $\Theta\ge1/2$. Cardinality is polynomial in $X$ for fixed $j,C$.

## Upper estimate

Average over one log interval in $H$ using a translated smooth probability bump supported inside it. Increasing the weights to $\Lambda(n)/n$ and including powers gives an upper bound. For each $y\in L^\circ$ the kernel in $\log n$ is a fixed reflected bump centered at $T+\log y$ minus the log interval midpoint. Integrate in $dy/y$. The explicit formula gives main term one per center and error $O_C(X^{(\Theta-1)(1-2/j)})$, since the center is at least $(1-2/j)T$. As $|L^\circ|_{\log}\le b$, the exponent before adding one is at most $(\Theta-1)(1-2/j)$.

For smooth compactly supported $W$, put $\widehat W(z)=\int W(u)e^{zu}du$. We use
$$
 \sum_n\frac{\Lambda(n)}n W(\log n-t)
 =\widehat W(0)-\sum_\rho e^{(\rho-1)t}\widehat W(\rho-1)
 +O\left(e^{-3t/2}\int(1+|v|)^2|\widehat W(-3/2+iv)|\,dv\right).
$$
Zeros include multiplicity. Shift Mellin inversion of the logarithmic derivative $-(\zeta'/\zeta)(1+z)$ from $\Re z=1$ to $-3/2$. Zero is a regular point of $\zeta'/\zeta$. The functional equation bounds the new line. The partial fraction expansion and zero count give polynomial bounds on horizontal segments at inverse-polynomial distance from zeros, where smoothness gives arbitrary decay.

## One frequency over many intervals

Suppose $\Theta>1/2$. Fix $0<\eta<(\Theta-1/2)/4$ and take $j$ sufficiently large in terms of $\eta$. Let $P_h$ be the dilation to radius $h$ of the probability density proportional to $\exp(-1/(1-u^2))$ on $(-1,1)$ and zero elsewhere. Set
$$
 W=\mathbf1_{[0,b]}*P_h^{*N},\qquad N=\lfloor\kappa T\rfloor ,
 \qquad 0<h<1,\quad 0<\kappa<1/(4j).
$$
Its $b$-translates sum to one, its Lipschitz constant is bounded for fixed $h$, and its support lies in $[-T/(2j),T/(2j)]$ eventually.

At $t=wT$ the exponential rates in the zero sum are
$$
 (\Re\rho-1)w+\kappa\log|\widehat P_h(\rho-1)|.
$$
The remaining factor $(e^{b(\rho-1)}-1)/(\rho-1)$ never vanishes. Choose a zero with real part above $\Theta-\eta/4$. Take $h$ small and then $\kappa$ small so its rate at one exceeds $\Theta-1-\eta/2$. Avoid ties there except conjugacy. For equal real parts the coefficient of $h^2$ in the squared modulus is the variance times $\Re((\rho-1)^2)$, separating unequal absolute ordinates. Avoid the countably many exceptional radii and then the countably many ties for unequal real parts as $\kappa$ varies. Rapid decay leaves only finitely many competitors near the maximum. Hence the strict winning gap persists for nearby rational parameters, which we now fix. Indeed one factor suffices for summability against the zero count, while all remaining factors in the tail are bounded by an arbitrarily small constant uniformly locally in $h$. The floor in $N$ changes only bounded factors for the finite contenders with nonzero transform.

A single conjugate pair dominates with fixed gap and rate above $\Theta-1-\eta$ throughout a neighborhood of one. There are no real strip zeros by the alternating series. The contour error is $O(X^{-1})$ there after shrinking the neighborhood, by retaining one transform for decay and bounding the others by $e^{3h/2}$ each. At $t=T-\log s$ choose $C$ sufficiently large that the neighborhood covers $|\log s|\le T/C$ and the intervals fit inside positive peaks of the leading signed cosine. Indeed take $r$ nearest its period and $v$ nearest a peak in one period. Accumulated center error is $O(1/T)$, so the signed cosine exceeds $1/2$ throughout. Removing higher powers and adjusting the weights costs $O(X^{-1/2+3/j}T^3)$ by counting powers in $[X^{1-2/j},X^{1+2/j}]$. Thus the smooth prime sum with weight $W(\log(sp/X))$ exceeds $b$ by $\gg X^{\Theta-1-\eta}$ uniformly on $H$.

## A fixed grid and a short list

For any fixed $s$ in the range, project the relevant primes $X^{1-2/j}\le p\le X^{1+2/j}$ to the half-open base interval by $y_p=spq^{l_p}/X$. Distinct primes project at distance $\gg X^{-2}$. Indeed their ratio after projection has the form $A/B$ with distinct positive integers at most $X^2$, by clearing a power of $q$ of size at most $O_q(X^{4/j})$. The primes exceed $q$. Thus each cell sees at most one prime.

At most one prime lies within log distance $3X^{-30}$ of any cut, counting proximity on the circle. Near the right endpoint divide by $q$ to compare with the left endpoint. Two hits would give
$$
 |B(Mi+1)-A(Mi'+1)|\ll_q X^{12}X^{-30}<1
$$
for the corresponding ratio (absorbing the possible extra factor $q$). Reduction modulo $M$ forces $A=B$, impossible. This is the reason for the small rational displacement.

Include all rational parameters $h,\kappa$ as above of denominators at most $\lfloor T\rfloor$ with $N\ge1$. For each cell with midpoint $y$ give lift $k$ probability $W(\log y+kb)$. All positive choices fit for large $X$ by the support bound. Round these probabilities by inverse distribution sampling on the equally spaced grid of $P$ points $0,1/P,\ldots,(P-1)/P$, with $P$ the first prime exceeding $X^{10}$, hence at most $2X^{10}$. Use as grid indices the values modulo $P$ of one polynomial of degree below $100j$ at distinct cell indices. List every such polynomial. This is a polynomial list and a uniform polynomial gives $100j$-wise independent samples by interpolation.

For the chosen fixed parameters at each fixed $s$, count with twice the trim. The expectation differs from the smooth count by
$$
 O_{q,h}((D^{-1}+P^{-1})T^2+X^{-1+2/j}T).
$$
Use the midpoint Lipschitz estimate, the rounding error for one lift, the sum of weights bounded by summing over integers, and the single possible boundary loss. Each centered contribution is bounded by its prime weight. The sum of squared weights is $O(X^{-1+2/j}T^2)$ by summing over integers. The $100j$-th moment agrees with that for independent samples, hence is at most
$$
 O_j((X^{-1+2/j}T^2)^{50j})
$$
by integrating Hoeffding's tail estimate. The probability of error exceeding $X^{-1/2+2/j}$ about the mean is $O_j(X^{-100}T^{100j})$. This beats a log net of mesh $X^{-31}$ in $H$ with $O_C(TX^{31})$ points. One listed choice works throughout that net. Returning to single trim preserves every contribution at a nearest net point. This gives $E_{j,C}\gg X^{\Theta-1-\eta}$ for all sufficiently large $X$. Taking the indicated limits proves the theorem. $\square$

## The arithmetic input and the smoothed inequality

Here is precisely where the external proof enters. Invoke Theorem 4.2, Lemma 4.3 and Theorems 5.5 and 5.6 of the cited OpenAI manuscript over $\mathbb Q$. We use their statements as given, without independently verifying their proofs. For sufficiently large fixed prime $q$ they imply the following bound for the list. Fix $0<\delta<10^{-3}$, $a=1/2-\delta$, $\xi=\delta/1000$, $m=q^{\lfloor aT/\log q\rfloor}$. For fixed $C\ge j$ with $1/j<a\xi$ and all sufficiently large $X$,
$$
 E_{j,C}(X)<m^{-1+\xi}.
$$
Indeed a violating sequence is regular in Definition 3.2. The bands fit in $[m^{-\xi},m^\xi]$. The $H$ intervals have fixed positive lower and upper bounds on log lengths and gaps and count comparable to $\log m$. The lifts tile modulo $q^\mathbb Z$ up to endpoints. Each cell has log length comparable to $1/D$ and gaps between separated lifted cells contain at least one whole cell of the periodically repeated partition. Trimming costs $O_q(DX^{-30})\le m^{-3}$ and leaves polynomial lower bounds on lengths, gaps and distance to the exterior. Over $\mathbb Q$ the local weight in (3.4) is exactly one times $(p-1)p^{-2}\log p$. For the same pair of functionals furnished by Theorem 4.2 and Lemma 4.3, Theorem 5.5 then bounds every admissible excess by $o(1)$ while Theorem 5.6 constructs one at least $c_q\lfloor\sqrt{\log m}\rfloor-o(\sqrt{\log m})$ with $c_q>0$. This contradiction proves the bound.

The formula now gives $\Theta\le1-a(1-\xi)$. Send $\delta$ to zero and use reflection. Finally Mellin inversion gives, for $Y\ge2$,
$$
 \sum_{n\ge1}\Lambda(n)e^{-n/Y}
 =Y-\sum_\rho\Gamma(\rho)Y^\rho+O(1)=Y+O(\sqrt Y).
$$
Shift the integral of $-\Gamma(s)(\zeta'/\zeta)(s)Y^s$ from $2$ to $-1/2$, absorbing the residue at zero. Gamma decay and the zero count give absolute convergence. This proves the desired one-sided inequality with the indicated external inputs. The argument simplifies the choice of prime tests. The deep arithmetic and geometric comparisons remain essential to this deduction.


## Related estimates

[Sensor pressure](SensorPressure.md) gives a direct scalar optimization for one stage of the arithmetic comparison. [Sparse prime windows](SparsePrimeWindows.md) reduces the required prime information to a strict majority test. [Gaussian oscillation](GaussianOscillation.md) gives a second reduction allowing exceptional integers in a different arithmetic construction. Each note states its own hypotheses.
