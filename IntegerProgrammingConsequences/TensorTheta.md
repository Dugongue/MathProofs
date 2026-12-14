# A normal transition for theta series of tensor powers

For a Euclidean lattice $L$ of rank $n$ write

$$
\Theta_L(t)=\sum_{x\in L}e^{-\pi\|x\|^2/t^2},\qquad t>0.
$$

Equip $L^{\otimes m}$ with the Hilbert tensor metric. Its rank is $n^m$. We study the log theta series per dimension

$$
F_m(a)=n^{-m}\log\Theta_{L^{\otimes m}}(e^a).
$$

Let $A$ have the empirical distribution of the **logarithms of the normalized covolumes** of the Harder–Narasimhan blocks of $L$, each repeated according to its rank. These are negatives of the usual arithmetic slopes. Put $\mu=\mathbb EA=n^{-1}\log\det L$ and $\sigma^2=\operatorname{Var}A$. A lattice is semistable when every nonzero sublattice has normalized covolume at least that of the whole lattice. This is equivalent to $\sigma=0$.

**Theorem.** Suppose $L$ is not semistable. Put $\gamma=\mathbb E[(A-\mu)^3]/\sigma^3$. With $\varphi,\Phi$ the standard normal density and distribution function, respectively, one has **uniformly for all real $z$**

$$
\boxed{
F_m(m\mu+\sigma\sqrt m\,z)
=\sigma\sqrt m\big(\varphi(z)+z\Phi(z)\big)
+\frac{\sigma\gamma}{6}z\varphi(z)
+O_L(m^{-1/2}).
}
\tag{1}
$$

At the same scale $t=\exp(m\mu+\sigma\sqrt m\,z)$, draw $X$ from the discrete Gaussian on $L^{\otimes m}$ with weights $e^{-\pi\|X\|^2/t^2}$. Then for fixed $z$,

$$
\frac{2\pi\|X\|^2}{t^2n^m}\longrightarrow\Phi(z)
$$

in expectation and in probability, with exponentially small deviation probabilities in $n^m$ for every fixed positive deviation.

Thus every unimodular lattice has the following dichotomy at width one.

* For stable $L$, $\log\Theta_{L^{\otimes m}}(1)=O(n^m)$ with a universal constant.
* For unstable $L$,

$$
\log\Theta_{L^{\otimes m}}(1)
=n^m\left(\sigma\sqrt{\frac m{2\pi}}+O_L(m^{-1/2})\right).
$$

This gives a theta-series criterion for stability through tensor powers. The expansion includes lattices with arithmetic progressions of slopes, where a distribution-function expansion generally requires a periodic correction.

