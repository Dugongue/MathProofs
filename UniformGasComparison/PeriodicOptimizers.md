# Attained periodic optima strictly above the Euclidean fixed-count constants

This informal argument reduces the sharp Lieb–Oxford comparison to a sequence of attained optimization problems on cubic tori. It leaves the upper comparison with the uniform gas open.

Let $C_N$ be the Euclidean fixed-count supremum of the gain divided by $F=\int\rho^{4/3}$, and $C=\sup_N C_N$. Here $\rho$ is the summed one-point density of a law of $N$ points. On a three-dimensional flat torus of volume $V$ use the mean-zero kernel $G$ solving $-\Delta G=4\pi(\delta_0-1/V)$ and put $b=\lim_{x\to0}(G(x)-|x|^{-1})$. Write

$$
D_G(\rho)=\tfrac12\iint G(x-y)\rho(x)\rho(y)\,dx\,dy,\qquad
H=D_G(\rho)-\mathbb E\sum_{i<j}G(X_i-X_j)-Nb/2.
$$

The Euclidean convention uses $G=1/|x|$ and $b=0$. All ratios use densities in $L^{4/3}$ and finite pair energies. Laws may always be symmetrized. Let $T_N$ be the supremum of $H/F$ on the unit cubic torus. Common dilation preserves the ratio. We prove

$$
\boxed{C_N<T_N\le C,\qquad T_N\text{ is attained},\qquad \lim_{N\to\infty}T_N=C.}
$$

In particular the strict inequality concerns the same particle count. No monotonicity of $T_N$ is assumed.

## Passing from periodic to Euclidean laws

We give details because the periodic self term matters. Repeat a sampled configuration periodically and retain all points in a ball of radius $R$ centered at $z$. Its count is bounded for fixed $R$. Integrate the Euclidean gain over centers in one fundamental cell and divide by the ball volume. The result is

$$
H-\frac{3N}{8R}+
\frac12\sum_{q\in\Gamma^*\setminus\{0\}}
\frac{3(\sin t-t\cos t)}{\pi V|q|^2t^3}
\operatorname{Var}\left(\sum_j e^{2\pi i q\cdot X_j}\right),
\qquad t=4\pi R|q|,
$$

where $\Gamma$ is the period lattice, $\Gamma^*$ its dual in cycles per length, and complex variance uses the squared modulus. Indeed the fraction of ball overlap divided by distance is
$(1/r-3/(4R)+r^2/(16R^3))1_{r<2R}$. Unfolding yields its periodization $K$. The regular part at zero of $K$ is the sum of noncentral image interactions minus $3/(4R)$, giving the displayed subtraction. Taking the Laplacian of the unperiodized kernel gives $4\pi$ times the uniform probability on the radius $2R$ ball minus $4\pi\delta_0$. The displayed coefficients are therefore those of $G-K$ at nonzero frequencies. Its constant mode cancels by fixed count. Absolute summability follows from $\sum_{q\ne0}|q|^{-4}<\infty$, and the entire sum is $O_\Gamma(N^2/R^2)$ as $R\to\infty$. The averaged denominator is exactly $F$ by unfolding.

The Euclidean bound with constant $C$ applies to each window. Indeed for a bounded random count approximate its probabilities by rational ones retaining conditional laws. Take a common denominator of copies, assign the exact numbers of each count type by a uniform random permutation, then sample conditionally independently. Put the copies arbitrarily far apart. Cross energies vanish and each copy has the desired mixed density. Apply the fixed-total-count inequality and pass to the limit by continuity in the finitely many weights. This proves $H\le CF$.

