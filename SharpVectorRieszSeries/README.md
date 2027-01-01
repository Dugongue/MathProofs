# A geometrically convergent series for Stein's sharp vector Riesz constant

## Result

Fix $1<p<\infty$. Write $R$ for the vector Fourier multiplier $-i\xi/|\xi|$ on Euclidean space. Use $k=1$ for real input and $k=2$ for complex input viewed as a real pair. In fact the formula works for any positive integer $k$, with $R$ acting on each component. All pointwise norms are Euclidean, including the Frobenius norm on output matrices. Let $S_d$ be the best constant in dimension $d$ for

$$
\|Rf\|_p\le S_d\|f\|_p,
\qquad A_p=\sup_{d\ge1} S_d .
$$

**Theorem.** The finite elementary expressions $L_j$ below give

$$
\boxed{\displaystyle A_p=L_1+\sum_{j=1}^{\infty}(L_{j+1}-L_j)},
\qquad
L_j\le A_p\le (1+2^{-j-2})L_j .
$$

The series converges absolutely. At $p=2$ one can simply use $A_2=1$ by Plancherel. The same bound holds for $S_d$ itself if one fixes any $d\ge1$ in the formula instead of choosing it as a function of $j$. In that version omit the dimension comparison (1). The sums defining each term are extremely large. The theorem gives an exact series with a prescribed error bound and makes no claim of a short closed form or practical numerical evaluation.

The central issue is a bound from above. Testing more and more trigonometric polynomials would yield lower bounds with no control on the missing part. Here an average over translated, rotated and dilated grids recovers the full multiplier from one finite matrix repeated across scales. A quantitative Bellman argument bounds the loss in keeping just a prescribed finite number of those scales.

