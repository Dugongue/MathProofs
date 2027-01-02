# A null set of grid orientations for every finite-area tile

**Theorem.** Let $S\subset\mathbb R^2$ be measurable with $0<|S|<\infty$. The set of angles $\theta$ modulo $2\pi$ for which

$$
 \sum_{j\in\Lambda}1_S(x-b-aR_\theta j)=1
 \quad\text{for almost every }x\in\mathbb R^2
$$

for **some** $a>0$, $b\in\mathbb R^2$ and $\Lambda\subseteq\mathbb Z^2$ has Lebesgue measure zero. All three choices may depend on the angle. Here $R_\theta$ is the rotation through $\theta$.

In particular this set is a countable union of closed null sets. Section 6 proves the null-set conclusion for arbitrary finite lists of tile shapes, with different shapes allowed at different sites. The same single-tile conclusion holds for tilings by arbitrary Cartesian products of translation sets along the two axes if their positive densities have rational ratio, without assuming periodicity. For a fixed grid spacing one closed null set suffices even with all subsets of sites allowed.

This strengthens the category assertion and removes the moment hypothesis of Section 6 of the [earlier grid result](../OrbitsAndIncidence/Analysis.md), denoted by G. A closed nowhere dense set can have positive measure. Nor does a positive-measure angular set have to cover the circle by finitely many rotated copies. We avoid that completion argument entirely. In particular we obtain a proof of nonexistence for the measurable planar square-lattice Steinhaus problem that does not use an external moment-divergence theorem.

