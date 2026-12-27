# Low-energy spectral windows and transport on the infinite bond cluster

Let $d\ge2$, $p_c(d)<p<1$, and let $\mathcal C$ denote the unique infinite cluster of Bernoulli bond percolation on $\mathbb Z^d$. We use the positive combinatorial Laplacian on counting measure,
$$
 Hu(x)=\sum_{y\sim x}(u(x)-u(y)),
$$
where the sum runs over open bonds. Write $P_I=1_I(H)$. Balls use Euclidean distance.

## Results

Fix $0<\delta<1/4$, put $\eta=E^{1/2-\delta}$ and let $E$ decrease to zero. Almost surely, for all sufficiently small $E$, all intervals $I\subset [E,2E]$ of length at most $E\eta$, all $x\in\mathcal C$ with $|x|\le E^{-2}$, and $1\le R\le E^{-1}$,
$$
 \langle\delta_x,P_I\delta_x\rangle\le C E^{d/2}\eta,\qquad
 \|1_{B_R(x)}P_I\|^2\le C(1+R\sqrt E)\eta. \tag{1}
$$
The second estimate controls all superpositions in a spectral window. In particular any normalized eigenfunction with eigenvalue in $[E,2E]$ has at most $O(E^\delta)$ mass in any such ball of radius $E^{-1+2\delta}$. It also applies to spectral subspaces with no eigenvectors.

At every fixed $o\in\mathcal C$, put
$$
 M_s(T)=\frac1T\int_0^T\sum_{x\in\mathcal C}|x-o|^s
 |(e^{-itH}\delta_o)(x)|^2\,dt.
$$
For every $s>d/2$ we obtain
$$
 \liminf_{T\to\infty}\frac{\log M_s(T)}{\log T}\ge\frac{2s-d}{3}. \tag{2}