The proof combines the tensor semistability theorem of [Chen and Yuan](https://arxiv.org/abs/2611.28474) with the flat-torus logarithmic Sobolev inequality of [Letwin, Reis and Rothvoss](https://arxiv.org/abs/2610.29238), Corollary 1.5. These preprint results are mathematical inputs. The initial geometric estimate can also be obtained from the stable covering theorem in their [integer programming paper](https://hexagonmath.org/2612.01564v1). We first give a dimension-free localization estimate that applies without tensor powers.

## 1. A local error bound for every lattice

For an arbitrary rank-$N$ lattice $D$, let $a_1,\ldots,a_N$ be its log normalized block covolumes with multiplicities. Then for all $a\in\mathbb R$,

$$
0\le \log\Theta_D(e^a)-\sum_{i=1}^N(a-a_i)_+
\le C\sum_{i=1}^N \exp\!\left(-c\, e^{2|a-a_i|}\right).
\tag{2}
$$

The constants $C,c>0$ are absolute. Thus the error is localized near the scales of the blocks even when their total number is large.

**The stable case.** Let $D$ be stable, meaning semistable of covolume one. Its dual is stable too. Indeed a primitive dual sublattice is the dual of a projection of $D$, and that projection's covolume is the reciprocal of the covolume of its kernel lattice. A stable rank-$N$ lattice has covering radius at most $C_0\sqrt N$ by the stable covering theorem for the Euclidean ball. Hence $\Theta_D(1)\le e^{C_1N}$. For example, partition space into translated Voronoi cells. For $y$ in the cell of $x\in D$,

$$
\|x\|^2\ge\tfrac12\|y\|^2-C_0^2N.
$$

Integrate the resulting Gaussian majorant over the cells of volume one.

On the unit-volume torus modulo $D^*$ take the positive heat kernel

$$
h_s(y)=\sum_{v\in D}e^{-\pi s\|v\|^2}e^{2\pi i\langle v,y\rangle},\qquad s>0 .
$$

Positivity follows from the periodized Gaussian formula. It has integral one and $\partial_s h_s=\Delta h_s/(4\pi)$. Put $M(s)=\int h_s^2=\Theta_D((2s)^{-1/2})$. The log-Sobolev inequality cited above gives

$$
M\log M\le\operatorname{Ent}(h_s^2)
\le C_2\int\|\nabla h_s\|^2 .
$$

For the first inequality, under density $h_s^2/M$ the mean of $1/h_s$ equals $1/M$. Jensen gives mean $\log h_s\ge\log M$ under this same density. Substituting in the entropy proves the bound. By integration by parts,

$$
\frac{d}{ds}\log M(s)
=-\frac{\int\|\nabla h_s\|^2}{2\pi M(s)}
\le -c_1\log M(s).
$$

Starting at $s=1/2$ therefore yields $\log\Theta_D(t)\le C N e^{-c/t^2}$ for $t\le1$. For $t\ge1$ Poisson summation gives $\Theta_D(t)=t^N\Theta_{D^*}(1/t)$. This proves (2) in the stable case.

**General case.** Use the canonical filtration by primitive sublattices whose successive orthogonal quotients are semistable with strictly increasing normalized covolumes. For background see [the canonical filtration theorem](https://epubs.siam.org/doi/10.1137/25M1795546). Each quotient becomes stable upon division by its normalized covolume.

For a primitive sublattice $U\subset D$ one has

$$
\Theta_D(t)\le\Theta_U(t)\,\Theta_{D/U}(t),
$$

since a shifted Gaussian sum on $U$ is maximal at shift zero by Poisson summation. Iterate along the filtration and apply the stable estimate to get the upper bound in (2). For the lower bound retain just the filtration member $U$ consisting of the initial blocks with $a_i<a$. Its rank is $r=\#\{i:a_i<a\}$ and $\log\det U=\sum_{a_i<a}a_i$. The zero Fourier term in Poisson summation gives

$$
\Theta_D(e^a)\ge\Theta_U(e^a)\ge e^{ar}/\det U .
$$

This includes the empty initial segment and proves (2).

## 2. Reduction to a one-dimensional sum

The tensor filtration theorem of Chen and Yuan over the rational numbers gives the normalized counting measure of the log block covolumes of $L^{\otimes m}$ as the law of

$$
S_m=A_1+\cdots+A_m,
$$

for independent copies of $A$. In this specialization use the Euclidean metric at infinity and the lattice norms at finite primes. Equivalently the tensor filtration has graded pieces given by tensor products of the original semistable blocks, grouping equal sums of slopes. Their ranks multiply, explaining the independent convolution. In the semistable case the tensor powers remain semistable and the asserted boundedness at $a=m\mu$ follows from (2).

Suppose now that $\sigma>0$. Any interval of length one has $S_m$-probability $O_L(m^{-1/2})$. Indeed choose two distinct atoms of $A$ with positive masses. The number of draws in their union is binomial and, except with probability $O_L(1/m)$ by Chebyshev, is bounded below by a positive multiple of $m$. Condition on the indices of these draws and all other values. The remaining sum is a translated and scaled binomial, whose maximum atom is $O_L(m^{-1/2})$ by Stirling's formula. A unit interval contains boundedly many of its possible values. The same proof works if the two atoms exhaust the distribution.

Consequently the integrable error profile on the right of (2), summed over unit distance bands, gives

$$
F_m(a)=\mathbb E(a-S_m)_++O_L(m^{-1/2})
\tag{3}
$$

uniformly in $a$. Uniformity at this precision is important for recovering the constant term in (1).

## 3. The integrated first correction

Set $W_m=(S_m-m\mu)/(\sigma\sqrt m)$ and let $\chi$ be the characteristic function of $(A-\mu)/\sigma$. Compare $W_m$ to the signed density

$$
p_m(y)=\varphi(y)\left(1+\frac{\gamma}{6\sqrt m}(y^3-3y)\right).
$$

Its total mass is one and its mean zero. We show

$$
\sup_z\left|\mathbb E(z-W_m)_+-\int (z-y)_+ p_m(y)\,dy\right|
=O_L(1/m).
\tag{4}
$$

Indeed use $x_+=(x+|x|)/2$ and $|x|=(2/\pi)\int_0^\infty (1-\cos(ux))u^{-2}\,du$. These yield the upper bound

$$
\frac1\pi\int_0^\infty
\left|\chi(u/\sqrt m)^m-e^{-u^2/2}
\left(1+\frac{\gamma(iu)^3}{6\sqrt m}\right)\right|
\frac{du}{u^2}.
$$

The second characteristic function follows by differentiating the Gaussian transform three times. The integral formula for the absolute value follows by integration by parts and the Dirichlet integral, and Fubini holds by finite first absolute moments.

For $0\le u\le\delta\sqrt m$ with $\delta>0$ sufficiently small, Taylor expansion gives

$$
m\log\chi(u/\sqrt m)
=-u^2/2+\gamma(iu)^3/(6\sqrt m)+O_L(u^4/m).
$$

The remainder has modulus at most $u^2/4$ by reducing $\delta$. Exponentiating, the error from that remainder is at most $C_L e^{-u^2/4}u^4/m$. The cubic term is purely imaginary so its exponential differs from its linearization by at most $C_L u^6/m$. With the Gaussian factor this proves the low-frequency integral is $O_L(1/m)$.

For the remaining range the Gaussian term is exponentially small. The two distinct standardized atoms chosen above, with spacing $h>0$, give

$$
|\chi(v)|\le \exp\big(-c_L\operatorname{dist}(hv,2\pi\mathbb Z)^2\big)
$$

by expanding $|\chi|^2$ and retaining the contribution of this pair to $1-|\chi|^2$. Thus

$$
\int_{\delta\sqrt m}^\infty|\chi(u/\sqrt m)|^m\frac{du}{u^2}
=\frac1{\sqrt m}\int_\delta^\infty|\chi(v)|^m\frac{dv}{v^2}
=O_L(1/m).
$$

On each period of the upper bound its integral without $v^{-2}$ is $O_L(1/\sqrt m)$, and the suprema of $v^{-2}$ on the successive intervals starting at $\delta$ are summable. This proves (4), including arithmetic distributions.

Finally $\int(z-y)_+\varphi(y)\,dy=z\Phi(z)+\varphi(z)$. Since $(y^3-3y)\varphi(y)=-\varphi'''(y)$, the integrated correction is $-\varphi'(z)=z\varphi(z)$. Multiply (4) by $\sigma\sqrt m$ and use (3) to obtain (1).

## 4. Gaussian energy in the critical window

Write $a=m\mu+\sigma\sqrt m\,z$, $N=n^m$ and $Y=2\pi\|X\|^2/(Ne^{2a})$. For $v<1/2$ the normalized log moment generating function is

$$
\frac1N\log\mathbb E e^{vNY}
=F_m\big(a-\tfrac12\log(1-2v)\big)-F_m(a).
$$

By (1), for every fixed real $u$,

$$
F_m(a+u)-F_m(a)\longrightarrow u\Phi(z),
$$

since $(\varphi(z)+z\Phi(z))'=\Phi(z)$. Thus the limiting log moment generating function per dimension is $-\tfrac12\Phi(z)\log(1-2v)$. Its derivative at zero is $\Phi(z)$. Convexity bounds the derivatives at zero of the approximants between their left and right secant slopes, giving $\mathbb E Y\to\Phi(z)$. Applying the exponential Markov inequality at sufficiently small fixed positive and negative $v$ yields

$$
\Pr(|Y-\Phi(z)|>\epsilon)\le 2e^{-c(z,\epsilon)N}
$$

for all sufficiently large $m$ and every fixed $\epsilon>0$.

## 5. Away from the critical window

An additional consequence is an exponential rate on either side. For $\min A<\lambda<\max A$ with $\lambda\ne\mu$ write

$$
I(\lambda)=\sup_{u\in\mathbb R}\{u\lambda-\log\mathbb E e^{uA}\}.
$$

Then

$$
\lim_{m\to\infty}\frac1m
\log\left(F_m(m\lambda)-m(\lambda-\mu)_+\right)=-I(\lambda).
$$

For $\lambda<\mu$ the maximizing tilt $u$ is finite and negative. The function $v_++C\exp(-c e^{2|v|})$ is bounded by $C_u e^{-uv}$ on the line. Apply (2) with $v=m\lambda-S_m$ and average to obtain the upper bound $C_u e^{-m I(\lambda)}$. For the lower bound use $\mathbb E(m\lambda-S_m)_+$ and tilt the law of each draw by the density proportional to $e^{u A}$. Its mean becomes $\lambda$ and its variance is positive. By the central limit theorem the event $1\le m\lambda-S_m\le\sqrt m$ has probability bounded below under the tilted law for large $m$. Undoing the tilt costs at most a factor $\exp(m I(\lambda)+|u|\sqrt m)$ there. This gives the matching logarithmic rate. For $\lambda>\mu$, use $v_+-v=(-v)_+$ and apply the same argument to $-A$ at $-\lambda$.