The argument uses the correlation estimates of the [square-lattice proof](../PlanarSteinhaus/README.md), denoted by S in references to estimates, and the [line periodicity theorem](../PeriodicConfigurations/Periodicity.md) for the product assertion. The new steps are a bound on **unsmoothed** nearly tangent pairs after integrating the inner center, and a small-translation argument using only the absolute value of a difference of indicators. For background on averaging rotations see [Kolountzakis and Wolff](https://eigen-space.org/ps/kw.pdf). We will only invoke estimates from S before its concluding section. In particular the dependencies below are independent of any claim about a first moment in that literature.

## 1. An obstruction for positive measures

Write $B$ for the rotational average of the nonzero points of $\mathbb Z^2$, using angular probability. For $r(n)$ the number of representations of $n$ as a sum of two integer squares with signs and order, this is

$$
 B=\frac1\pi\sum_{n\ge1}r(n)\delta(|x|^2-n).
$$

In this notation each delta integrates against half the angular measure. For a measure $P$ write $P_t$ for its translate by $t$. We prove a stronger statement.

**Proposition.** Suppose $0\le P\le C B$ and for some $d>0$ and every smooth compactly supported $\psi$,

$$
 \int\psi\,dP_t\longrightarrow d\int\psi\,dx
 \qquad (|t|\longrightarrow\infty).
 \tag{1}
$$

Then the equation $f+P*f=1$ almost everywhere has no solution $f=1_S$ of finite positive integral.

We separate this into two conclusions. A solution would have finite moments of all positive orders. But even one sufficiently high finite moment is incompatible with the equation. For the second conclusion no limit (1) is needed.

### Why a finite eighth moment is impossible

Suppose $\int |x|^8f(x)\,dx<\infty$. For a small nonzero vector $h$ set $g(x)=|f(x+h)-f(x)|$ and $m=\int g$. Then $m>0$ since an integrable nonzero function cannot have a nonzero period (use disjoint strips), and $m\to0$ by translation continuity. The function $g$ is an indicator. Subtracting the two equations and taking absolute values gives

$$
 g\le P*g\le C B*g .
$$

For $M\to\infty$ and $|h|\le1$ we have $\int_{|x|>M}g=o(M^{-8})$ uniformly. Also $B$ assigns mass $O(M^2)$ to every disk of radius $M\ge1$, by the same statement for the lattice. Integrate the displayed inequality against $g1_{\{|x|\le M\}}$. The contribution from inputs $|y|>2M$ is $o(M^{-6})$ by Tonelli and this disk bound. In the remaining integral only the restriction $B_{\le3M}$ to the disk of radius $3M$ matters. Positivity allows us to extend both factors of $g$ to the whole plane after this restriction. Therefore

$$
 m\le o(M^{-6})+C\int g\,(B_{\le3M}*g).
$$

For $\xi\ne0$, the Fourier transform of circle probability of radius $s$ is $O((s|\xi|)^{-1/2})$. For $s|\xi|\ge1$ remove angular intervals of length $(s|\xi|)^{-1/2}$ around the two stationary points and integrate by parts on the remaining monotone pieces of the phase derivative. For smaller arguments use total mass. Summing over dyadic radii gives

$$
 |\widehat B_{\le3M}(\xi)|\lesssim M^{3/2}|\xi|^{-1/2}.
$$

By Plancherel, $\|\widehat g\|_\infty\le m$ and $\|\widehat g\|_2^2=m$, splitting at $|\xi|=m^{-1/2}$ gives

$$
 \int g\,(B_{\le3M}*g)
 \lesssim M^{3/2}\left(m^2 m^{-3/4}+m^{1/4}m\right)
 \lesssim M^{3/2} m^{5/4}.
$$

Take $M=\kappa m^{-1/6}$ with a sufficiently small fixed $\kappa>0$. The last term with its constant factor is at most $m/2$, while the tail is $o(m)$ as $h\to0$. This is impossible.

## 2. Starting the tail estimate

Suppose a solution exists. Fix a smooth compactly supported $\phi\ge0$ with $\int\phi f>0$. For dyadic $A=1,2,4,\ldots$ let $f_A$ denote $f$ restricted to $A\le |x|<2A$, including $|x|<1$ for $A=1$. Set $s_A=\int f_A$. Since $P*f_T=0$ almost everywhere on $S$,

$$
 \int \phi(P*f_T)=\int \phi(P*f_T)(P*f).
 \tag{2}
$$

For $s_T>0$ put

$$
 I_T(g)=s_T^{-1}\int\phi(P*f_T)(P*g),\qquad
 J_T(g)=s_T^{-1}\int\phi(B*f_T)(B*g).
$$

For $g\ge0$, $I_T(g)\le C^2 J_T(g)$. We recall precisely the estimates used from S. Given two dyadic annuli $R\ge\rho$, the first with center variable $X$ and second with center variable $Y$, there is an even nonnegative smooth unit-mass mollifier $\omega_L$ at the scale prescribed in S, Section 1, with

$$
 \left|\int\phi(B*h_R)(B*h_\rho-\omega_L*B*h_\rho)\right|
 \lesssim R^{-c}\sqrt{\rho/R}\,\|h_R\|_2\|h_\rho\|_2
 \tag{3}
$$

for some fixed $c>0$ and functions supported on the indicated annuli. Moreover the smoothed kernel

$$
 K_L(X,Y)=\int \phi(x)(\omega_L*B_Y)(x)\,dB_X(x)
$$

is bounded by $C_0+E_t(y)$ with $\sup_t\|E_t\|_p<\infty$ for some $p>1$. Here one center $t$ is fixed and large, $y$ ranges over the whole plane and the roles $X,Y$ follow the annulus ordering, with fixed tie rule. In particular the same majorant applies across all $y$ annuli at fixed $t$. If $\rho<R^{1/5}$ the kernel is bounded by a constant alone. These are (3) and (10) of S. The bounds use the full comb $B$, never a cancellation estimate for $P$.

For a number $b>1$, suppose $\sup_A A^b s_A=\infty$. There are arbitrarily large $T$ with $T^b s_T\ge1$ and

$$
 s_A/s_T\le
 \begin{cases}
 (T/A)^b,&A\le T,\\
 (A/T)^{1/2},&A>T .
 \end{cases}
 \tag{4}
$$

Indeed take arbitrarily large records $T_0$ of $A^bs_A$ above one, then maximize $A^{-1/2}s_A$ over $A\ge T_0$. This gives $T\ge T_0$ with $s_T\ge s_{T_0}$ and, for $T_0\le A\le T$, even $s_A\le s_T$.

We use the following contradiction on any such sequence. If

$$
 \lim_{M\to\infty}\limsup_{T\to\infty}J_T\Big(\sum_{A>M} f_A\Big)=0,
 \qquad
 \limsup_{T\to\infty} J_T(g)\lesssim \|g\|_1
 \tag{5}
$$

for bounded nonnegative $g$ on each single fixed annulus, then $I_T(f)\to d\int\phi(P*f)$. For smooth compactly supported inputs this follows from (1) applied to the smooth compactly supported test $\phi(P*g)$, averaging over $t$ in the $T$ annulus. Approximate $f_A$ on each of finitely many annuli by such functions in $L^1$, supported in the corresponding annulus interiors. The second bound in (5) controls the absolute approximation errors, and the limiting functional is continuous there by local finiteness of $P$. The first bound in (5) and monotone convergence handle the tails. Yet the left side of (2) divided by $s_T$ tends by (1) to $d\int\phi$, strictly greater than $d\int\phi(1-f)$.

Take first $b=1+e$ with $0<e<\min(c,1/2)$. Apply (3) to $f_T,f_A$, always smoothing the smaller scale. By (4) the sum of the absolute errors after division by $s_T$ is bounded by a constant times

$$
 \sum_{A\le T} T^{-c}(T/A)^{e/2}+
 \sum_{A>T} A^{-c}(T/A)^{1/4}=o(1).
$$

The smoothed tail is an integral of the kernel against the probability $f_T(t)\,dt/s_T$ and the indicator $\sum_{A>M}f_A(y)$. By Hölder it costs at most a constant times $s+s^{1-1/p}$ where $s=\sum_{A>M}s_A$. This tends to zero. For fixed $g$ supported in the $A$ annulus, (3) costs $O_{g,A}(T^{-c+e/2})$ by $s_T\ge T^{-1-e}$, and the smoothed term is at most $C_0'\|g\|_1$ by separation. Thus (5) holds, a contradiction. We have proved

$$
 s_A\lesssim A^{-1-e}.
 \tag{6}
$$

This is the first selection of G. To reach arbitrary $b$ the gain in (3) alone will not suffice at very different scales. Instead of taking an even narrower mollifier, we now estimate the unregularized kernel in that range.

## 3. Integrating the tangencies

Fix $X$ with $R\le|X|<2R$, and take $1\le\rho\le R/16$ dyadic. For $0\le g\le1$ on the $\rho$ annulus with integral $s$ consider

$$
 \int\phi(x)(B*g)(x)\,dB_X(x).
 \tag{7}
$$

It has a density kernel $K(X,Y)$ against $g(Y)\,dY$. Indeed, expand the two combs and on each pair of circles first choose $x$ on the circle centered at $X$, then choose $Y$ on the second circle centered at $x$. The map from the two angles to $Y$ has nonzero Jacobian off the parallel-radius pairs, a null set of angle pairs. Thus the pushforward is absolutely continuous. The change-of-variables formula, or the Jacobian for $x\mapsto(|x-X|^2,|x-Y|^2)$, gives up to the constant $\pi^{-2}$ the density
$$
 \sum_{n,m\ge1}r(n)r(m)
 \sum_{\substack{|x-X|^2=n\\ |x-Y|^2=m}}
 \frac{\phi(x)}{4D v},
 \qquad D=|X-Y|\asymp R,\quad
 v=\operatorname{dist}(x,\operatorname{line}(X,Y)).
 \tag{8}
$$
There are at most two transverse points for each pair. Exceptional tangencies have no singular mass. In particular (7) is independent of the representative of $g$. Only $\sqrt n\asymp R,\sqrt m\asymp\rho$ can occur, with harmless window-dependent constants for bounded $\rho$ since $m\ge1$.

Write $K_\gamma$ for the part with $\gamma/2<v\le\gamma$, for dyadic $\gamma$. For fixed $Y,m$ and $\gamma\le1$ the possible $n$ lie within $O((R/\rho)\gamma^2)$ of one of $(D\pm\sqrt m)^2$. This follows by writing the component of $x-Y$ along $XY$ as $\pm\sqrt{m-v^2}$ and rationalizing the difference from $\pm\sqrt m$. For $\gamma>1$ they lie in a bounded number of intervals of length $O((R/\rho)\gamma)$, because on the $m$-circle the absolute derivative of $|x-X|^2$ in arclength is $2Dv/\sqrt m$, and the arcs inside the fixed disk have bounded total length. For fixed $X,Y$ only boundedly many dyadic bands above one meet this disk since $v$ varies by a bounded amount there. Also $\sum_m r(m)\lesssim\rho$ for relevant $m$, by counting lattice points in an annulus of bounded width about the origin. Thus the elementary divisor bound $r(n)\lesssim_\epsilon R^\epsilon$ gives

$$
 K_\gamma(X,Y)\lesssim_\epsilon R^\epsilon
 \left(\min(1,\gamma)+\frac{\rho}{R\gamma}\right).
 \tag{9}
$$

When $\rho\le R^{1/10}$ and $\gamma\ge R^{-1/10}$ the first term alone without $R^\epsilon$ suffices. The bounding intervals for $n$ can be taken of length at least a constant times $R^{7/10}$, using the displayed length estimates as upper envelopes. On such intervals the number of lattice points counted with weights $r(n)$ is at most a constant times the length, by the disk estimate with error $O(R^{2/3})$ in the appendix of S. Intersecting with the relevant range can be omitted for this upper bound. At these scales the interval envelopes are $O(R)$.

The new estimate in the smallest bands is

$$
 \int_{Y\text{ in the }\rho\text{ annulus}} K_\gamma(X,Y)\,dY
 \lesssim \rho\gamma,\qquad 0<\gamma\le1.
 \tag{10}
$$

For this integrate in the original angular variables, with $x$ fixed first. The absolute sine of the angle between the radii is $Dv/(\sqrt n\sqrt m)\lesssim\gamma/\rho$. Thus the fraction of the second circle available for $Y$ is $O(\gamma/\rho)$, uniformly for each $m$. This time we allow all $m\lesssim\rho^2$, of total weight $O(\rho^2)$. The $B_X$ mass of the fixed window is bounded independently of $X$ by rotating the lattice and counting points in a disk. This proves (10).

Consequently for every sufficiently small fixed $\epsilon>0$ we have

$$
 \int K(X,Y) g(Y)\,dY
 \lesssim_\epsilon
 \left(1+R^\epsilon 1_{\{\rho>R^{1/10}\}}\right)s
 + R^\epsilon\rho\sqrt{s/R}.
 \tag{11}
$$

In fact the first terms of (9) sum geometrically below one. When $\rho\le R^{1/10}$ the only loss there comes from $\gamma<R^{-1/10}$ and is absorbed by that geometric sum. Above one the sum is pointwise bounded using the bounded number of bands, absorbing the second term of (9) into its first. Below one use (10) and $g\le1$ to cap the second contribution in (9), using $\min(a+b,c)\le a+\min(b,c)$ for nonnegative quantities. Its sum costs at most

$$
 C_\epsilon R^\epsilon \rho\sum_{0<\gamma\le1}
 \min\left(\frac{s}{R\gamma},\gamma\right)
 \lesssim_\epsilon R^\epsilon\rho\sqrt{s/R}.
$$

This estimate contains no smoothing parameter and no inverse power of the outer mass.

## 4. All moments

Fix any $b>1+e$. If $A^b s_A$ were unbounded, take (4). In $J_T(f_A)$ for $A>T/16$ retain the smoothing from (3). For $T/16<A\le T$ the factor $(T/A)^b$ is bounded depending only on $b$. For $A>T$ the previous error estimate is unchanged. Thus all these annuli together give $o(1)$, since the smoothed kernel majorant applies to the entire tail and $\sum_{A>T/16}s_A\to0$.

For $A\le T/16$ apply (11) with $R=T$, $\rho=A$, $g=f_A$, and average $X$ against $f_T/s_T$. Choose $0<\epsilon<\min(1/20,e/4)$. For $A>M$ the first terms sum to $O(M^{-1/2})$, by (6) and $T^\epsilon\le A^{1/2}$ on $A>T^{1/10}$. The remaining terms sum even over all these inner scales to at most

$$
 C T^{-1/2+\epsilon}\sum_{A\le T/16} A^{(1-e)/2}
 \lesssim T^{-e/2+\epsilon}=o(1).
$$

For a bounded nonnegative input on any fixed annulus first normalize its supremum to at most one. In (11) the last term vanishes in the limit and the first gives the second estimate of (5), by scaling back. Thus (5) again contradicts (2). It follows that $s_A\lesssim_b A^{-b}$ for every fixed $b>1+e$. Taking $b>8$ gives the forbidden eighth moment. This proves the proposition.

## 5. From many orientations to a positive measure

An offset just translates a tiling. Recall the countability argument of G, Section 4. At a fixed spacing $a$ scale the tile to $S/a$ and use grid spacing one. For a fixed angle the integer fibers
$$
 F_x=\{j\in\mathbb Z^2:R_\theta(x+j)\in S/a\},
 \qquad x\in[0,1)^2,
$$
are finite almost everywhere and must satisfy $F_x\oplus\Lambda=\mathbb Z^2$ with unique representations. Conversely this condition almost everywhere suffices by testing all integer shifts. One such finite pattern gives density $1/|F_x|$ for $\Lambda$ on growing centered squares by counting up to boundary errors. Thus all patterns outside a null set have the same size $k=|S|/a^2$, a positive integer. In particular there are only countably many spacings. The full scaled lattice periodization also equals $k$ almost everywhere.

For each angle it suffices to satisfy all finite patterns occurring in positive measure. They form a countable family. Regard a finite pattern $F$ as the sum of its shift monomials in the rational Laurent polynomial ring in two variables. Fix one pattern $F_0$. The ideal generated by the differences $F-F_0$ is generated by finitely many of them by Noetherianity. The equation $F_0 1_\Lambda=1$ and the vanishing of these finitely many differences on $1_\Lambda$ suffice for every pattern. Thus, choosing one solution for every solvable finite list, there is a countable list of grid subsets covering all admissible angles at this spacing.

For each fixed subset the angle set is closed by local $L^1$ continuity of the periodization. On a disk of radius $M$ the contribution of sites $|j|>N$ has integral at most a constant depending on $M$ times the mass of the scaled tile outside radius $N-M$, by bounded overlap. This also proves closedness allowing the subset to vary, by passing to a coordinatewise convergent subsequence in the compact space of subsets. Thus if the theorem fails, some fixed scaled tile and fixed subset work throughout a closed set $E$ of positive angular measure.

Write $f$ for the scaled indicator. As in G, Section 3, let $u(j)$ be simultaneous subsequential limits of
$$
 \frac{|\Lambda_N\cap(\Lambda_N-j)|}{|\Lambda_N|},
 \qquad \Lambda_N=\Lambda\cap[-N,N]^2 .
$$
We have $0\le u\le1$, $u(0)=1$. Averaging the tiling over recenterings at elements of $\Lambda_N$ gives in the limit
$$
 \sum_j u(j)f(x-R_\theta j)=1
 \quad\text{for almost every }x,\quad\theta\in E.
$$
Indeed the recentered coefficients differ from those above by a vanishing boundary error at each fixed $j$, and the full grid sum is finite almost everywhere. The same argument applied on the integer grid to one valid pattern $F$ gives $\sum_{l\in F}u(j-l)=1$ for all $j$.

The sequence $u$ is the Fourier transform of a probability $\nu$ on $\mathbb T^2$, by taking a weak limit of the squared moduli of the exponential sums of $\Lambda_N$ divided by $|\Lambda_N|$, against normalized Haar measure. Averaging the last pattern identity over growing squares and using dominated convergence gives $k\nu(\{0\})=1$.

Take normalized angular measure $\mu$ and $h=1_E/\mu(E)$. Put
$$
 P=\int h(\theta)\sum_{j\ne0} u(j)\delta_{R_\theta j}\,d\mu(\theta).
$$
This satisfies $0\le P\le\|h\|_\infty B$ and $f+P*f=1$ by Fubini, using a Borel representative. For completeness, insert $j=0$ temporarily and use $u(j)=\int e^{2\pi i j\cdot\xi}\,d\nu(\xi)$. Poisson summation for $\psi(t+R_\theta j)e^{2\pi i j\cdot\xi}$ gives the sum over $\ell\in\mathbb Z^2$ of
$$
 e^{2\pi i t\cdot R_\theta(\ell-\xi)}
 \widehat\psi(R_\theta(\ell-\xi)).
$$
The absolute values admit a summable majorant uniform in $\theta$ and $\xi\in[0,1)^2$. For each $\ell-\xi\ne0$ angular integration against $h$ gives a limit zero uniformly in the direction of $t$. For smooth $h$ this follows by removing short arcs around the stationary points and integrating by parts off them. Approximation in angular $L^1$ then gives it for the indicated $h$. Dominated convergence leaves just $\nu(\{0\})\int\psi$, and removal of the origin subtracts $\psi(t)$, eventually zero. This proves (1) with $d=1/k$ and contradicts the proposition.

For the product assertion, Section 5 of G shows that the line periodicity theorem applied to slices, followed by the Skolem–Mahler–Lech argument for the periodized tile, places each translation factor in an affine lattice of spacing rationally proportional to its period. Rational density ratio then gives a common spacing. Conversely for a product on a square grid the periods must be integer multiples of the spacing, so the densities have rational ratio. The product constraint is closed under coordinatewise limits of the grid subsets, since two occupied corners of a rectangle on opposite ends of a diagonal force both other corners. An empty limit cannot tile. Thus the product angles at each spacing form a closed subset of the null set just proved. Taking the countable union completes the proof.

## 6. Arbitrary finite collections of tiles

**Theorem (several tiles).** Let $S_1,\ldots,S_l$ be any fixed finite list of measurable sets of positive finite area in the plane. Consider all level-one translational tilings by these sets in which every translation vector lies on the same square grid. Any tile type may be omitted, and the choice of types need not be periodic. The set of possible grid orientations is a countable union of closed null sets, even as the spacing, offset, site assignment and frequencies of tile types vary. At fixed spacing it is closed and null.

If several tiles occur at the same site, their pairwise intersections must have measure zero. Replace such groups by the unions of their types. There are only finitely many possible unions of pairwise almost disjoint types, so assume at most one tile per site.

### A finite system of equations

Consider a list of indicators $f_i$ of positive finite integral with equations

$$
 f_i+\sum_j P_{ij}*f_j=1 \quad\text{almost everywhere}.
 \tag{12}
$$

Suppose $0\le P_{ij}\le C B$ and that (1) holds for each $P_{ii}$, with its own positive constant. We claim this is impossible. No asymptotic assumption on off-diagonal entries is needed.

For the moment bound take $s_A=\sum_j\int f_{j,A}$, where the second index means restriction to the annulus. On any record sequence (4) pass to a subsequence with a fixed $i$ satisfying $s_{i,T}=\int f_{i,T}\ge s_T/l$. Choose $\phi$ with $\int\phi f_i>0$ and put $U=P_{ii}*f_{i,T}$. By (12), $U$ vanishes almost everywhere on the support set $\{f_i=1\}$, so

$$
 \int\phi U=\sum_j\int\phi U(P_{ij}*f_j).
$$

Divide by $s_{i,T}$. For each $j$ the correlation with a nonnegative test $g$ in place of $f_j$ is bounded by a constant times

$$
 s_{i,T}^{-1}\int\phi (B*f_{i,T})(B*g).
$$

In the first selection of Section 2 the normalized error estimates change by at most fixed factors, since $\|f_{j,A}\|_2\le\sqrt{s_A}$ and $s_{i,T}\ge s_T/l$. The tail after smoothing is bounded separately for each $j$ by the same kernel majorant. The limit for smooth $g$ uses (1) only for $P_{ii}$, with test $\phi(P_{ij}*g)$. Thus the limits of the two sides are $d_i\int\phi$ and $d_i\int\phi(1-f_i)$, where $d_i>0$ is the constant for $P_{ii}$. This contradiction gives (6) for the total $s_A$. The argument of Section 4 then applies with (11) for each $f_{j,A}$, bounded there by using its mass at most $s_A$. The same contradiction at every larger $b$ gives finite eighth moments for all the tiles.

Now $g=\sum_i |f_i(\cdot+h)-f_i|$ satisfies $g\le lC B*g$. It is integer-valued between zero and $l$, hence $g\le g^2\le l g$. With $m=\int g$, the translation argument of Section 1 uses $\|g\|_2^2\le lm$ in Plancherel and $g^2\ge g$ on the testing disk. The tail estimate gains at most a factor $l$ because the test factor is bounded by $l$. The contradiction is unchanged.

### Countably many site assignments suffice

For an admissible angle and spacing $a$, scale to unit spacing as above. The fibers are tuples $(F_{1,x},\ldots,F_{l,x})$ of finite patterns for $S_j/a$. With $\lambda_j$ the indicator of sites of type $j$, the pattern equation is

$$
 \sum_j F_{j,x}\lambda_j=\mathbf1
$$

in shift notation. Keep the patterns occurring on positive measure. The differences from a single retained row now generate a submodule of a finite free module over the same Laurent polynomial ring. This is Noetherian, so once again a finite list suffices. Choose one disjoint assignment solving each solvable finite list, independently of both angle and spacing.

Each chosen assignment can work at only one spacing. In fact fix a subsequence of growing centered integer squares on which the fractions of sites of each type converge to numbers $p_j$. Averaging a pattern equation on those squares gives $\sum_j p_j|F_{j,x}|=1$ since each fixed shift incurs a vanishing boundary error. Integrating over the unit cell gives

$$
 a^2=\sum_j p_j|S_j|.
$$

Thus there are only countably many admissible spacings despite the potentially variable type frequencies. Closedness at fixed spacing, also for a fixed assignment, follows as in Section 5 by finite-alphabet compactness and the sum of the tail bounds. If the theorem fails, a fixed disjoint assignment works on a closed positive-measure angular set $E$ at one fixed spacing.

### Recenter at one occupied site

Use the preceding sequence of squares $D_N$ and pass to a further subsequence so that for all $k\in\mathbb Z^2$ and all pairs the limits

$$
 c_{ij}(k)=\lim_N |D_N|^{-1}\sum_{a\in D_N}
 \lambda_i(a)\lambda_j(a+k)
$$

exist. Here $|D_N|$ is the number of sites. These are at most $\min(p_i,p_j)$ by the boundary estimate. Keep only types with $p_i>0$, at least one by the spacing formula. For each such $i$, average tilings recentered at the sites of type $i$ in $D_N$. For every $\theta\in E$ we obtain with $f_j=1_{S_j/a}$, using $a$ now for the spacing,

$$
 f_i(x)+\sum_j\sum_{k\ne0}\frac{c_{ij}(k)}{p_i}
 f_j(x-R_\theta k)=1 \quad\text{almost everywhere}.
$$

At zero shift disjointness of the site assignment isolates the single term. The passage to limits is justified for each angle by the full grid periodizations of all finitely many indicators, finite almost everywhere by integrability. The discarded types contribute zero in the limit.

Average the last identity against $h$ from Section 5. We obtain (12) with $P_{ij}$ the angular average of the nonzero sites weighted by $c_{ij}(k)/p_i$, dominated by $\|h\|_\infty B$. For the diagonal, $u_i(k)=c_{ii}(k)/p_i$ has a spectral probability $\nu_i$ by the same squared exponential sums as before. Its mass at zero is at least $p_i$. Indeed for any finite nonempty square $D$ of shifts, Cauchy–Schwarz for the average over $D_N$ gives

$$
 \frac1{|D|^2}\sum_{k,k'\in D}c_{ii}(k-k')
 =\lim_N \frac1{|D_N|}\sum_{z\in D_N}
 \left(\frac1{|D|}\sum_{k\in D}\lambda_i(z+k)\right)^2
 \ge p_i^2 .
$$

Divide by $p_i$ and let $D$ grow to extract $\nu_i(\{0\})$ by dominated convergence. The Poisson summation argument of Section 5 therefore gives (1) for $P_{ii}$ with a strictly positive constant. This contradicts the finite-system obstruction and proves the theorem.
