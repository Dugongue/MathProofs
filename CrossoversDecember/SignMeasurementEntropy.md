# Sharp entropy differences for product measurements from sign vectors

## Two measurements

On $\mathbb C^d$ consider the coordinate measurement $X$ and the measurement $Y$ with effects

$$
 M_\varepsilon=2^{-d}\varepsilon\varepsilon^*,\qquad
 \varepsilon\in\{-1,1\}^d .
$$

The sign vectors are columns, without normalization. Their averaged outer product is the identity. We distinguish both outcomes in an antipodal pair. Identifying each pair subtracts $\log 2$ from every output entropy below, per measured site. Natural logarithms are used.

For a probability vector $x$ let $q_d(x)$ be the output of $Y$ on the pure state with coordinates $\sqrt{x_j}$, so

$$
 q_d(x)_\varepsilon=2^{-d}\left(\sum_j\varepsilon_j\sqrt{x_j}\right)^2 .
$$

Write $H$ for Shannon entropy with $0\log0=0$, $u_d$ for the uniform law, and $L_d(x)=H(q_d(x))-H(x)$.

## Main result

On any finite product of systems of local dimensions $d_i\le8$, let $X$ and $Y$ now denote the joint outcomes when all sites use the corresponding measurement. The input density operator can be entangled. For prescribed one-site coordinate laws $x_i$,

$$
 \boxed{\ \min_{\rho \mid \mathcal L(X_i)=x_i}\big(H(Y)-H(X)\big)
       =\sum_i L_{d_i}(x_i).\ } \tag{1}
$$

The minimizers are exactly the pure product states whose local coordinates are $\pm\sqrt{x_{ij}}$, up to overall phase. Thus the single-site variational problem has an exact additive answer even under local marginal constraints.

For Rényi entropy $H_\alpha(p)=(1-\alpha)^{-1}\log\sum_j p_j^\alpha$, with the usual continuous extensions at $1$ and $\infty$, the **unconstrained** answer for every $1/2\le\alpha\le\infty$ is

$$
 \boxed{\ \min_\rho\big(H_\alpha(Y)-H_\alpha(X)\big)
       =\sum_i \big[H_\alpha(q_{d_i}(u_{d_i}))-\log d_i\big].\ } \tag{2}
$$

For $1/2<\alpha\le\infty$ the minimizers in (2) are exactly pure products of flat real sign vectors up to phase. The constants require only binomial sums, since $q_d(u_d)$ has entries $(d-2j)^2/(d\,2^d)$ with multiplicity $\binom dj$ for $0\le j\le d$.

The analytic input is proved in the accompanying [eight-sign comparison](EightSigns.md), including its finite integer certificates. We use both the clipping theorem (1) there and its power-moment corollary. The clipping theorem supplies strictness at the Shannon limit, where the power-moment comparison itself is an equality.

## Strict convexity of the local Shannon difference

For $x_j\ge0$ put $S=\sum_j\varepsilon_j\sqrt{x_j}$ and

$$
 J(x)=\sum_j x_j\log x_j-\mathbb E S^2\log S^2.
$$

This is homogeneous of degree one by $\mathbb E S^2=\sum x_j$. On the probability simplex, $L_d(x)=d\log 2+J(x)$.

We claim $J$ is strictly convex on the simplex. At positive $x$ and in a direction $y$, write $a_i=\sqrt{x_i}$, $z_i=y_i/x_i$, $B=\sum_i\varepsilon_i a_i z_i$ and $C=\sum_i\varepsilon_i a_i z_i^2$. Along the line the first two derivatives of $S$ are $B/2$ and $-C/4$. At points without vanishing sign sums, differentiation gives

$$
 J''(x;y)=\mathbb E[(SC-B^2)\log |S|].
$$

Indeed the constant terms cancel by $\mathbb E B^2=\mathbb E SC=\sum_i y_i^2/x_i$. Identically vanishing sign sums have $S=B=0$ along the line and contribute zero.

For $s>0$ put $w_t(s)=\min(1,t/s)$ and set $w_t(0)=1$. For $0<\delta<s$,

$$
 \int_\delta^\infty(1-w_t(s))\frac{dt}{t}
 =\log(s/\delta)-1+\delta/s.
$$

The clipping theorem gives $\mathbb E[(SC-B^2)(1-w_t(|S|))]\ge0$. The integral identity, cancellation of the constant term and the finite number of sign rows therefore give $J''\ge0$. If $z$ varies on the support, the integrand after expectation is strictly positive on an interval just below $\sum_i a_i$. Only aligned signs on the support contribute there and $SC-B^2$ is a strict weighted variance. Thus $J''>0$ on every nontrivial simplex segment away from isolated zeros. Drop coordinates zero throughout. The other signed sums are analytic in the segment interior and, unless identically zero, have finitely many zeros on compact interior subsegments. The first derivative is continuous across these zeros since $s^2\log s^2$ is continuously differentiable at zero. This proves strict convexity, including endpoints by continuity. Symmetry now implies that $u_d$ is the unique minimizer of $L_d$.

