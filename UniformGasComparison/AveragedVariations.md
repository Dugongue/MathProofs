# What averaged deformation tests can detect

This informal note gives necessary tests for fixed-count Euclidean Lieb–Oxford optimizers and a limitation of retaining only aggregate pair data. The constructed data below are not particle laws and give no counterexample to the conjecture.

For such an optimizer let

$$
dq(z)=\left(\int \rho(x)\rho(x+z)\,dx\right)dz-
\mathbb E\sum_{i\ne j}\delta_{X_j-X_i}(dz),\qquad
H=\tfrac12\int |z|^{-1}dq(z),\quad F=\int\rho^{4/3}.
$$

With $j_\ell$ the spherical Bessel functions, for every $k>0$ we have

$$
\boxed{0\le I(k)=\int\frac{j_2(k|z|)}{|z|^3}\,dq(z)\le \frac{2Hk^2}{9}.}
$$

Push every point by $x\mapsto x+t v\cos(k u\cdot x+\theta)$ for unit vectors $u,v$. The second variation of $H-(H(0)/F(0))F$, with the ratio held fixed at the optimizer, is nonpositive. Averaging over uniform phase gives the gain second derivative

$$
\frac12\int\frac{3(v\cdot\widehat z)^2-1}{|z|^3}
[1-\cos(k u\cdot z)]\,dq(z).
$$

Differentiation is dominated by a multiple of inverse distance by the Lipschitz displacement and smallness of $t$. The Jacobian is $1-tk(u\cdot v)\sin(k u\cdot x+\theta)$, giving the averaged denominator second derivative $2Fk^2(u\cdot v)^2/9$. Set $v=u$ and average over uniform directions. The gain derivative becomes $I(k)$ by integrating the second Legendre polynomial against the cosine. For either perpendicular polarization averaged over orthonormal frames the answer is $-I(k)/2$ by tracelessness. This proves both bounds.

In particular

$$
0\le\tfrac12\int e^{-t|z|^2}|z|^{-1}\,dq(z)\le\tfrac53H \quad(t>0).
$$

Indeed $15j_2(s)/s^2$ is the characteristic function in a coordinate direction of uniform probability on the unit sphere in seven dimensions, by integrating the normalized coordinate density proportional to $(1-x^2)^2$ on $[-1,1]$. Average $15I(k)/(2k^2)$ with $k$ the length of a centered seven-dimensional Gaussian of covariance $2tI$. Fubini follows from the characteristic function bound. Integrating with positive weights $t^{(s-1)/2-1}$ gives nonnegative Riesz gain at every $1<s<3$, using bounded compact density and separated rows as in [Periodic optimizers](PeriodicOptimizers.md) for absolute integrability.

## An obstruction for aggregate data

Fix a smooth compactly supported radially nonincreasing probability density $b$ positive at zero. For integers $L\to\infty$ set $N=L^3$,

$$
\rho_L(x)=L^2 b(x)+(L^3-L^2)L^{-12} b(x/L^4),\qquad
c_L(z)=\int\rho_L(x)\rho_L(x+z)\,dx .
$$

Truncate $c_L$ to a centered ball of radius $R_L$ so the resulting $q_L$ has mass $N$. This is possible since $\int c_L=N^2$. The formal ordered pair density $c_L-q_L$ is nonnegative, has an exclusion ball and has total mass $N(N-1)$. The formal structure factor $N-\widehat q_L$ is nonnegative since $q_L$ is even and nonnegative. On a fixed small ball $c_L$ is comparable to $L^4$ by the first bump and the uniform sup bound on the other bump. Hence

$$
R_L\asymp L^{-1/3},\quad
H_L=\tfrac12\int |z|^{-1}q_L(z)\,dz\asymp L^{10/3},
\qquad F_L\asymp L^{8/3}.
$$

Yet both plane-wave tests hold. The function $q_L$ is radial nonincreasing by convolution and truncation. For a ball profile the lower bound follows from

$$
\int_0^R j_2(kr)\,\frac{dr}{r}=\tfrac13-\frac{j_1(kR)}{kR}\ge0,
$$

since $3j_1(s)/s$ is the characteristic function of a uniform three-dimensional ball. Integrate over levels of $q_L$. The upper bound follows from $j_2(s)\le s^2/15$, giving $I(k)\le2H_L k^2/15$. Radial symmetry gives the phase-averaged test in each direction for every polarization by resolving into longitudinal and transverse components. The data even pass the finite affine comparison since the spherical mean of $|Bu|^{-1}$ is at most $(\det B)^{-1/3}$ for positive determinant, by Hölder and the mean of $|Bu|^{-3}$ obtained from ellipsoid volume.

Thus these aggregate tests permit divergent formal ratios. They discard the compatibility between locations, particle counts and pair separations that is essential to any proof of the actual inequality.
