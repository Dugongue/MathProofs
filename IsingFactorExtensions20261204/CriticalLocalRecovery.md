# The local recovery cost at the signed tree-Ising endpoint

Let $T_d$ be the $d$-regular tree, $d\ge3$, with $b=d-1$. Let $Z_v$ be independent vertex labels. For a mean-zero, variance-one automorphism-equivariant factor $X$ of $Z$, write
$$
  e_r(X)=\mathbb E\left[(X_o-\mathbb E[X_o\mid Z|_{B_r(o)}])^2\right].
$$

**Theorem.** Suppose $\mathbb E[X_uX_v]=\theta^{d(u,v)}$ for $\theta=\pm b^{-1/2}$. There are constants $c_d,C_d>0$, independent of the factor and its label space, such that
$$
  \sum_{r=1}^N e_r(X)\ge c_d\log N-C_d .
$$
In particular any finitary realization of the free Ising spins at either critical endpoint has infinite mean coding radius. Moreover, there is an explicit mean-zero automorphism-equivariant Gaussian factor with exactly these correlations and
$$
 e_r(X)\ \sim\ \frac{4d}{\pi^2(d-2)}\,\frac1r .
$$
Thus the logarithmic order is attained among factors with the endpoint correlations. The Gaussian process is distinct from the binary Ising law, for which the matching upper bound and finitary existence remain open in this work.

