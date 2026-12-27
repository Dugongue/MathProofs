# The rank cost of spherical smoothing in Grothendieck games

The spherical reduction in *Four constants from finite observations* takes a rotation average, smooths one input, and keeps finitely many harmonics. How much can one reduce its dimension by replacing heat flow and harmonic truncation with other linear maps? We determine the minimum rank through the term linear in the ambient dimension, allowing arbitrary linear approximants and measuring error only against bounded scalar inputs.

This is a necessity result for one step of the reduction. It does not determine the real Grothendieck constant or bound the complexity of every approach to it.

## Statement

Let $S=S^{d-1}$ carry uniform probability $\sigma$. All functions are real. Fix $C>0$, put $B=1+C/d$, and consider all linear operators $T:C(S)\to C(S)$ satisfying
$$
 \|T\|_{\infty\to\infty}\le B,\qquad T(x_i)=x_i\quad(1\le i\le d),
$$
where $x_i$ is the $i$th coordinate function. Write $R_d(\epsilon)$ for the least rank of a bounded linear map $A:C(S)\to L^1(\sigma)$ satisfying $\|T-A\|_{\infty\to1}\le\epsilon$ for **some** such $T$. There is no symmetry, positivity or size constraint on $A$ beyond boundedness. Logs are natural.

**Theorem.** For fixed $0<\alpha\le1$,
$$
 \log R_d(d^{-\alpha})
 =\tfrac12d\log\log d+\left(1+\tfrac12\log(\alpha/C)\right)d+o(d).
$$
Moreover
$$
 \log R_d(0)=\tfrac12d\log d-\tfrac12d\log(2C)+o(d).
$$
Thus allowing a small error in the tested bilinear form changes the leading order of the log rank.

The first formula still holds if the error is tested only on odd inputs and odd output tests, i.e. if the norm is replaced by the supremum of $|\int g(T-A)f\,d\sigma|$ over odd continuous $f,g$ bounded by one.

## Heat upper bound

Set $s=\log(B)/(d-1)$ and $T=B\exp(s\Delta_S)$ with nonpositive Laplacian. The maximum principle gives the norm bound. The degree-$j$ eigenvalue of $-\Delta_S$ is $\lambda_j=j(j+d-2)$ by polar coordinates, so coordinates are fixed. Keep degrees through $M=\lceil\sqrt{\log(Bd^\alpha)/s}\rceil$. The discarded part has $L^2$ operator norm at most $d^{-\alpha}$, hence the required bound. Here
$$
 M\sim d\sqrt{(\alpha/C)\log d}.
$$
The rank is at most $\binom{M+d}{d}$ by counting monomials. For $j\sim b d\sqrt{\log d}$ with fixed $b>0$, Stirling's formula gives
$$
 \log\binom{j+d}{d}=\tfrac12d\log\log d+(1+\log b)d+o(d).
$$
The same holds for the dimension $N_j=\binom{j+d-1}{d-1}-\binom{j+d-3}{d-1}$ of degree-$j$ harmonics by the binomial ratios. This gives the upper bound.

## A forced harmonic trace

Fix $0<b<\sqrt{\alpha/C}$ and odd $j\sim b d\sqrt{\log d}$. Write $N=N_j$. For an orthonormal real harmonic basis $Y_1,\ldots,Y_N$ of degree $j$, put $u(x)=(Y_i(x))_{i=1}^N/\sqrt N$. The addition formula gives
$$
 \|u(x)\|=1,\qquad u(x)\cdot u(y)=P_j(x\cdot y),