## One-site comparison and its equality case

Represent the input density matrix by a Gram matrix of vectors $v_j$ and regard their space as real with inner product given by the real part. Then $x_j=\|v_j\|^2$ and the sign law is $2^{-d}r_\varepsilon$ with $r_\varepsilon=\|\sum\varepsilon_jv_j\|^2$.

Let $g_j$ be the projections of a standard real Gaussian on these vectors. For a standard scalar Gaussian $G$, put $c=\mathbb E[G^2\log G^2]$. The expected value of $g_j^2\log g_j^2$ is $x_j\log x_j+cx_j$. The analogous formula for the signed sum of the projections has $r_\varepsilon$ in place of $x_j$. Taking the sign average cancels $c$, so

$$
 H(Y)-H(X)=d\log 2+\mathbb E J((g_j^2)_j)
 \ge d\log 2+J(x).
$$

Here Jensen uses the probability density $\sum_jg_j^2$ relative to the Gaussian law and the normalized vector of squares. Equality requires that vector to equal $x$ almost surely. Each pair of normalized nonzero Gaussian projections then agrees in absolute value. The union of the events that their sum or difference is zero has probability one, so one of these two centered Gaussian variables has zero variance. Consequently the nonzero $v_j/\sqrt{x_j}$ agree up to real signs. This gives exactly the signed pure state asserted in (1). Conversely these signs permute the outcomes.

## Conditioning on the other sites

Choose any ordering. Replace $X_i$ by $Y_i$ successively. At a given replacement let $Z$ denote the other outcomes, using $Y$ at earlier sites and $X$ at later ones. The law of $Z$ is unaffected by the replacement. Conditional on any $Z=z$ of positive probability there is a density operator on site $i$ giving both conditional laws. For example, contract the full density operator with the square root of the product effect for $z$ on both sides, trace out the other sites, and normalize.

By the chain rule and the one-site result the entropy increment is at least

$$
 \sum_z \Pr(Z=z)L_{d_i}(\mathcal L(X_i\mid Z=z))\ge L_{d_i}(x_i).
$$

Summing proves the lower bound. Product sign states attain it.

For equality, every replacement must be sharp in **every** ordering. In particular $X_i$ is independent of the hybrid tuple $Z$ by strict convexity, and each conditional state is a signed pure state with that site's fixed amplitudes. Taking each site first shows that the joint coordinate law is a product. Now take site $j$ first and $i\ne j$ second. Independence at the second step gives $X_i$ independent of $(Y_j,X_{-\{i,j\}})$. Consequently the law of $Y_j$ conditional on all other coordinate outcomes cannot change when just $X_i$ is varied in its support. The product support is connected by these changes, so that conditional law is constant.

For fixed amplitudes the sign law determines a signed pure state. Indeed for $k\ne l$, its expectation of $\varepsilon_k\varepsilon_l$ is twice the product of the real signed coordinates, by sign orthogonality. All conditional pure states at $j$ are therefore identical, and its marginal is pure. This holds at every site. Positivity forces the full state to be supported on the product of the marginal supports, a one-dimensional space. This proves the equality characterization.

## Rényi differences

For finite $\alpha\ne1$ in the stated range put $p=2\alpha$ and $N=2^d$. The one-point Hilbert version of the eight-sign theorem compares $\mathbb E r_\varepsilon^\alpha$ to

$$
 G_p((x_j^\alpha)_j),\qquad
 G_p(b)=\mathbb E\left|\sum_j\varepsilon_j b_j^{1/p}\right|^p.
$$

The former is at least the latter for $\alpha<1$, at most for $\alpha>1$. By homogeneity and averaging all coordinate permutations, the convexity or concavity of $G_p$ gives the same respective comparison between the latter expression and $G_p(u_d)\sum_j x_j^\alpha$. Thus the ratio of the output to input power sums is at least $N^{1-\alpha}G_p(u_d)$ for $\alpha<1$, at most that constant for $\alpha>1$. Equality occurs at flat real sign states. For $p>1$ the two strictness assertions of the power comparison and simplex curvature require exactly those states.

At each replacement apply this power-sum comparison conditionally, multiply by $\Pr(Z=z)^\alpha$ and sum over $z$. The ratio of the joint power sums satisfies the very same bound. Multiplying across the sites and converting to entropies gives (2). For equality with $1/2<\alpha<\infty$, $\alpha\ne1$, all positive-probability conditional states must be flat real sign states. The preceding independence and purity argument applies verbatim. At $\alpha=1$ use (1) and the unique minimizer of $L_d$.

Finally every joint sign probability is at most $\prod_i d_i/2^{d_i}$ by the norm of a product effect, while the largest coordinate probability is at least $1/\prod_i d_i$. The flat sign products attain both limits. Equality in the former bound requires support in the top eigenspace of a rank-one product effect, proving the assertion at infinity.