The critical signed Ising law is an existing measurable factor by ferromagnetic observation recovery and the signed gauge reduction. Backhausz–Virág already give a Gaussian factor at the same endpoint and its spectral density in Example 10. The estimates here give a quantitative finite-input consequence of the singularity of that density. The proof uses a radial recurrence to extract the endpoint information from the exact path-product correlations, and then a dyadic martingale decomposition to compare arbitrary local approximants. [Backhausz–Virág, spectral measures of factors of IID](https://arxiv.org/pdf/1505.07412#page=6) · [Backhausz–Szegedy–Virág, Ramanujan graphings and correlation decay](https://arxiv.org/abs/1305.6784) · [Ferromagnetic observation recovery](https://github.com/openai/math/tree/main/preprints/The-sharp-factor-of-IID-threshold-for-the-free-Ising-model-on-regular-trees-September-26-2026)

## Endpoint spectral mass

Identify the tree with the Cayley graph of the free product of $d$ copies of $\mathbb Z/2$, rooted at its identity. On centered square-integrable functions of the IID input let $A=\sum_{|s|=1}U_s$, where $U_s$ shifts labels by the group action. Its spectrum lies in $[-2\sqrt b,2\sqrt b]$. One proof expands the Bernoulli space in the orthonormal basis of finite products of marked nonconstant single-label basis functions. Each orbit of the group on these products is an $\ell^2$-space of cosets modulo a finite stabilizer, since the stabilizer acts freely on any chosen point of the nonempty finite support. Coset indicators normalized in $\ell^2$ embed this representation into the regular one. Thus the regular-tree adjacency spectral bound applies on every orbit and their orthogonal sum. Standard IID uniform labels suffice by measurable simulation for every standard Borel IID label distribution.

Put $s_n=|\partial B_n(o)|$ with $s_0=1$ and $s_n=db^{n-1}$ for $n\ge1$. Define $p_n(A)=s_n^{-1}\sum_{|g|=n}U_g$. The radial adjacency recurrence gives $p_0=1$ and
$$
 p_n(2\sqrt b\cos t)=
 b^{-n/2}\frac{b\sin((n+1)t)-\sin((n-1)t)}{d\sin t}\quad(n\ge1).
$$
These polynomials are orthogonal against the root adjacency spectral measure
$$
 \mu_0(ds)=\frac{d}{2\pi}\frac{\sqrt{4b-s^2}}{d^2-s^2}\,ds,\qquad |s|\le2\sqrt b,
$$
with squared norms $1/s_n$. Indeed $p_n(A)\delta_o$ on the tree is the normalized uniform sphere function. The displayed root density is Kesten's adjacency law.

Let $f=X_o$ and let $\mu_f$ be its spectral measure for the shift-sum operator. The correlation hypothesis gives $\int p_n(s)\,d\mu_f(s)=\theta^n$. For $n\ge1$, multiplying each word of length $n$ on the left by one generator gives one word of length $n-1$ and $b$ of length $n+1$, and at $n=0$ it gives $d$ words of length 1. Therefore
$$
  (1+b\theta^2-\theta s)\,\mu_f(ds)=(1-\theta^2)\,\mu_0(ds)
$$
by equality on all polynomials. For either sign at the endpoint, write $I_\delta$ for the interval of length $\delta$ adjacent to the corresponding signed edge of the spectrum. Since the divisor is $|\theta|$ times the distance to that edge, the displayed density implies $\mu_f(I_\delta)\ge c\sqrt\delta$ for $0<\delta\le1$, for a constant depending only on $d$.

## Local approximation

For a centered function $g$ of labels in the ball of radius $r$ around the root, $\int p_n(s)\,d\mu_g(s)=0$ for $n>2r$ by independence of disjoint label sets. The entire spectral measure is then $q(s)\mu_0(ds)$ with the polynomial
$$
  q(s)=\sum_{n=0}^{2r}s_n\left(\int p_n\,d\mu_g\right)p_n(s).
$$
Equality follows by matching the integrals of every $p_n$. The trigonometric formula bounds $\|p_n\|_\infty\le(n+1)b^{-n/2}$. Also $\left|\int p_n\,d\mu_g\right|\le\|p_n\|_\infty\|g\|_2^2$. Summing gives $\|q\|_\infty\le C(r+1)^3\|g\|_2^2$. Since $\mu_0(I_\delta)\le C\delta^{3/2}$, the spectral projection $P_\delta=\mathbf 1_{I_\delta}(A)$ satisfies
$$
 \|P_\delta g\|_2\le C(r+1)^{3/2}\delta^{3/4}\|g\|_2.
$$

Write $f_r=\mathbb E[f\mid Z|_{B_r(o)}]$ and $g_j=f_{2^j}-f_{2^{j-1}}$ for $j\ge1$. Each $g_j$ has squared norm at most $e_{2^{j-1}}$ by orthogonal projection. Put $a_j=2^{j/2}e_{2^{j-1}}^{1/2}$. In the identity $f=f_1+\sum_{j=1}^k g_j+(f-f_{2^k})$, apply $P_\delta$ for $\delta=2^{-2k}$. The edge mass gives $\|P_\delta f\|_2\ge c\,2^{-k/2}$. Bound the first term and the sum by the local estimate, and the last term by $e_{2^k}^{1/2}$. Multiplying by $2^{k/2}$ yields
$$
 c\le C2^{-k}+C\sum_{j=1}^k2^{j-k}a_j + a_{k+1}.
$$
Since $\sum_{j=1}^k2^{j-k}<2$, the squared convolution is at most $2\sum_{j=1}^k2^{j-k}a_j^2$ by Cauchy–Schwarz. Squaring the inequality and summing from $k=1$ to $K$ now gives $c'K\le C'(1+\sum_{j=1}^{K+1}a_j^2)$, by summing the geometric weights over $k$. Since $e_r$ is nonincreasing, for $j\ge2$
$$
 a_j^2=2^j e_{2^{j-1}}\le 4\sum_{r=2^{j-2}+1}^{2^{j-1}}e_r .
$$
For every $N\ge2$, choose $K=\lfloor\log_2 N\rfloor$. This gives the claimed cumulative lower bound. For an Ising coding, $X_o$ is fixed given the ball labels where the coding radius is at most $r$, and its conditional variance is at most one everywhere. Thus $e_r(X)\le\mathbb P(R>r)$. The same argument gives a logarithmic lower bound on the accumulated Bayes error of the prediction of the critical spin from finite balls, since the conditional variance is at most four times the conditional Bayes error.

## Exact Gaussian asymptotic

For the positive endpoint, write
$$
 K(s)=\sqrt{\frac{1-\theta^2}{1+b\theta^2-\theta s}}.
$$
The kernel is square-integrable against $\mu_0$. Let $\zeta_v$ be independent standard Gaussians and use the radial coefficients of $K(A)\delta_v$ to define $X_v$ as their square-summable linear combination. This construction is equivariant and converges in $L^2$ and almost surely when summed over increasing balls. Its covariance is exactly $\theta^{d(u,v)}$. To see this directly, for $0<\alpha<\theta$ the summable-in-square vector with coefficients $\alpha^{d(u,v)}$ solves
$$
 (1+b\alpha^2-\alpha A)c=(1-\alpha^2)\delta_v
$$
by the radial adjacency recurrence. Thus its covariance coefficients are those of the resolvent with spectral density $(1-\alpha^2)/(1+b\alpha^2-\alpha s)$. The spectral densities converge to $K^2$ as $\alpha\uparrow\theta$, and are dominated when $\theta/2\le\alpha<\theta$ by a constant times the reciprocal distance to the upper spectral edge. That reciprocal distance is integrable against the root spectral law. The kernel covariance formula follows by dominated convergence against each $p_n$. The negative endpoint is the same construction with $K(s)$ replaced by $K(-s)$.

On the normalized sphere functions the coefficient at radius $n$ is $k_n=\sqrt{s_n}\int K(s)p_n(s)\,d\mu_0(s)$. In the coordinate $s=2\sqrt b\cos t$, it equals
$$
 \int_0^\pi W(t)\big[b\sin((n+1)t)-\sin((n-1)t)\big]\,dt,\qquad
 W(t)=\frac{2\sqrt{db}\sqrt{1-1/b}\cos(t/2)}
 {\pi(d^2-4b\cos^2t)}.
$$
The amplitude is smooth on $[0,\pi]$ and vanishes at $\pi$. Two integrations by parts give $\int_0^\pi W(t)\sin(mt)\,dt=W(0)/m+O(m^{-2})$. Hence
$$
 k_n=\frac{2\sqrt d}{\pi\sqrt{b-1}}\frac1n+O(n^{-2}).
$$
The independent input outside radius $r$ contributes an error $\sum_{n>r}k_n^2$; the claimed constant follows. Reflecting $s$ only changes the sign of odd coefficients.

## Finite-cluster sufficient condition for arbitrary signed bonds

For comparison, let $T$ be any tree of finite bounded degree, with deterministic parameters $\theta_e\in[-1,1]$. Put $p_e=|\theta_e|$. Suppose the independent edge percolation with probabilities $p_e$ has finite clusters almost surely at every vertex. There is one equivariant finitary signed-spin sampler for every such environment. Give the edges independent uniforms by assigning their generation to the smaller-priority endpoint and using neighbor ranks for disjoint local label channels. Give each vertex independent continuous marks and fair signs. On each open cluster choose its least-marked vertex, take its fair sign, and propagate the sign along open paths multiplying the signs of the edge parameters. Conditional on the open edges, the cluster seeds are independent and fair. On any finite connected subtree, the edge transitions reduce to the unique paths inside it. Given the edge percolation, signs on its open components are independent and fair because distinct such components cannot connect in the full tree. Integrating the independent open indicators gives each edge factor $(1+\theta_e\sigma_x\sigma_y)/2$, proving the exact free law. Finitary evaluation inspects the cluster and the neighbors needed to check its closed boundary. With the vertex-based edge-uniform rule, a cluster contained in $B_r(o)$ has a certificate in $B_{r+2}(o)$. For measure-zero ties, a fixed local choice of edge seed and a fixed equivariant fallback for a cluster whose minimum is tied preserve pointwise equivariance.

There is a quantitative electrical criterion for this construction. For $0<p_e<1$, at a root $o$, give the edge from the parent to $v$ resistance
$$
 R_e=(1-p_e)\bigg/\prod_{f\in[o,v]}p_f.
$$
If the effective conductance $C_\infty(o)$ from $o$ to infinity vanishes for all roots, the hypotheses hold. For any $r$, writing $C_r(o)$ for conductance to the radius-$r$ sphere, the chance that the cluster meets that sphere is between $C_r(o)/(1+C_r(o))$ and $2C_r(o)/(1+C_r(o))$. Lyons's percolation-capacity theorem supplies these inequalities, including the finite truncations. The upper bound transfers to the coding-radius tail with the two-step allowance. A zero edge probability is represented by deletion and a unit edge probability by zero resistance; the positive-probability cases already give the stated sufficient condition. This extends the usual finite-cluster construction to signed and nonuniform environments. It makes no claim about alternative finitary samplers in environments with positive conductance. [Lyons–Peres, Probability on Trees and Networks, Chapter 5](https://rdlyons.pages.iu.edu/prbtree/book_online.pdf#page=159) · [Marchal, The Best Bounds in a Theorem of Russell Lyons](https://projecteuclid.org/journals/electronic-communications-in-probability/volume-3/issue-none/The-Best-Bounds-in-a-Theorem-of-Russell-Lyons/10.1214/ECP.v3-997.pdf)

## A pointwise lower bound for every radius

In fact there is $a_d>0$ such that $e_r(X)\ge a_d/(r+1)$ at either signed endpoint for every $r\ge0$. Thus the critical Gaussian asymptotic above has the optimal order even radius by radius. For an Ising finitary factor this gives $\mathbb P(R>r)\ge a_d/(r+1)$.

Set $f=X_o$, $g=\mathbb E[f\mid Z|_{B_r(o)}]$, and $\nu=\mu_f+\mu_g$. The overlap of their spectral distributions satisfies
$$
 \int \left(\sqrt{d\mu_f/d\nu}-\sqrt{d\mu_g/d\nu}\right)^2\,d\nu
 \le \|f-g\|_2^2=e_r(X).
$$
Indeed, for a finite partition into spectral sets, the sum of squares of the differences of the norms of the projected vectors is bounded by $\|f-g\|_2^2$. Approximate the Radon–Nikodym derivatives by their conditional means on refining dyadic partitions of their values. The partition sums converge to the displayed integral by bounded convergence. In particular the same bound applies to the absolutely continuous parts if either distribution has atoms.

Make the change of variable $s=2\sqrt b\cos t$ and use the even densities on the full circle with normalized Haar measure. Here the density of $\mu_0$ is a positive constant depending on $d$ times $\sin^2 t/(d^2-4b\cos^2 t)$. The local polynomial $q$ above is nonnegative on the entire spectral interval, because it is a density against a measure positive on its interior. By the scalar Fejér–Riesz theorem there is a polynomial $Q$ of degree at most $2r$ with $q(2\sqrt b\cos t)=|Q(e^{it})|^2$. Write $p(t)=\sin(t)Q(e^{it})$ and $n=2r+1$. The trigonometric polynomial $p$ has degree at most $n$ and vanishes at both $0$ and $\pi$. Multiply the square roots of the densities by the bounded common factor that removes $(d^2-4b\cos^2 t)^{-1/2}$ and its constant. The spectral overlap inequality then gives
$$
 E^2:=\big\||p|-h\big\|_{L^2(\mathbb T)}^2\le C_d e_r(X),
$$
where $h(t)=\sqrt{1-b^{-1}}\,|\cos(t/2)|$ at the positive endpoint and $h(t)=\sqrt{1-b^{-1}}\,|\sin(t/2)|$ at the negative endpoint. Each $h$ is bounded and bounded below by a positive constant on a fixed neighborhood of the corresponding zero of $p$. [Dritschel–Rovnyak, Theorem 1.1](https://arxiv.org/abs/0903.3639)

It remains to bound this approximation error for a trigonometric polynomial of degree $n$ with a prescribed zero. With $F_j$ the Fejér kernel whose Fourier coefficients are $(1-|k|/(j+1))_+$, the kernel $V_n=2F_{2n-1}-F_{n-1}$ reproduces every polynomial of degree at most $n$. Nonnegativity and unit mass of each Fejér kernel give $\|V_n\|_1\le3$, and its Fourier coefficients give $\|V_n\|_2\le C\sqrt n$. Thus
$$
 \|p\|_\infty\le 3\|h\|_\infty+C\sqrt n\,E .
$$
If $E\ge n^{-1/2}$, the desired lower bound already holds. Otherwise $\|p\|_\infty$ is bounded by a constant depending only on $d$, and $\|p'\|_\infty\le Cn\|p\|_\infty$. For the derivative estimate, multiply by $z^n$ on the unit circle to obtain a polynomial of degree at most $2n$. Outside the circle its modulus at $|z|=1+1/(2n)$ is at most $e\|p\|_\infty$, by the maximum principle applied to the reversed polynomial. Apply Cauchy's derivative bound on disks of radius $1/(2n)$ centered on the circle, and then differentiate the factor $z^{-n}$.

Consequently $|p|$ stays below half the local positive lower bound for $h$ on an interval of length $c_d/n$ about the chosen endpoint. Integrating the squared gap on that interval gives $E^2\ge c'_d/n$ in the remaining case. This proves the pointwise claim uniformly over all realizations and label spaces. The Gaussian factor above attains the matching $1/r$ order. This does not give a finitary construction for the binary Ising law.
