# The exact mean dimension of tight exponential frames on an interval

Let $A\ge1$. Consider all locally finite frequency multisets $\Lambda$ on the real line satisfying
$$
       \sum_{\lambda\in\Lambda}|\widehat u(\lambda)|^2
                   =A\int_0^1 |u(t)|^2\,dt,\qquad u\in L^2[0,1].
 \tag{1}
$$
Extend $u$ by zero, with transform kernel $e^{-2\pi ixt}$. Denote this space by $X_A$, with vague convergence of counting measures and the real translation action $\Lambda\mapsto\Lambda-t$.

**Theorem.** The space $X_A$ is compact and its topological mean dimension per unit time is
$$
                       \operatorname{mdim}(X_A)=\max(0,A-2).
$$

* Below two there is just the translation orbit of $A^{-1}\mathbf Z$.
* At two every frame is a union of two translates of $\mathbf Z$, allowing coincident copies.
* Above two the full mean dimension already occurs on a compact invariant family of uniformly separated simple configurations arbitrarily close, in bounded displacement, to translates of $A^{-1}\mathbf Z$.

More precisely let $a=A/2$. Up to overall sign every member is the real zero multiset of a unique normalized real entire function
$$
       F(z)=c e^{-2\pi i a z}+\overline c e^{2\pi i a z}+g(z),
       \qquad |c|=1 ,
 \tag{2}
$$
where $g$ is bounded on the line, with Fourier support in $[1-a,a-1]$ (empty for $a<1$). Conversely every such function with only real zeros gives a member. Here and below $g$ denotes the entire extension of the band-limited function. The norm of $g$ is bounded uniformly for fixed $A$ among the functions in this description.