$$
These statements rule out bounded dynamical moments at these orders. Pure point spectrum alone gives tightness without a specified rate and is compatible with such moment growth. The recent [high-dimensional quantum percolation preprint](https://hexagonmath.org/pdf/2612.03331v3) treats site percolation and adjacency in its percolation corollary. Here the almost sure pure point question for the bond Laplacian remains open.

The method compares two products of a single Gaussian transform. Both comparisons are needed to transfer the full spectral window. For related dispersive approaches to localization lengths in continuum media see [Duerinckx and Gloria](https://arxiv.org/abs/2304.14046).

## Paired heat comparisons

Let $\theta=\mathbb P(0\in\mathcal C)$ and let $G_t$ be the continuum homogenized Gaussian of [Dario and Gu, Theorem 1 and Proposition A.7](https://arxiv.org/pdf/1909.10439), with Fourier multiplier $\exp(-\kappa t|\xi|^2)$ for some $\kappa>0$. Put $h=1/E$, $A=e^{-hH}$ and let $B$ denote convolution by $G_h$ on $L^2(\mathbb R^d)$. Set
$$
 Ju(z)=\theta^{-1/2}\sum_{y\in\mathcal C}G_{h/2}(z-y)u(y).
$$
The transform and its adjoint have uniformly bounded norms by the Schur test, since Gaussian lattice sums are bounded for $h\ge1$. Direct integration and completing the square give
$$
 (J^*J)(x,y)=\theta^{-1}G_h(x-y),\qquad
 (JJ^*)(z,w)=G_h(z-w)\theta^{-1}
 \sum_{y\in\mathcal C}G_{h/4}\big(y-(z+w)/2\big).
$$
Write $Q_r$ for restriction by multiplication by the indicator of the origin ball of radius $r$ in the appropriate space. Almost surely for all large $h$,
$$
 \|(A-J^*J)Q_{3h^3}\|+\|(B-JJ^*)Q_{3h^3}\|
 \le C\eta . \tag{3}
$$
In addition each row of $A-J^*J$ indexed by $|x|\le 3h^3$ has $\ell^2$ norm at most $C h^{-d/4}\eta$.

Here are details on uniformity. Use the cited results with exponent loss $\delta/2$. The random time thresholds have stretched exponential tails. The union bound over the lattice ball of radius $10(2^{j+1})^3$ and Borel–Cantelli ensure that eventually all relevant thresholds there are at most $2^j/4$, sufficient for $2^j\le h<2^{j+1}$. Theorem 1 bounds the discrete kernel difference for $|x-y|\le h$ when the input vertex is in the stated ball by
$$
 C\eta h^{-d/2}\exp(-|x-y|^2/(Ch)).
$$
Beyond that range the heat kernel has a uniform exponential bound in $|x-y|$. Indeed conjugate the semigroup by $e^{a f}$ for bounded one-Lipschitz $f$ in lattice distance. The real part of the conjugated generator $-H$ is bounded above by $2d(\cosh a-1)$ in quadratic form, by pairing opposite orientations. Taking truncated distance from $y$ gives the kernel bound $\exp(2dh(\cosh a-1)-a|x-y|)$ and a small fixed $a>0$ suffices. These estimates give the first norm and row bounds by summation and symmetry. For the second norm use Proposition A.7, equation (A.13), at time $h/4$ for midpoints within radius $5h^3$. Rounding to the nearest lattice point costs $O(h^{-1/2})$ by the summed Gaussian gradient bound. The remaining kernel tail is exponentially small by the distance between its arguments and uniform boundedness of the lattice sum. This proves (3).

## Transfer and a Fourier slab estimate

Take a unit vector $u=P_Iu$ and $a=e^{-h\lambda}$ with $\lambda\in I$. Then $e^{-2}\le a\le e^{-1}$ and $\|(A-a)u\|\le\eta$. Multiply by a cutoff $\chi$ equal to one in the ball of radius $h^3$, supported within radius $2h^3$, with Lipschitz constant $2h^{-3}$. The commutator with $A$ has norm at most $4dh^{-2}$ by the Schur test since the expected number of random walk jumps by time $h$ is at most $2dh$ from every vertex. Put $v=\chi u$, $w=Jv$. Thus
$$
 \|(J^*J-a)v\|\le C\eta,\qquad
 \|(B-a)w\|\le C\eta,\qquad \|w\|\le C. \tag{4}
$$
Indeed $w$ outside radius $3h^3$ has exponentially small norm by Gaussian decay, and $JJ^*w=J(J^*J)v$.

Dilate $w$ to $W(z)=h^{d/4}w(\sqrt h z)$, so that the multiplier in (4) becomes $m(\xi)=e^{-\kappa|\xi|^2}$. By Plancherel,
$$
 \int \big(1+|m-a|^2/\eta^2\big)|\widehat W|^2\le C.
$$
The convolution $U=G_{1/2}*W$ obeys
$$
 \|U\|_\infty^2\le C\eta,\qquad
 \int_{B_r(z)}|W|^2\le C(r\eta+\eta^2). \tag{5}
$$
For the first inequality apply Cauchy–Schwarz in Fourier space, since $\int m/(1+|m-a|^2/\eta^2)\le C\eta$ by radial integration near $m=a$ and Gaussian decay elsewhere. For the second choose a fixed compact annulus containing every possible level sphere strictly inside. Outside the annulus the squared Fourier norm is $O(\eta^2)$. Partition the annulus into at most $2d$ pieces according to the coordinate of largest absolute value and its sign. On a piece with chosen coordinate $j$, $|\partial_jm|$ is bounded below, so the integral of $(1+|m-a|^2/\eta^2)^{-1}$ along any line in direction $j$ on that piece is $O(\eta)$ by monotonicity on the signed half-line. Cauchy–Schwarz in this coordinate and Plancherel in the others bound the squared norm of the corresponding inverse transform on every slice of constant $z_j$ by $C\eta$. Integrate over a slab of width $2r$ and sum the finitely many pieces.

Now $(J^*w)(y)=\theta^{-1/2}h^{-d/4}U(y/\sqrt h)$. Its squared norm in $B_R(x)$ is at most $C(1+R/\sqrt h)\eta$. Indeed Jensen's inequality bounds $|U|^2$ by $G_{1/2}*|W|^2$. Summing this Gaussian over the scaled sampling points with weight $h^{-d/2}$ yields a bound $C\exp(-c\,\operatorname{dist}(z,B_{R/\sqrt h}(x/\sqrt h))^2)$ at each integration point $z$. Apply (5) on successive unit enlargements of this ball. By (4) we can replace $J^*w$ by $av$ at norm cost $C\eta$. On the indicated balls $v=u$, proving the second inequality of (1).

For the diagonal estimate the row bound in (3) gives $|(J^*w)(x)-(Av)(x)|\le C h^{-d/4}\eta$. Replacing $v$ by $u$ in $Av$ costs exponentially little by the remote cutoff. Moreover
$$
 |((A-a)u)(x)|\le\eta\|P_I\delta_x\|\le C\eta h^{-d/4}
$$
since $P_I\le e^2 A$ by the spectral theorem and the diagonal heat estimate applies. The first bound in (5) now gives $|u(x)|\le C h^{-d/4}\sqrt\eta$. Taking the supremum over unit vectors proves (1).

## From narrow windows to unfiltered motion

Let $T=(E\eta)^{-1}$ and $R=E^{-1+2\delta}$. Put $Q=1_{B_R(o)}$. For any $f$ spectrally supported in $[E,2E]$,
$$
 \frac1T\int_{T/4}^{3T/4}\|Qe^{-itH}f\|^2\,dt
 \le C E^\delta\|f\|^2.
$$
Indeed majorize the interval indicator by $b(t/T)$ for a nonnegative Schwartz function $b$ with compact Fourier support, obtained by squaring and rescaling a real band-limited function nonzero at zero. Split $f$ by disjoint intervals of length at most $1/T$, using a regular grid. After integration only boundedly many neighboring intervals interact per interval by Fourier support. This follows directly from the spectral theorem, expanding $Q$ over its finite set of sites. Cauchy–Schwarz bounds the sum by a constant times the diagonal terms, each controlled by (1) since evolution preserves the spectral window.

Fix a nonzero smooth cutoff $\psi$ compactly supported in $(1,2)$ and set $f=\psi(H/E)\delta_o$. The diagonal heat asymptotic gives $\|f\|^2\asymp E^{d/2}$. Indeed for the spectral measure $\mu_o$ at $o$, the rescaled measures $E^{-d/2}\mu_o(E\,du)$ have Laplace transforms converging at every $t>0$ to $c t^{-d/2}$ with $c>0$. After weighting by $e^{-u}$ and mapping by $u\mapsto e^{-u}$, all nonnegative integer moments converge on $[0,1]$. Polynomial approximation gives weak convergence there to the correspondingly weighted image of $c u^{d/2-1}du/\Gamma(d/2)$, proving the claim.

Consequently the average on the same interval with $1-Q$ in place of $Q$ is at least $c' E^{d/2}$. Write the filtered motion as the time convolution of the unfiltered motion with $E k(E t)$, where $k$ is a fixed Schwartz function by Fourier inversion. At times in the middle interval the contribution from outside $[0,T]$ has norm $O_N((ET)^{-N})$ for every $N$. Since $ET=1/\eta$, this is negligible for sufficiently large $N$. Young's convolution inequality applied after projection by $1-Q$ gives
$$
 \frac1T\int_0^T\|(1-Q)e^{-itH}\delta_o\|^2\,dt\ge c'' E^{d/2}.
$$
Multiplying by $R^s$ and letting $\delta$ decrease to zero through a countable sequence proves (2), since $T=E^{-3/2+\delta}$ ranges over all sufficiently large times.

The window bound also forces the largest atom within a dyadic band to carry at most a fraction $O(E^{1/2-\delta})$ of its local mass at any fixed site. A purely atomic measure could still distribute that mass over sufficiently many smaller atoms. Establishing escape of a fixed positive amount of mass, or excluding it, requires additional control.

## A matching local law on shrinking windows

In fact, uniformly for $1\le l\le2$ and $|x|\le E^{-2}$ in the cluster,
$$
 \mu_x([lE,(l+\eta)E])=
 E^{d/2}\eta\left(\frac{\theta^{-1}G_1(0)}{\Gamma(d/2)}l^{d/2-1}+o(1)\right). \tag{6}
$$
Here $\mu_x$ is the spectral measure of $\delta_x$. The upper bounds above extend to windows in $[E/2,3E]$ by the identical argument with the compact range of $a$ enlarged.

Keep $\eta$ as before and use (3) and its row version with loss $\delta/2$ in place of $\delta$, giving error $\epsilon=E^{1/2-\delta/2}=o(\eta)$. Set $m_0=E^{d/4}$, $u=A\delta_x$, $w=J\delta_x$. Both vectors have norm $O(m_0)$ by the diagonal heat bound and Gaussian summation, and $\|u-J^*w\|\le C\epsilon m_0$. Fix $z=e^{-l}+\eta b+i\eta c$ with $b\in\mathbb R$ and $c>0$, and denote the resolvents at $z$ by $R_A,R_B$ with convention $(A-z)^{-1}$. Then
$$
 \|R_A^*u\|+\|R_B w\|\le C_{b,c}m_0/\sqrt\eta.
$$
For $A$ split the heat spectral coordinate into intervals of width $\eta$ near $e^{-l}$, using (1) on the bounded number of energy windows required per interval and summing inverse squares of distances in window units. Outside this neighborhood use the norm bound for $u$. For $B$ the corresponding spectral density at $w$ is $O(m_0^2)$ on compact subsets of $(0,1)$ by Gaussian Fourier transformation.

Let $L$ be the cutoff $\chi$ used in (4). We have
$$
 \|A L J^* - L J^* B\|\le C\epsilon.
$$
Indeed commute $A$ past $L$, replace $L A$ by $L J^*J$ using the adjoint of (3), and replace $JJ^*$ by $B$ after $LJ^*$. This last step uses (3) on the left up to radius $3h^3$, with the remaining tail exponentially small by Gaussian decay. Put $K=LJ^*$. Thus
$$
 R_A K-K R_B=R_A(KB-AK)R_B .
$$
Taking the matrix element between $u$ and $w$ gives
$$
 \langle u,R_Au\rangle=\langle w,B R_B w\rangle+o(m_0^2).
$$
Indeed $\|u-Kw\|=O(\epsilon m_0)$ and $\|K^*u-Bw\|=O(\epsilon m_0)$ by (3), since $w$ and $J^*w$ have exponentially small tails outside the inner cutoff. The two replacements cost $O(m_0^2\epsilon/\sqrt\eta)$ and the resolvent identity costs $O(m_0^2\epsilon/\eta)$.

In the heat coordinate $s=e^{-r}$, where $r$ denotes energy in units of $E$, the left scalar is the Cauchy transform of the pushforward of $e^{-2r}d\mu_x(Er)$. On the right the Fourier multiplier of $B$ is $s=e^{-h\kappa|\xi|^2}$ and the squared Fourier modulus of $w$ is $\theta^{-1}(2\pi)^{-d}s$. Thus by polar integration the right measure is the pushforward of
$$
 m_0^2 e^{-2r} C_* r^{d/2-1}\,dr,\qquad
 C_*=\theta^{-1}G_1(0)/\Gamma(d/2).
$$
The constant follows also by integrating the single Gaussian multiplier before inserting the factor $B$.

For precision take any sequence $E\downarrow0$ with $l\to l_0\in[1,2]$, allowing $x$ to vary. Push each heat measure further by $q=(s-e^{-l})/\eta$ and divide by $m_0^2\eta$. Taking imaginary parts in the scalar comparison and dividing by $m_0^2$ shows agreement up to $o(1)$ against every kernel $c/((q-b)^2+c^2)$. The right rescaled measures converge locally to constant density $C_* e^{-l_0}l_0^{d/2-1}$ by change of variables. Both rescaled measures have uniformly bounded mass on unit intervals for $|q|\le c_0/\eta$ with $c_0>0$ sufficiently small, by (1) and the explicit density. Their total mass is $O(1/\eta)$, so tails beyond that range contribute $O(\eta)$ to each kernel test. Between a fixed large radius $M$ and $c_0/\eta$ the tails cost $O_{b,c}(1/M)$.

Consequently every vague subsequential limit on the left has the same Poisson integrals as the constant density. Local mass bounds ensure such subsequences exist. Equality of the limits follows by integrating the Poisson tests in $b$ against a continuous compactly supported function and sending $c$ to zero, using the unit interval bound for tails. The desired interval in $q$ tends to $[-e^{-l_0},0]$, whose endpoints have zero limiting mass. Undoing the weight $e^{-2r}$ gives (6) and the sequence argument gives uniformity. This resolution still allows much finer atomic structure.