For constant periodic density the window has constant intensity on a ball. The grand-canonical limit in [Lewin, Lieb and Seiringer, Theorem 3.1](https://arxiv.org/pdf/1705.10676) thus gives $H\le UF$, where $U=-e_{\rm UEG}$. By global uniform translation, every periodic law consequently satisfies

$$
H\le U N^{4/3}/V^{1/3}+D_G(\rho). \tag{1}
$$

## Contact and regularity

We record a local fact for a maximizing law with ratio $A>0$, in either geometry, assuming compact support in Euclidean space. Put $g=\rho^{1/3}$, $\alpha=4A/3$, $v=G*\rho$ and $W_i(y)=\sum_{j\ne i}G(y-X_j)$. For almost every row and each $x=X_i$,

$$
g(y)\ge B_x(y):=g(x)+\frac{v(y)-W_i(y)-v(x)+W_i(x)}{\alpha}
\quad\text{for almost every }y. \tag{2}
$$

Indeed on any measurable subset of rows replace the selected point by a uniform sample from a ball. Mix that modified law into the optimizer with infinitesimal weight. The derivative of $H-AF$ is nonpositive. Testing every subset, then a countable basis of balls with rational centers and radii, gives (2) by differentiation. All derivatives exist by the density integrability and finite energy.

Here are details justifying differentiating at contact points. The essential infimum of $v-W_i-\alpha g$ is not needed. Its average over the whole torus is $-\alpha\bar g$, so $\alpha g(x)\le v(x)-W_i(x)+\alpha\bar g$ there. In space average over expanding balls to obtain $\alpha g(x)\le v(x)-W_i(x)$. The kernel is bounded below. By the Hardy–Littlewood–Sobolev inequality $v$ is locally in $L^{12}$, using finitely many neighboring cells on the torus. Thus $\rho$ is in $L^4$ on the compact region and $v$ has bounded continuous first derivatives by local integrability of $|x|^{-2}$ to power $4/3$. The same inequalities now give bounded $g$ and bounded $W_i(x)$, hence a uniform positive separation of distinct points in almost every row. Near each selected point the functions $B_x$ therefore have uniformly bounded gradients. At every Lebesgue point $y$ nearby, (2) holds by continuity of $B_x$. This bounds $g(x)-g(y)$ by a constant times distance, also for distant points by boundedness. The inequality is automatic at a zero-density $x$. The set of positive-density centers where this holds has full measure in $\{g>0\}$ because the summed marginal is $\rho$. Swapping the two points gives a Lipschitz representative. At almost every selected point $g$ is differentiable by absolute continuity of the marginals, and

$$
\alpha\nabla g(X_i)=\nabla v(X_i)-\nabla W_i(X_i). \tag{3}
$$

## Strict comparison

Use a compact Euclidean maximizer, given by [Rosenzweig](https://arxiv.org/pdf/2608.17155) and [Di Marino and Lelotte](https://arxiv.org/pdf/2607.11440). Embed it with arbitrary orientation in a cubic torus of side $L$ much larger than the support diameter. Its denominator is unchanged. Near zero the regular correction is $H_L(z)=L^{-1}H_1(z/L)$ where $H_1=G_1-|z|^{-1}$ and $G_1$ is the unit cubic kernel. The angular mean of $H_L$ is $b_L+2\pi |z|^2/(3L^3)$ by the harmonic mean-value theorem. Consequently the rotation-averaged gain increment equals

$$
\frac{2\pi}{3L^3}\mathbb E\left|\sum_i X_i-\mathbb E\sum_i X_i\right|^2.
$$

Indeed the correction including self is $-\tfrac12\mathbb E\iint H_L(x-y)\,d\mu(x)d\mu(y)$ for the centered row $\mu=\sum_i\delta_{X_i}-\rho\,dx$, of mass zero. This proves strictness for $N=1$ and whenever the sum fluctuates.

Suppose $N\ge2$ and $T_N\le C_N$. Then every such embedding maximizes, by the average and continuity in rotation. Subtract (3) in the two geometries, pulling back the rotation $O$. As $\nabla H_L(0)=0$, we find

$$
\int \nabla_z[H_L(Oz)]_{z=X_i-y}\,d\mu(y)=0
$$

for all rotations and all sufficiently large $L$, simultaneously for almost every row. First take countably many dense parameters, then use continuity.

**Harmonic coefficients.** The Taylor expansion of $H_1$ consists of a constant, the isotropic quadratic above, and homogeneous harmonic terms of even degree at least four by cubic symmetry. Every sufficiently large even degree $\ell$ is present. Indeed the coefficient along the first axis at degree $\ell\ge4$ is

$$
\sum_{n\in\mathbb Z^3\setminus\{0\}}
 |n|^{-\ell-1}P_\ell(n_1/|n|),
$$

where $P_\ell$ is the Legendre polynomial. To justify the image sum, periodize the distributional derivative $\partial_1^\ell |x|^{-1}$. The distant terms converge absolutely. The result has the same Laplacian as $\partial_1^\ell G_1$ and has zero mean by integrating the Euclidean derivative against expanding smooth cutoffs, with error $O(R^{2-\ell})$ by scaling. Hence the two distributions agree. Remove the central image and use the Legendre generating function. The six nearest terms sum to $2+4P_\ell(0)\to2$ along even degrees, while the rest tend to zero by dominated convergence.

Extract each power of $1/L$ in the gradient identity. Rotations of a nonzero degree $\ell$ harmonic span that space by irreducibility of spherical harmonics under rotations. Complexifying, use $(v\cdot z)^\ell$ for any complex vector with $v\cdot v=0$ (bilinear dot product). Its gradient shows that for every sufficiently large odd $k$,

$$
\int(v\cdot(y-X_i))^k\,d\mu(y)=0.
$$

**Two centers.** Choose one of $v=e_j+\mathrm i e_k$, $1\le j<k\le3$, separating two distinct points of this row, with projections $a\ne b$. Write $\phi(t)=\int e^{t v\cdot y}d\mu(y)$, entire by compact support. Then $p_a(t)=e^{-at}\phi(t)-e^{at}\phi(-t)$ is a polynomial, as is $p_b$. At $t=\pi\mathrm i n/(a-b)$ their values differ by the factor $(-1)^n$. Even and odd integers separately imply both polynomials vanish. The two linear equations then give $\phi\equiv0$.

Thus for one of three fixed projections the row's projected power sums of orders $1,\ldots,N$ equal their deterministic means. For each fixed projection Newton's identities determine a single finite multiset from these sums. Its occurrence has probability zero because the projected marginals have densities. A finite union still has probability zero, a contradiction.

## Attainment and a fluctuation test

Cut the unit torus at a uniformly random origin and unwrap the law into a cube, evaluating gain separately for each cut. For a shortest displacement $z$, the probability of wrapping is at most $\sum_j|z_j|\le\sqrt3|z|$. On wrapping the inverse distance can only decrease. The averaged Euclidean kernel thus differs from $1/|z|$ by at most $\sqrt3$. The regular periodic correction is bounded on the closed shortest-displacement cube, so $H\le C_NF+O(N^2)$. Strict comparison bounds $F$ along a maximizing sequence. Extract weakly convergent laws and weak $L^{4/3}$ densities on the compact torus. Pair energy is lower semicontinuous. Hartree energy is continuous by truncating the kernel near zero, with error bounded by the $L^2$ kernel tail times the squared $L^{4/3}$ norm by Young's inequality. Lower semicontinuity of $F$ now gives attainment. Finally $C_N\to C$ by monotonicity, so $T_N\to C$.

For a periodic maximizer and any smooth real periodic $f$ one also has

$$
\boxed{\operatorname{Var}\left(\sum_i f(X_i)\right)
\le \frac{T_N V}{9\pi}\int \rho^{4/3}|\nabla f|^2.}
$$

Push every point by $x\mapsto x+t f(x)e_j$ and sum the three second variations of $H-T_NF$. Off the diagonal the trace of the Hessian of $G$ is $4\pi/V$. The squared difference of $f$ cancels two singular powers, leaving an integrable inverse distance, uniformly for small $t$ by the bi-Lipschitz bound. Expanding the resulting squared differences in Hartree and pair terms gives $(4\pi/V)\operatorname{Var}(\sum_i f(X_i))$. The Jacobian is $1+t\partial_j f$, so the summed second derivative of $F$ is $(4/9)\int\rho^{4/3}|\nabla f|^2$. Maximality proves the claim.

The unresolved comparison is whether every one of these attained optima is at most $U$. By (1), any violating maximizer must have nonconstant density, with $D_G(\rho)>U(F-N^{4/3}/V^{1/3})$.