For general finite-measure domains compare [Local finiteness below redundancy two](Rigidity.md). The present argument uses a band of vanishing frequencies and a real entire function. For related zero-set methods under pure point Fourier assumptions see [Olevskii and Ulanovskii](https://arxiv.org/abs/2009.12810). For the dynamical component see [Jin, Qiao and Tu, Theorem 1.8](https://arxiv.org/abs/2108.06315) on the mean dimension of Bernstein spaces. We handle the sign ambiguity in (2) directly.

## 1. Counting measures with a Fourier gap

Equation (1) is equivalent to the condition on the counting measure $\mu$ that it be translation bounded and
$$
                  \widehat\mu=A\delta_0\quad\text{on }(-1,1).
 \tag{3}
$$
Indeed test (1) with modulations of a fixed smooth function of nonzero integral supported in $(0,1)$. This gives a uniform bound on counts in every unit interval. Polarization then gives (3) on convolutions $u*\widetilde v$ with smooth $u,v$ compactly supported in $(0,1)$, where $\widetilde v(t)=\overline{v(-t)}$. These suffice by a partition of unity. On each sufficiently small subinterval of $(-1,1)$ translate a test into $(0,1)$ and approximate the compensating point mass by a smooth approximate identity there. Conversely (3) gives (1) on smooth compactly supported tests, hence everywhere by density and continuity of each coordinate. The uniform count bound gives vague precompactness by local extraction of lists, and all limits remain counting measures. The uniform bound allows passage to the limit against Schwartz functions, giving compactness.

Choose an integer staircase $N$ with distributional derivative $\mu$. Then $N(x)-Ax$ has oscillation bounded in terms of $A$. Indeed integrate $\psi*\mu=A$ over an interval with a fixed Schwartz function $\psi$ of integral one having Fourier support near zero. Translation by $t$ changes the count by $O_A(1+|t|)$. Since the derivative of the staircase discrepancy has a gap, its transform on $(-1,1)$ is a multiple of $\delta_0$. Subtracting a real constant $b$ gives
$$
                   D(x)=N(x)-Ax-b,\quad
           \|D\|_\infty\le C_A,\quad \widehat D=0\text{ on }(-1,1).
$$
Indeed $b$ is the convolution of the discrepancy with a fixed real $\psi$ as above.

## 2. Recovering the function

On the upper half-plane define a high-frequency Cauchy integral by
$$
 \Phi(x+iy)=(D*K_y)(x),\qquad
 \widehat K_y(\xi)=-2\pi i\,\chi(\xi)e^{-2\pi y\xi}
$$
where $\chi$ is smooth, zero for $\xi\le b_0$, one for $\xi\ge b_1$ and $0<b_0<b_1<1$. The answer is independent of these cutoffs by the gap. The kernels are Schwartz for $y>0$. Differentiating gives holomorphy, and for $y\ge1$
$$
             |\Phi(x+iy)|\le C_{A,\epsilon} e^{-2\pi(1-\epsilon)y}
             \qquad (0<\epsilon<1).
 \tag{4}
$$
Indeed take $b_0>1-\epsilon$ and bound the kernel's $L^1$ norm by the $L^1$ norms of its transform and the second derivative thereof, absorbing powers of $y$.

The upper half-plane kernel $(x+iy)^{-1}$ has transform $-2\pi i\mathbf1_{\xi>0}e^{-2\pi y\xi}$ by direct integration in frequency. In particular
$$
 \Im\Phi(x+iy)=-\pi(P_y*D)(x),\qquad
 \Phi'(z)=-\int_{\mathbb R}\frac{D(t)}{(z-t)^2}\,dt ,
 \tag{5}
$$
where $P_y(x)=y/(\pi(x^2+y^2))$. To justify removal of the cutoff, the differences of the kernels in both identities are integrable and have Fourier support compact in the gap. Their convolutions with $D$ vanish by inserting a Schwartz multiplier equal to one on that support and supported in the gap. For the imaginary part use that $D$ is real.

Integration by parts in (5) gives
$$
 \Phi'(z)=\lim_{R\to\infty}
       \int_{-R}^R\frac{d\mu(t)-A\,dt}{z-t}
       =\lim_{R\to\infty}\sum_{|\lambda|<R}\frac1{z-\lambda}+i\pi A ,
$$
using endpoints away from atoms. The symmetric sum converges locally uniformly away from its poles by bounded discrepancy and integration by parts in the tails (the symmetric Lebesgue tails converge there also).

Put $c=e^{-i\pi b}$ and define $F(z)=c\exp(-i\pi A z+\Phi(z))$ above the line. Its logarithmic derivative is the symmetric sum, which extends meromorphically with positive integer residues at the sites. Thus $F$ extends through each real interval, with precisely the prescribed zeros and orders, by integration after subtracting the pole terms. At a real nonsite its argument modulo $2\pi$ is $-\pi(b+Ax+D(x))=-\pi N(x)$ by (5). Reflection therefore gives a real entire function with no other zeros.

It is uniformly bounded on $|\Im z|\le1$. For $0<y<1$ take the real part of the integral of the logarithmic derivative along the vertical line, obtaining
$$
 \log|F(x+iy)|-\log|F(x+i)|
 =\frac12\sum_\lambda\log\frac{(x-\lambda)^2+y^2}{(x-\lambda)^2+1}\le0 .
$$
The tails converge absolutely and the bound at height one follows from (4). On subtracting the two outer exponentials in (2), estimate (4) and reflection bound the remainder for $|y|\ge1$ by
$$
          C_{A,\epsilon} e^{2\pi(a-1+\epsilon)|y|}.
$$
Here $-a\le a-1$ since $A\ge1$. This proves the asserted Fourier support. Explicitly test the transform against a smooth function compactly supported to the right of $a-1$, moving the integral of $g$ times its Fourier transform down to height $-Y$. Integration by parts gives rapid horizontal decay with polynomial losses in $Y$, absorbed by the strict exponential margin. Move upwards for the other side.

## 3. The converse and the topology

A bounded continuous $g$ with Fourier support in $[-w,w]$, $w\ge0$, extends to an entire function satisfying
$$
            |g(x+iy)|\le C_{\epsilon,w}\|g\|_\infty
                        e^{2\pi(w+\epsilon)|y|}.
$$
Convolve with the inverse transform of a smooth cutoff equal to one on a neighborhood of the band, supported in a slightly larger band. The translated kernel has the required $L^1$ estimate by the same two-derivative bound as above. The argument applies to derivatives as well.

Suppose (2) has only real zeros. All its real translates form a normal family, and each limit still has the displayed outer terms and only real zeros, by the strict frequency margin and Hurwitz's theorem. In particular the limit cannot be identically zero. This gives a uniform local count bound for the zeros, and upper and positive lower bounds for $|F|$ in each fixed horizontal strip away from uniformly small neighborhoods of the zeros. Otherwise translate a violating sequence and pass to a limit, using conservation of the number of zeros on discs whose boundaries miss the limit zeros. Here the constants may depend on the function. In either high half-plane the outer term dominates. In the upper one
$$
     F'/F=-i\pi A+O_\epsilon(e^{-2\pi(1-\epsilon)y}),
$$
and in the lower one the conjugate estimate holds.

Let $h$ be the Fourier transform of a smooth function supported in a compact subset of $(-1,1)$. Integrate $h F'/F$ on a rectangle at heights $\pm Y$. Its vertical sides may tend to infinity through abscissae a fixed distance from the zeros by the local count bound. The side integrals disappear for fixed $Y$ by rapid horizontal decay and the preceding estimates. By residues the bottom integral from left to right minus the corresponding top integral equals $2\pi i\sum_\lambda h(\lambda)$. As $Y\to\infty$ the errors vanish by the strict support margin and the constant terms give $2\pi i A\int h$. This proves (3).

Two such functions with the same zero multiset have a constant quotient. Indeed their quotient is entire and bounded high in both half-planes, and in the intervening strip it is bounded along the same sequence of vertical sides by the lower bound for the denominator. Apply the maximum principle and Liouville's theorem. The constant is real and has modulus one by the outer normalization. Uniqueness of the decomposition follows by the separated frequencies.

Take the parameters $(c,g)$ modulo simultaneous sign with the topology of local uniform convergence. The uniform bound of §2 and the extension estimate give compactness of the parameter space with only real zeros. Fourier support persists by uniform boundedness on the line and the zero condition by Hurwitz. Taking zeros is continuous into the vague topology by local convergence with multiplicities. We have proved a homeomorphism onto $X_A$. Translation by $t$ acts on parameters by
$$
                  (c,g)\mapsto(ce^{-2\pi iat},g(\cdot+t)).
$$

If $A<2$ only the outer pair is present, giving the single lattice orbit. For $A=2$, $g$ is a real constant because a bounded function with transform supported at zero is constant. The condition that all zeros be real is exactly $|g|\le2$, as follows by solving the quadratic in $e^{2\pi i z}$. This gives the two translates including the double-root case. Both actions are isometric for a compatible metric and have mean dimension zero.

## 4. The dimension above the threshold

Suppose $w=a-1>0$. We give the argument using width dimension. For a compatible metric $d$ on a compact flow use $d_T(x,y)=\max_{0\le t\le T}d(t x,t y)$ with $t x$ denoting translation. The width dimension at scale $\epsilon$ is the least dimension of a compact polyhedron admitting a continuous map **from** the space with fibres of $d_T$-diameter less than $\epsilon$. Take the upper limit of this number divided by $T$ as $T\to\infty$, then let $\epsilon$ decrease to zero. This gives mean dimension. The equivalent definition using only integral times follows from uniform continuity for $0\le t\le1$. See [Jin, Qiao and Tu, §§2–4](https://arxiv.org/abs/2108.06315).

**Upper bound.** Fix $s>2w$ and record $c$ and all samples $g(j/s)$ in $[-L,T+L]$, modulo simultaneous sign. The target is contained in the quotient of a circle times a box by simultaneous sign, a compact polyhedron of dimension at most $1+s(T+2L)+1$. Indeed it is a box bundle over a circle with gluing by reflection through the origin, admitting a finite triangulation.

For each $\epsilon$ a fixed $L$ suffices to make all fibres have diameter less than $\epsilon$ for every $T$. Otherwise choose violating pairs with $L$ tending to infinity, orient them to agree on the recorded data, and translate to an instant witnessing separation. Take limits of the translated functions and of the sampling offsets modulo $1/s$. The limit parameters have the same outer coefficient and the same samples on a whole translate of $s^{-1}\mathbf Z$. These samples determine the function. After translating the grid to the origin they give, up to normalization, the Fourier coefficients of the periodization of its distributional transform with period $s$. The supports of different copies are separated since $2w<s$. Hence the parameters agree, contradicting separation. This proves an upper bound $2w$ by letting $s$ decrease.

**Lower bound.** For every real continuous $g$ of norm at most one with transform supported in $[-w,w]$, and every $|c|=1$, replace $g$ in (2) by $\eta g$ with a common small $\eta>0$. Each resulting function has only simple real zeros, one very near each zero of the outer cosine. To see this, take disjoint discs of fixed small radius about those zeros. Outside them the modulus of the cosine pair is at least a positive constant times $e^{2\pi a|y|}$ by periodicity and dominance at large heights. The extension bound with $w+\epsilon<a$ makes the perturbation strictly smaller there for sufficiently small $\eta$. Rouché's theorem gives one zero per disc, real by reflection. The radius may be chosen arbitrarily small. All these configurations together form a compact invariant subsystem.

Fix $c=1$ at time zero. The width dimension of this subsystem dominates that of the unit ball of real signals of bandwidth $[-w,w]$ at a corresponding scale. Indeed for any desired signal precision in a compatible local uniform metric, sufficiently close configurations with identical outer coefficient have signals that close, uniformly in the common coefficient. This follows by compactness and the uniqueness modulo sign, since the representative with the specified coefficient is unique. For pairs starting with $c=1$ the coefficients agree throughout $[0,T]$, so the same comparison holds in the orbit metrics independently of $T$. Restricting any small-fibre map to this initial slice proves the comparison. The signal ball has mean dimension $2w$ by [Jin, Qiao and Tu, Theorem 1.8](https://arxiv.org/abs/2108.06315). This gives the lower bound, and $2w=A-2$ as asserted.
