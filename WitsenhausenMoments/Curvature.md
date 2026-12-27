# Strict curvature under dilation

Use the [benchmark notation](README.md). For every optimal state $S$,

$$
\left.\frac{d^2}{dt^2}L(tS)\right|_{t=1}>0.
$$

Here the receiver is refitted at each $t$. This statement concerns one direction in the sender space.

## Regularity

Rounding both variables to the nearest multiple of seven costs at most $49/100+4E[Z^2{\bf1}_{|Z|\ge3.5}]<0.53$ by the Gaussian tail bound. Indeed a decoding error requires $|Z|\ge3.5$ and is at most $2|Z|$. Hence an optimum has $\|S\|_2\le10$. Its fitted receiver grows at most linearly by the posterior estimate below. The sender must minimize its continuous coercive conditional loss almost everywhere, since a strictly improving rational alternative on a positive-measure set would lower cost. Comparing with action zero gives $|S|\le2|X|+K$ for a finite constant $K$.

For bounded $H=H(X)$ put $U=tS+bH$ near $(t,b)=(1,0)$. Let $p(y)=E\phi(y-U)$ temporarily. Uniformly in these parameters at least half the mass lies in a fixed $[-D,D]$. Under the posterior given $U+Z=y$,

$$
E[e^{Z^2/4}\mid y]\le2e^{(|y|+D)^2/2}.
$$

This follows by bounding the numerator by the peak Gaussian density and the denominator from below on the fixed interval. Splitting the conditional tail at $2(|y|+D+1)$ gives conditional absolute moments of order $j$ bounded by $K_j(1+|y|)^j$. This also bounds moments of $U$ and $S$ since $U=y-Z$ and $t$ stays away from zero. The estimate for $U=S$ uses only its second moment and justifies the earlier growth claim.

Derivatives of the density and posterior numerator in $y,t,b$, divided by the density, are such polynomially bounded posterior averages. The density itself has a uniform Gaussian upper tail by splitting at $|U|=|y|/2$. Thus the integrated fitted loss is twice continuously differentiable by domination, and the same holds for the derivatives used below. The derivative of the fitted receiver contributes zero to the first variation by conditioning. These estimates also give continuity of dilation curvature along almost surely converging states with a common linear envelope in $|X|$, even for varying $t$ near one, by pointwise convergence of the differentiated Gaussian integrals.

## A null direction would impose a differential equation

Write $p_t$ for the density of $tS+Z$, $w_t=p_t'/p_t$, and $h_t(y)=y+w_t(y)$. Primes denote spatial derivatives. With $G$ denoting standard Gaussian convolution, integration by parts yields

$$
R_t(s)=E(s-h_t(s+Z))^2=Gq_t(s),\qquad q_t=1+2w_t'+w_t^2.
$$

At one, omit subscripts and use dots for parameter derivatives. The first variation in $H$ at $tS$ is

$$
E H[2a(tS-X)+R_t'(tS)].
$$

At one the bracket vanishes almost surely. Hence $X=S+R'(S)/(2a)$ and the law of $S$ cannot have atoms. Suppose dilation curvature vanished. The Hessian in $(t,b)$ is positive semidefinite at a minimum, so the mixed derivative must vanish for every bounded $H$. Consequently

$$
2aS+\dot R'(S)+S R''(S)=0.
$$

Gaussian convolution of polynomially bounded functions extends to an entire function. The nonatomic law supplies an accumulation point in a bounded interval, so the equation holds for every real argument. Integration gives $\dot R+sR'-R=-as^2+\text{constant}$. Since $sR'=G(yq'-q'')$ and $G(y^2)=s^2+1$, injectivity gives

$$
\dot q+yq'-q''-q=-ay^2+\text{constant}.
$$

For injectivity, the Fourier multiplier is nowhere zero, so one may divide on each compactly supported smooth test function in frequency space. All functions here are tempered.

Differentiating $p_t$ gives $\dot p=-(yp)'-p''$, hence $\dot w=-w-yw'-w''-2ww'$. Substitution makes the left side

$$
-4w'''-6(w')^2-8ww''-6w'-3w^2-4w^2w'-1.
$$

## Complex zeros force a Gaussian

The density $p$ is entire with modulus bounded by $e^{(\operatorname{Im} y)^2/2}/\sqrt{2\pi}$. The last identity therefore continues meromorphically. At any zero of multiplicity $m$ write $w=m/z+c+O(z)$ in the local coordinate. The coefficients of $z^{-4}$ and $z^{-3}$ must vanish. They are

$$
2m(2m-3)(m-4),\qquad 8m(m-2)c.
$$

Thus every zero has multiplicity four and $c=0$. There is an entire fourth root $r=p^{1/4}$ positive on the real line, by integrating $w/4$ and exponentiating since all residues are integers. Its zeros are simple, and $c=0$ implies $r''=0$ there by expanding $4r'/r$. Thus $r''/r$ is entire.

Here are details that force this quotient to be polynomial. Jensen's formula bounds the zero count in radius $R$ by $O(R^2)$, using radius $2R$ and $r(0)>0$. By [Hadamard factorization, Theorem 9.1](https://math.berkeley.edu/~ltomczak/notes/Mich2022/AnaNT_Notes.pdf#page=41),

$$
r'/r=P_2'(z)+\sum_j\frac{z^2}{z_j^2(z-z_j)},\qquad \deg P_2\le2
$$

for the zeros $z_j$ of $r$. Choose a radius in $[R,2R]$ at distance at least $R^{-2}$ from all zero moduli up to $4R$. The excluded length is bounded independently of $R$. On that circle the inner terms and their derivatives sum to at most a fixed polynomial in $R$ by the count, the distance bound and the positive minimum distance of zeros from zero. The outer terms and derivatives are bounded in sum by $O(R^2\sum_j|z_j|^{-3})$, finite by dyadic summation. Thus $(r'/r)'+(r'/r)^2$ is polynomially bounded on these circles and hence everywhere by maximum modulus. Cauchy's estimates make it polynomial. On the real line $w=O(1+|y|)$ and $w'=h'-1=O(1+y^2)$, so

$$
r''=(Ay^2+By+C)r
$$

with real coefficients local to this equation.

Both $r$ and $r'$ decay at least as fast as a Gaussian times a polynomial. A potential at most $-1$ on a half-line is impossible for a positive decaying solution by concavity, and a constant potential admits no nonzero solution decaying at both ends. Thus $A>0$. Complete the square to write the potential as $A(y-d)^2+e$. Integrating the equation against $g=e^{-\sqrt A(y-d)^2/2}$ and integrating by parts gives $(e+\sqrt A)\int rg=0$. Hence the Wronskian of $r,g$ is constant and vanishes at infinity. They are proportional.

It follows that $p$ is Gaussian and so is $S$ by division of characteristic functions. For a Gaussian state of standard deviation $s$, effort is at least $(5-s)^2/25$ and fitted loss equals $s^2/(1+s^2)$. If $s\le1$ effort alone is at least $0.64$. If $1<s<2$ the sum exceeds $0.36+0.5$. For $s\ge2$ fitted loss alone is at least $0.8$. Each contradicts the rounding bound. This proves strict curvature.

**Uniform consequence.** Among centered monotone states with a common linear envelope, curvature at one is bounded away from zero sufficiently close to the optimum. Otherwise monotone subsequence selection as in the [joint formula](README.md), followed by domination and curvature continuity, gives an optimum with zero curvature. The same conclusion holds with a common subgaussian tail bound in place of the envelope, since the domination argument only needs this tail bound and convergence in law of the states for the fitted part. For the effort part the second derivative is $2aP$.