For background on the sharp-constant problem, transference, and least majorants see [Bañuelos and Osękowski, *An Exposition on Stein's $L^p$ Inequality for the Vector of Riesz Transforms*](https://arxiv.org/abs/2612.45083), especially Sections 2, 4 and 9. The formula below uses neither a least majorant at an unknown constant nor any unspecified operator norm.

## The terms of the series

Use these parameters for term $j\ge1$, with natural logarithms and ceilings. Several bounds are deliberately generous. Put

$$
\eta=2^{-j-6},\quad p'=\frac p{p-1},\quad l=\lceil p'/2\rceil,\quad
d=\left\lceil(8+2l)^2/\eta^2\right\rceil,\quad
q=\lceil \exp(200d/\eta)\rceil,\quad b=q^d,\quad m=k(d+1).
$$

Here are constants for the depth bound. For clarity $D_0,R_0,H_0$ concern the payoff, $K$ concerns smoothing, and $c$ concerns convexity.

$$
\begin{aligned}
s&=\min(p,2),\quad \alpha=s-1,\quad U=2kd(p+p'),\\
D_0&=[100(p+1)(U+6)]^{4p+8},\quad R_0=2^{p+4}D_0/\eta,\quad H_0=10D_0(1+R_0)^p,\\
K&=10^{3m+30},\quad c=p\min(1,p-1)\,16^{-p-2},\\
J_0&=10^5 b^2 H_0 K,\qquad J=10^{p+5}J_0,\\
\rho&=\min\left\{\frac1{100b},\left(\frac{\eta}{2^{p+2}(H_0+3bJ/c)}\right)^{1/\alpha}\right\},
\qquad N=\lceil\rho^{-12}\rceil.
\end{aligned}
$$

Use the alphabet $I=\{0,\ldots,q-1\}^d$. Define $\operatorname{sinc}(t)=\sin(\pi t)/(\pi t)$, taking value one at zero. Form the following real vector entries for $a,h\in I$, with $B=\lceil 4Ndbq/\eta\rceil$:

$$
W^B_{ah}=\frac1b
\sum_{0<|n|_\infty\le B,\ n\in\mathbb Z^d}
\frac{n}{|n|}\sin\left(2\pi n\cdot(a-h)/q\right)
\prod_{\nu=1}^d\operatorname{sinc}^2(n_\nu/q).
$$

For an array $x=(x_w:w\in I^N)$ of $k$-vectors let $x_v$ at a shorter word be the arithmetic mean over completions of $v$. Define the output array by

$$
Y_w=\sum_{t=1}^N\sum_{h\in I} W^B_{w_t h}\otimes x_{w_1\cdots w_{t-1}h}.
$$

Both input and output array norms here are $(\sum_w |x_w|^p)^{1/p}$ with the corresponding entries. Finally put

$$
a_0=kb^N,\quad H=\lceil 2a_0/\eta\rceil,\quad
\tau=\lceil a_0\log(2H+1)/\eta\rceil,\quad
\mathcal X=\{-H,\ldots,H\}^{a_0}\setminus\{0\},
$$

where the coordinates are grouped into $k$-vectors. The term is

$$
L_j=\max\left\{1,\frac1{1+\eta}
\left(\frac1{|\mathcal X|}\sum_{x\in\mathcal X}
\left(\frac{\|Y\|_p}{\|x\|_p}\right)^\tau\right)^{1/\tau}\right\}.
$$

Only finite sums, elementary functions and rounding occur. We prove the error bound in stages.

## 1. Dimension and transference

First, $1\le S_d\le U$. The upper bound follows by summing coordinate bounds, using the Hilbert transform along lines, Fubini, and the [Pichorides constant](https://arxiv.org/abs/2612.45083), at most $p+p'$. In detail, with $\theta$ uniform on the sphere and $H_\theta$ the Hilbert transform along $\theta$, comparing symbols gives $R_j f=\mathbb E_\theta[\theta_j H_\theta f]/\mathbb E_\theta|\theta_j|$. Apply Minkowski and sum over the $d$ rows and $k$ real inputs. The lower bound follows from a single frequency, by the periodic argument below.

For any ambient dimension $D$ let $G$ be a $d\times D$ matrix of independent real centered Gaussians with variance $1/d$. For any full-rank $G$ the multiplier $-iG\xi/|G\xi|$ has norm at most $S_d$. For $D\ge d$ this follows almost surely by a change of variables and Fubini. For $D<d$ use the isometric embedding in the polar decomposition of $G$, a change of variables, and $S_D\le S_d$. The latter inequality follows by applying the larger-dimensional estimate to $f(x)\psi(t y)$ in the extra variables, rescaling and letting $t$ decrease to zero. On the rescaled product the symbol converges almost everywhere to the lower-dimensional one with extra zero coordinates. Plancherel and Fatou along a subsequence suffice for Schwartz inputs and a nonzero Schwartz factor $\psi$.

For $Z$ distributed as the Euclidean length of $d$ independent standard Gaussians divided by $\sqrt d$, put $\mu=\mathbb E Z$. Rotational invariance gives

$$
\mathbb E\left[\frac{G^{\mathsf T}G\xi}{|G\xi|}\right]=\mu\,\xi/|\xi|\quad(\xi\ne0)
$$

as is seen by pairing with $\xi$. Test against a matrix field $g$ in the dual space, moving $G$ onto $g$. For fixed $g(x)$, the ratio $|Gg(x)|^2/|g(x)|^2$ at nonzero values is a weighted average of squared Gaussian lengths with law $Z^2$, one per column. By Jensen applied with power $l$ to these weights and monotonicity of moments, $(\mathbb E|Gg(x)|^{p'})^{1/p'}\le |g(x)|(\mathbb E Z^{2l})^{1/(2l)}$. Integrating and using Hölder in the random matrix variable gives

$$
\mu S_D\le S_d(\mathbb E Z^{2l})^{1/(2l)}
\le S_d\exp((l-1)/(2d)).
$$

Indeed $\mathbb E Z^{2l}=\prod_{i=0}^{l-1}(1+2i/d)$ by Gaussian integration. The pairing argument is justified first on Schwartz functions by Plancherel and Gaussian integrability, then by duality. Since $\mu\ge 1-\mathbb E|Z^2-1|\ge1-\sqrt{2/d}$, the chosen $d$ gives

$$
S_d\le A_p\le \frac{1+\eta}{1-\eta} S_d. \tag{1}
$$

On the unit torus $\mathbb T^d$ write $R_{\rm per}$ for the same multiplier at integer frequencies, zero at the origin. Its estimate with constant $S_d$ on mean-zero trigonometric polynomials follows by multiplying the periodic input by a broad Schwartz bump $\psi(t x)$ with compact Fourier support. After factoring out each carrier wave and rescaling, the output envelope at frequency $n\ne0$ converges in Schwartz space to the constant multiplier at $n$ times $\psi$. This follows by smooth convergence on the compact Fourier support. Periodic averaging of the norms gives the claim. In particular a cosine and its conjugate sine prove $S_d\ge1$.

The same bound holds on arbitrary trigonometric polynomials with the constant removed only on the output side. For $f$ of mean $f_0$ use $\cos(2\pi x_1)f(Mx)$ with integer $M$ tending to infinity. The mean-zero estimate passes to independent variables $x,u$ on two tori, with input $\cos(2\pi x_1)f(u)$ and output

$$
\cos(2\pi x_1)R_{\rm per}f(u)+\sin(2\pi x_1)e_1\otimes f_0.
$$

Indeed the multipliers converge on the finitely many frequencies and $(x,Mx)$ becomes equidistributed, as follows by testing characters. Averaging with the reflection $x_1\mapsto-x_1$ removes the sine without increasing the norm. Cancel the common cosine norm.

More generally on $n$ independent copies of the torus the multiplier acting as $R_{\rm per}$ on the **last nonzero frequency block** and killing constants has norm at most $S_d$. Substitute $(x,Mx,\ldots,M^{n-1}x)$ in a trigonometric polynomial and use the preceding result. The last nonzero block dominates each nonconstant frequency as $M\to\infty$, and the same character argument proves equidistribution. Density extends the estimate to all $L^p$ inputs.

## 2. One matrix repeated on a tree

Let $P$ average on the $b$ cells $(a+[0,1)^d)/q$ of the unit torus. On cell values write $W=P R_{\rm per} P$. Integrating the characters over the input and output cells gives precisely the formula for $W^B$ with the cutoff removed. In fact the Fourier coefficient of a cell indicator is $b^{-1}$ times the phase of its center times the product of sinc factors. The two phases combine by subtraction and opposite frequencies combine to give the sine. The series for each matrix entry is absolutely convergent by Parseval. The matrix annihilates constants and has mean-zero output. Its normalized Euclidean array norm as an operator is at most one by Plancherel.

Write $M_n$ for the norm of the displayed tree formula with $W$ in place of $W^B$ at depth $n$, on arbitrary real $k$-vector arrays. Put $M_0=0$ and $M_*=\sup_n M_n$. Adding unused final letters shows monotonicity. Each level acts on the martingale difference, since subtracting the parent value has no effect. On independent tori, represent the input by reading the successive cell labels. Its differences are mean zero in their last variable and independent of later variables. Thus the last-block multiplier from Section 1 acts on each difference in just that variable. Projecting the entire output onto the cell labels implements $W$ at each node. Contractivity gives

$$
M_n\le M_*\le S_d. \tag{2}
$$

### Recovering the Euclidean multiplier

On each cube of side $a>0$ in an axis-parallel grid, take the input averages on the $q^d$ children, apply $W$, and return the values on those children. For any finite run of scales $a=t q^j$ with consecutive integer $j$, use nested grids with one common origin. The sum of these operators has norm at most $M_*$, by applying the finite tree estimate separately on the largest cubes and averaging the input at the finest resolution.

Translate the common origin uniformly modulo the largest grid. The averaged operator at side $a$ is translation invariant with vector multiplier $v(a\xi)$, where with $e_u(x)=\exp(2\pi i u\cdot x)$ on the unit cube,

$$
v(u)=\int_{[0,1)^d}\overline{P e_u}\,R_{\rm per}(P e_u).
$$

Indeed, for a plane wave the relative position in its cube is uniform and division by the incoming phase gives this integral. Equivalently one can average the bounded finite-range integral kernels and take their Fourier transforms. Scalar symbols here and below act separately on the $k$ components.

Average also over $1\le t<q$ with density $dt/(t\log q)$, and over orthogonal changes of coordinates with the output rotated back. These averages cost no operator norm. Letting the scale range grow in both directions gives the multiplier $-i\gamma\xi/|\xi|$ by orthogonal invariance and dilation invariance, where for uniform $\theta$ on the unit sphere

$$
\gamma=\frac1{\log q}\int_0^\infty
\mathbb E_\theta\left[i\theta\cdot v(r\theta)\right]\frac{dr}{r}. \tag{3}
$$

The dot product in (3) is bilinear. The vector $v$ is purely imaginary by the Fourier expansion as a sum of purely imaginary symbols weighted by squared moduli. The integral is justified by the following uniform bounds. For $r<1$ subtract the mean in both factors and use $|e_{r\theta}(x)-1|\le2\pi\sqrt d\,r$ to bound $|v|$ by $4\pi^2 d r^2$. For $r>q$, $|v|\le\|P e_{r\theta}\|_2^2\le d q^2/r^2$ by averaging in a coordinate with $|\theta_\nu|\ge1/\sqrt d$. Elsewhere $|v|\le1$. Thus the truncated symbols are uniformly bounded and converge in pairings of Schwartz functions by dominated convergence. The norm bound passes to the limit by duality.

For $1\le r\le q$, removing the two cell projections costs at most $4\pi\sqrt d\,r/q$ in the multiplier by the oscillation within a cell and $L^2$ contractivity. The resulting vector is the expectation of $-i n/|n|$ (zero at $n=0$) with weights

$$
\prod_{\nu=1}^d\operatorname{sinc}^2(n_\nu-r\theta_\nu),\qquad n\in\mathbb Z^d.
$$

These weights sum to one by Parseval. In a single coordinate the expected square root of the absolute deviation is at most ten. Deviations below one contribute at most one, and those in $[h,h+1)$ for $h\ge1$ contribute at most $4/(\pi^2 h^{3/2})$. Consequently $\mathbb E|n-r\theta|^{1/2}\le10d$. The difference of the direction vectors is at most $2(|n-r\theta|/r)^{1/2}$, by combining normalization and the trivial bound two. Integrating the two errors on $[1,q]$ and the absolute bounds outside it yields

$$
|\gamma-1|\le\frac{2\pi^2d+d/2+4\pi\sqrt d+40d}{\log q}
\le\eta.
$$

We have proved

$$
(1-\eta)S_d\le M_*. \tag{4}
$$

## 3. A bound on the depth

Identify the state space with $\mathbb R^m$ and write $z=(x,y)$ for its input and output parts. A step is a tuple

$$
u_a=(v_a,(Wv)_a),\quad a\in I,\qquad \sum_a v_a=0.
$$

It has mean zero, and we denote the uniform average over $a$ by brackets. A strategy chooses such a tuple at each node, with the next child uniform. Its cumulative increments $(X,Y)$ satisfy $\|Y\|_p\le M_n\|X\|_p$ through depth $n$, because $X$ is a mean-zero terminal array with precisely those input differences. Conversely, arbitrary terminal arrays give these strategies after subtracting the initial mean. We keep track of that mean at the end.

**Control at one child.** Any $w\in\mathbb R^m$ occurs as $u_0$ of some step with $\max_a|u_a|\le 10\sqrt b|w|$. To see this, on the cell labels take the discrete wave $\exp(2\pi i a_\nu/q)$. Translation invariance makes it an eigenmode, with vector multiplier $-i\beta e_\nu$ for a real $\beta$ since the functions depend only on coordinate $\nu$ and the symbol is odd. Its modulus is at most one. Comparing the unit step wave with the continuous wave of frequency one shows $|\beta-1|\le4\pi/q$ by the same two-factor $L^2$ estimate as above. Thus $\beta\ge1/2$. A cosine in the first coordinate prescribes the input at zero with zero output there. The $d$ sines prescribe the $d$ output rows at zero with zero input there, after multiplication by $-1/\beta$. Combining them with vector coefficients costs at most $4(1+\sqrt d)|w|$ in maximum step length, which suffices.

### The finite Bellman averages

For $0\le i\le N$ let $C=M_N^p+\eta$, $P_0(x,y)=|y|^p-C|x|^p$, and define

$$
B_i(z)=\sup\mathbb E P_0(z+(X,Y)),\qquad
F(z)=\frac1N\sum_{i=0}^{N-1}B_i(z).
$$

The supremum is over strategies of length $i$. The functions are positively homogeneous of degree $p$. They dominate $P_0$ by the zero strategy and vanish at zero for $i\le N$. We give details of uniform bounds to ensure the depth is independent of the unknown sharp constant.

For $|z|\le4$ and $t=\|X\|_p$, the expected payoff is at most

$$
-\eta t^p+D_0(1+t)^{p-1}.
$$

In fact its value at the origin is at most $-\eta t^p$ by (2) and monotonicity. Moving to $z$ costs at most $4p[(Ut+4)^{p-1}+C(t+4)^{p-1}]$ by Hölder. For $t>R_0$ the bound is less than $-D_0$, worse than the zero strategy. A maximum therefore exists, by compactness of the bounded set of terminal arrays at each finite depth (all increments are recovered by conditional averaging).

On this ball all the $B_i$, and hence $F$, are bounded in absolute value by $H_0$ and Lipschitz with constant $H_0$. At each $z$ there is a slope $g_z$ of length at most $H_0$ such that, for $|z|,|z+w|\le4$,

$$
F(z+w)\ge F(z)+g_z\cdot w-H_0|w|^s. \tag{5}
$$

Indeed take the average of the payoff gradients at maximizing strategies, holding each strategy fixed. For the Lipschitz estimate compare at the maximizer of the larger value. For clarity, for a vector $u$ the first-order remainder of $|u|^p$ for an increment $h$ is bounded by

$$
10(p+1)^2 (|u|+|h|)^{p-s}|h|^s .
$$

For $p\ge2$ this follows by the Hessian bound. For $p<2$ use the Hessian if $|u|\ge2|h|$, and otherwise bound the three terms separately. With $t\le R_0$ and $C\le U^p+1$, the bounds on absolute value, gradient and remainder coefficient are each at most $10D_0(1+R_0)^p$ by Hölder. This proves (5).

Appending optimal continuations independently after the first step gives $\langle B_i(z+u_a)\rangle\le B_{i+1}(z)$. On summing,

$$
\langle F(z+u_a)\rangle-F(z)\le 2H_0/N\qquad (|z|\le4). \tag{6}
$$

There is no size condition on the step in (6). For $|z|\le2$ and $|w|\le 2\rho$, realize $w$ at child zero by the preceding control. All endpoints lie within the ball of radius four. Apply (5) at the other children and use the zero mean in (6). Together with (5) at child zero this gives

$$
|F(z+w)-F(z)-g_z\cdot w|
\le 2bH_0/N+bH_0(10\sqrt b|w|)^s . \tag{7}
$$

### Smoothing without losing homogeneity

Let $\phi$ be the probability density proportional to $(1-|v|^2)_+^5$ in $\mathbb R^m$, and put

$$
G(z,r)=\int F(z+rv)\phi(v)\,dv,\qquad
\mathcal B(z)=G(z,\rho|z|).
$$

Here $G(z,0)=F(z)$. In particular $\mathcal B(0)=0$ and $\mathcal B$ is homogeneous of degree $p$. At all states,

$$
\mathcal B(z)\ge P_0(z)-H_0\rho |z|^p. \tag{8}
$$

This follows on the unit sphere by Lipschitz continuity and then by scaling.

For $1/2\le |z|\le3/2$ and $\rho/2\le r\le2\rho$ the joint derivatives in $(z,r)$ satisfy

$$
|G_r|\le H_0,\qquad
\|D^2 G\|\le J_0\,\rho^{s-2},\qquad
\|D^3 G\|\le 8KH_0\rho^{-3}.
$$

For details, the integral of the absolute value of any mixed directional derivative of order $h=2,3$ of the kernel $r^{-m}\phi((u-z)/r)$ in unit directions is at most $Kr^{-h}$. Translate and scale to $(0,1)$. Inside the support, extend the polynomial expression with the squared norm interpreted bilinearly. Vary each of at most three directions by a complex parameter of modulus $1/16$. The radius has modulus at least $1/2$ and the absolute value of the factor before the fifth power is at most $10$. Cauchy's estimate gives at most $16^3 2^m10^5$ times the normalizing factor. Outside the ball the derivatives are zero and the boundary introduces no terms through order three. The normalizing factor times the ball volume is at most $2^m(4/3)^5$ by the inner half-ball. This proves the kernel estimate. It gives the third derivative bound directly. The first derivative in radius is bounded by the Lipschitz estimate.

For the second derivatives subtract the fixed affine function $F(z)+g_z\cdot(u-z)$ in the integral. Convolution preserves affine functions independently of radius, so this does not change those derivatives at the point under consideration. By (7) the remainder on the support is at most

$$
2bH_0/N+bH_0(20\sqrt b\,\rho)^s
\le 402 b^2 H_0\rho^s.
$$

The kernel estimate now gives $\|D^2G\|\le J_0\rho^{s-2}$ as asserted.

### Removing the additive defect

Take $|z|=1$ and write the step as $t u_a$, $t>0$, with $\max_a |u_a|=1$. For a fixed radius, (6) integrated over the smoothing ball gives

$$
\langle G(z+t u_a,\rho)\rangle-G(z,\rho)\le 2H_0/N. \tag{9}
$$

At $t_0=\rho^4$ Taylor expansion and the zero mean give

$$
\frac12\left\langle D^2_{zz}G(z,\rho)[u_a,u_a]\right\rangle
\le 2H_0/(Nt_0^2)+ 8KH_0\rho^{-3}t_0
\le 10KH_0\rho .
$$

Taylor expansion again for $0<t\le t_0$ bounds the left side of (9) by $18KH_0\rho t^2$. For $t_0<t\le1/2$ use (9) directly, since $1/N\le\rho^{12}\le \rho t^2$. This avoids paying a fixed error at each step.

For $t\le1/2$ set $w_a=t u_a$ and $\Delta_a=\rho(|z+w_a|-1)$. Then $|\Delta_a|\le \rho t$ and $|\langle\Delta_a\rangle|\le\rho t^2$ by the Hessian of length on this annulus. Replacing the radius in each term by $\rho+\Delta_a$ costs on average at most

$$
H_0\rho t^2+2J_0\rho^{s-1}t^2 .
$$

Indeed subtract $G_r(z,\rho)\Delta_a$ from the change at each endpoint and integrate the difference of radial derivatives using the joint second derivative bound. All intermediate radii and centers lie in the stated ranges.

For $t>1/2$, (9) still holds, and changing the radius costs at most $H_0\rho(1+t)^p$ at any endpoint. This uses the Lipschitz estimate scaled to a ball of radius $4(1+t)$, with Lipschitz constant $H_0(1+t)^{p-1}$. We conclude in both ranges that

$$
\langle \mathcal B(z+t u_a)\rangle-\mathcal B(z)
\le J\rho^\alpha
\begin{cases}
t^2 & (t\le 1/2),\\
t^p & (t>1/2).
\end{cases} \tag{10}
$$

To sum this bound, let $V(z)=|z|^p$. The elementary convexity estimate

$$
V(z+w)-V(z)-DV(z)w\ \ge\ c|w|^2(|z|+|w|)^{p-2}
$$

holds for $w\ne0$. Integrate the Hessian along the segment with weight $1-u$ for $0<u<1$. The least eigenvalue at $v\ne0$ is at least $p\min(1,p-1)|v|^{p-2}$. For $p<2$ the upper bound on $|v|$ suffices and the possible singularity is integrable. For $p\ge2$, on a subset of $[0,1/2]$ of length at least $1/8$ the length $|z+uw|$ is at least $(|z|+|w|)/16$. Indeed if $|w|$ is below a third of the sum this holds throughout, and otherwise the excluded interval has length at most $3/8$.

Use the child of maximum length and nonnegativity at all others. The Jensen increase of $V$ is at least $c/(3b)$ times the corresponding power in (10). By homogeneity and continuity, at **every** state and for every step we therefore have

$$
\langle \mathcal B(z+u_a)\rangle-\mathcal B(z)\le
(3bJ/c)\rho^\alpha\big(\langle V(z+u_a)\rangle-V(z)\big). \tag{11}
$$

Take any depth and terminal input $X_f$ with initial mean $x_0$ and transformed output $Y_f$. In contrast to the mean-zero increments, $X_f$ includes $x_0$. For $i\le N$ we have $B_i(x_0,0)\le0$, since the norm $M_i$ was taken on arbitrary terminal inputs, including this constant offset. Thus $\mathcal B(x_0,0)\le H_0\rho|x_0|^p$. Telescope (11) from $(x_0,0)$, use (8), and bound $|x_0|^p$ by $\mathbb E V(X_f,Y_f)$. We obtain

$$
\mathbb E P_0(X_f,Y_f)\le
(2H_0+3bJ/c)\rho^\alpha\,\mathbb E V(X_f,Y_f)
\le \eta\,\mathbb E(|X_f|^p+|Y_f|^p).
$$

The last step uses $V(x,y)\le2^p(|x|^p+|y|^p)$ and the choice of $\rho$. Hence

$$
M_*^p\le\frac{M_N^p+2\eta}{1-\eta},
\qquad M_*\le (1+4\eta)\max(1,M_N). \tag{12}
$$

This is the depth estimate. It bounds the effect of all further scales without any hypothesis about extremizers.

## 4. Replacing the last norm by a finite sum

The omitted part of each vector entry of $W^B$ has length at most $2dq/B$. Indeed the positive product weights divided by $b$ sum to one, each coordinate having weights $q^{-1}\operatorname{sinc}^2(n/q)$ by one-dimensional Parseval. The one-dimensional tail is bounded by $2q/B$ by comparison with the integral of $t^{-2}$. Thus the error per level has norm at most $2dbq/B$ by the triangle inequality and contractivity of conditional averaging. Write $M^B$ for the depth-$N$ norm using $W^B$. Then $|M^B-M_N|\le\eta$.

In the unnormalized array norm take a unit maximizer for $M^B$, multiply it by $H$ and round each coordinate to a nearest integer. Dividing back by $H$ makes the array norm error at most $a_0/H\le\eta$. Its ratio of output to input norms is at least $(1-\eta)M^B/(1+\eta)$. The power mean in the definition of $L_j$ is therefore at least $(1-3\eta)M^B$, since $|\mathcal X|^{-1/\tau}\ge e^{-\eta}$. It is also at most $M^B$. In particular

$$
L_j\le A_p,\qquad
\max(1,M_N)\le\left(\frac{1+\eta}{1-3\eta}+\eta\right)L_j.
$$

Here we used $M_N\le S_d\le A_p$ and $A_p\ge1$. Combining with (1), (4) and (12) gives

$$
A_p\le
\frac{(1+\eta)(1+4\eta)}{(1-\eta)^2}
\left(\frac{1+\eta}{1-3\eta}+\eta\right)L_j
\le (1+16\eta)L_j
$$

for $0<\eta\le1/128$. This proves the announced relative error. In particular $|A_p-L_j|\le 2^{-j-2}A_p$, so the successive differences are absolutely summable and the series has the asserted value. $\square$