$$
where $P_j$ is the normalized Gegenbauer polynomial with $P_j(1)=1$. See [Axler, Bourdon and Ramey, chapter 5](https://www.axler.net/HFT.pdf). Apply scalar operators componentwise. We show, uniformly for each admissible $T$ and every $x$,
$$
 u(x)\cdot Tu(x) \ge d^{-Cb^2+o(1)}. \tag{1}
$$

Represent $f\mapsto Tf(x)$ by a signed measure of total variation at most $B$. Reflect its negative part through the origin and add it to the positive part. This preserves the action on odd functions. Add equal antipodal masses if necessary to reach mass $B$, then divide by $B$. Under this probability law on $y$, $t=x\cdot y$ satisfies $\mathbb E t=1/B$ by coordinate preservation. The left side of (1) is $B\mathbb E P_j(t)$.

We give details of the estimate since both the degree and dimension grow. The normalized zonal polynomial obeys
$$
 (1-t^2)P_j''-(d-1)tP_j'+\lambda_jP_j=0
$$
by the spherical Laplacian. Let $\mu=P_j'(1)=\lambda_j/(d-1)$. Its $j$ zeros $r_i$ are simple and in $(-1,1)$ by orthogonality for the positive spherical weight, see [DLMF section 18.2](https://dlmf.nist.gov/18.2). With $a_i=(1-r_i)^{-1}$ the product $P_j(1-v)=\prod_i(1-va_i)$ gives
$$
 \sum_i a_i=\mu,\qquad
 \sum_i a_i^2=\mu^2-P_j''(1)=\frac{2\mu^2+(d-1)\mu}{d+1}.
$$
The last equality follows by differentiating the differential equation at one. For $0\le v\le L=(\log d)/d$, we have $v^2\sum_i a_i^2=O((\log d)^4/d)=o(1)$ and $\max_i va_i=o(1)$. Expanding the logarithm therefore gives
$$
 P_j(1-v)=\exp(-\mu v+o(1))
$$
uniformly.

On $0\le t\le1-L$ the polynomial is smaller than every fixed negative power of $d$ in absolute value. Indeed
$$
 P_j(t)=\mathbb E\left(t+i\sqrt{1-t^2}\,Z\right)^j,
$$
where $Z$ is one coordinate of a uniform point on $S^{d-2}$. To see this, average the homogeneous harmonic $(y_1+i y_2)^j$ over rotations fixing the first axis. The result is the zonal harmonic normalized at the pole. The event $|Z|>1/\sqrt2$ has probability $\exp(-\Omega(d))$ by the density proportional to $(1-z^2)^{(d-4)/2}$. Off this event the modulus of the power is at most $\exp(-jL/4)$. Both bounds suffice since $jL\sim b(\log d)^{3/2}$.

Finally $\Pr(t<0)\le\mathbb E(1-t)=1-1/B=O(1/d)$, and $|P_j|\le1$ by the addition formula. In the near-pole estimate one may extend the expectation of $\exp(-\mu(1-t))$ to all $t$ at a cost at most $\exp(-\mu L)$, smaller than every negative power of $d$. Jensen's inequality now yields
$$
 \mathbb E P_j(t)\ge (1-o(1))\exp(-\mu(1-1/B))-O(1/d)
 =d^{-Cb^2+o(1)}.
$$
Here $Cb^2<\alpha\le1$, so the possible negative contribution is negligible.

## Arbitrary low-rank observations

We use a standard consequence of the real Grothendieck inequality. For a bounded linear $D:C(S)\to L^1(\sigma)$ and continuous vector functions $v,w$ of pointwise Euclidean norm at most one,
$$
 \left|\int w\cdot Dv\,d\sigma\right|\le 2\|D\|_{\infty\to1}.
$$
Indeed approximate both vector functions uniformly by convex combinations of sample values using continuous partitions of unity. The integrated pairings of partition functions form a finite matrix. Its sign optimum is bounded by the displayed operator norm. Apply the classical $K_G\le2$ and pass to the limit. For odd $v,w$ the same proof applies with the odd-tested norm by antisymmetrizing both scalar partition families. Each signed sum remains bounded by one and the vector approximations converge to the original odd functions.

Let $r=\operatorname{rank} A$. The values of $Au$ lie almost everywhere in one fixed subspace of $\mathbb R^N$ of dimension at most $r$, as seen by expanding each $Au_i$ in a common basis of the range. Write $P$ for the orthogonal projection onto that subspace. Isotropy gives $\int\|Pu\|^2\,d\sigma\le r/N$. Also $\|Tu(x)\|\le B$ pointwise by testing every scalar unit direction. Thus for $w=(1-P)u$ and $D=T-A$, (1) implies
$$
 2d^{-\alpha} \ge \int w\cdot Du\,d\sigma
 =\int u\cdot Tu\,d\sigma-\int Pu\cdot Tu\,d\sigma
  \ge d^{-Cb^2+o(1)}-B\sqrt{r/N}.
$$
Consequently $\log r\ge\log N-O(\log d)$. Let $b$ increase to $\sqrt{\alpha/C}$ after taking the dimension limit. This proves the first formula.

## Exact representations

For chordal radius $\rho\sim\sqrt{2C/d}$ the probability $p(\rho)$ of a cap of that radius satisfies
$$
 \log p(\rho)=d\log\rho+o(d).
$$
Indeed the cap is $t\ge1-\rho^2/2$ with density proportional to $(1-t^2)^{(d-3)/2}$. For the upper bound use the maximal density there, and for the lower bound integrate over the first $1/d$ fraction of the interval. The normalizing factor has logarithm $O(\log d)$.

Suppose $A=T$ as maps into $L^1$. Since continuous functions inject into $L^1(\sigma)$, $T$ has rank $r$. In its range choose a basis $h_1,\dots,h_r$ with both basis vectors and coordinate functionals of norm one. To obtain it, maximize the absolute determinant among tuples in the closed unit ball. Replacing any column cannot increase the determinant, so each coordinate functional has norm at most one, with equality on its own basis vector. Write $Tf(x)=\sum_i h_i(x)\int f\,d\nu_i$, with $\|\nu_i\|_{\rm TV}\le B$ by the representation theorem. For each $x$, the measure $\sum_i h_i(x)\nu_i$ represents evaluation of $Tf$ at $x$. Its total variation on the union of the two caps centered at $\pm x$ of radius $\rho=\sqrt{2(1-1/B)(1+1/d)}$ is at least $B/(d+1)$. Indeed its integral against $x\cdot y$ is one, and off these caps $|x\cdot y|\le1-\rho^2/2$. Integrating in $x$ and bounding variation by $\sum_i|\nu_i|$ gives $B/(d+1)\le2rBp(\rho)$. This proves the exact lower bound.

Conversely let $\rho_0=\sqrt{2(1-1/B)}$. Take a chordal $\rho_0/d$ net of cardinality $J\le(1+2d/\rho_0)^d$ by packing. Choose $\lceil(1+\log J)/p(\rho_0(1-1/d))\rceil$ independent uniform points. The probability that some net point lies outside all caps of radius $\rho_0(1-1/d)$ is at most $e^{-1}$. A successful sample covers the sphere at radius $\rho_0$, so its convex hull contains the radius-$1/B$ ball by supporting hyperplanes. Triangulate the hull using its vertices and take continuous piecewise affine barycentric coordinates for $x/B$, extending each vertex weight by zero on simplices missing it. Evaluating $f$ at the sample points with these weights and multiplying by $B$ defines an admissible operator. The cap estimate gives the matching rank bound.

## Scope for the constant

The tested norm controls the error of a bounded-input bilinear game. In particular, a uniform approximation of the smoothing operator itself at the precision used in the spherical reduction cannot improve the first two asymptotic terms of heat truncation by changing bases or using a different linear observable. This conclusion concerns the operator before composition with a specific game. A near-extremal game could suppress the expensive degrees. The argument leaves this possibility open, as well as approaches through Gaussian duality such as [Heilman, Jones and Malavolta](https://arxiv.org/abs/2610.10477).
