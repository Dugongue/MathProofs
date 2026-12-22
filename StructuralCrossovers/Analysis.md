# Quantitative complex Hanner inequalities and marginal purity

These informal proofs use the [regularized Hessian identity, equation (2)](../CrossBranchResolutions/HANNER.md) and the [all-purities frame construction](../ETFAllDimensionsAllPurities.lean). All phases $\xi_i$ are independent and uniform on the unit circle. All families are finite. Logs are natural.

## 1. A dimension-free remainder on both sides of two

For $x_i\ge0$ define

$$
F_p(x)=\mathbb E|\sum_i \xi_i x_i^{1/p}|^p,\qquad
N_p(x)=(\sum_i x_i^{2/p})^{p/2},\qquad
c_p=\tfrac p2\,3^{(p-4)/2}.
$$

Then $F_p-c_p N_p$ is convex for $0<p<2$ and concave for $2<p\le4$. In particular, for complex functions $f_i$ with integrable $p$-th powers and $0<p<2$,

$$
\mathbb E\int|\sum_i\xi_i f_i|^p-F_p((\int|f_i|^p)_i)
\ge c_p\left[\int(\sum_i |f_i|^2)^{p/2}-(\sum_i(\int |f_i|^p)^{2/p})^{p/2}\right].
$$

The inequality reverses for $2<p\le4$. In either range the original Hanner comparison is an equality precisely when the vectors $(|f_i|^p)_i$ lie almost everywhere on a single nonnegative ray, allowing zero.

**Proof.** At a positive point put $a_i=x_i^{1/p}$, $A=\sum_i a_i^2$, $S=\sum_i a_i\xi_i$. Given a real direction $h$, set $b_i=a_i^{1-p}h_i$ and $V=\Im(\overline S\sum_i b_i\xi_i)$. Orthogonality of characters gives

$$
\mathbb E V^2=\tfrac12(A\|b\|_2^2-(a\cdot b)^2)=:D/2,\qquad
\mathbb E|S|^2 V^2\le3A\mathbb E V^2.
$$

For the second claim write $V=\sum_{i\ne j}u_{ij}\xi_i\bar\xi_j$ with $u_{ij}=(b_i a_j-a_i b_j)/(2\mathrm i)$. In $SV$ the terms with multiplying index $k\ne j$ have frequencies $e_k+e_i-e_j$ of multiplicity at most two. Their squared norm is at most $2A\sum |u_{ij}|^2$. The remaining frequencies $e_i$ contribute $\sum_i|\sum_{j\ne i}a_j u_{ij}|^2\le A\sum|u_{ij}|^2$.

Regularize $F_p$ by replacing $|S|^p$ by $(\varepsilon+|S|^2)^{p/2}$. The cited identity gives

$$
\frac{\partial_h^2 F_{p,\varepsilon}}{2-p}
=\mathbb E(\varepsilon+|S|^2)^{(p-4)/2}
\left[V^2+\frac{\varepsilon}{p}|\sum_i b_i\xi_i|^2\right]
\ge \tfrac D2(\varepsilon+3A)^{(p-4)/2}.
$$

Here Jensen uses density $V^2/\mathbb E V^2$ and a decreasing convex power, with the zero case immediate. Direct differentiation gives $\partial_h^2 N_p=(2-p)A^{(p-4)/2}D/p$. On any compact interior segment the displayed lower bound tends uniformly to $c_p\partial_h^2 N_p/(2-p)$. Integrating against the nonnegative Green kernel for the endpoint chord gap and passing to the limit gives the stated curvature comparison. Continuity includes faces.

Normalize nonzero vectors $x=(|f_i|^p)_i$ by their coordinate sum, weighting the measure by that sum and normalizing to probability. Homogeneity and Jensen prove the integral assertions. On the simplex $N_p$ is strictly convex for $p<2$ and strictly concave for $p>2$, by the same second derivative on the relative interior of each segment after deleting common zeros. Equality therefore requires a constant normalized vector, which also suffices.

## 2. A quantitative rank test for Hilbert vectors

Let $v_i$ be complex Hilbert vectors with $\sum_i\|v_i\|^2=1$, and put $R=\sum_i v_i v_i^*$. For $0<p<2$ and $q=p/2$,

$$
\mathbb E\|\sum_i\xi_i v_i\|^p-F_p((\|v_i\|^p)_i)
\ge \frac{c_p q(1-\operatorname{tr}R^2)}
{4\mathrm e(2-q)\Gamma(1-q)\Gamma(1+q)}.
$$

Thus the gap controls the minimum total squared distance to a complex line, since that distance is $1-\lambda_{\max}(R)\le1-\operatorname{tr}R^2$.

**Proof.** Apply Section 1 to $f_i(g)=\langle g,v_i\rangle$ on standard complex Gaussian space on the span, normalized by $\mathbb E|\langle g,v\rangle|^2=\|v\|^2$. Gaussian rotation invariance and homogeneity bound the left side below by

$$
c_p\left(\frac{\mathbb E X^q}{\Gamma(1+q)}-1\right),
\qquad X=\sum_j\lambda_j Z_j,
$$

where $\lambda_j$ are the eigenvalues of $R$ and $Z_j$ independent mean-one exponentials. Indeed the squared modulus of each standard complex Gaussian coordinate has this exponential law by polar integration.

Set $B(t)=\prod_j(1+t\lambda_j)$. The Laplace transforms of $Z_1$ and $X$ differ by

$$
\frac{1}{1+t}-\frac1{B(t)}
\ge\frac{t^2(1-\operatorname{tr}R^2)}{2(1+t)B(t)}\ge0.
$$

The quadratic coefficient gives the first inequality. For $0<t<1$, $B(t)\le\exp(t)\le\mathrm e$. Integrate against $qt^{-1-q}/\Gamma(1-q)$ on that interval, discarding the nonnegative tail. This gives the claimed constant because integrating $1-\exp(-tx)$ against that density over the positive axis gives $x^q$ by integration by parts.

## 3. An entropy deficit for local observations of tight frames

On probability vectors put

$$
Y_x=|\sum_i \xi_i\sqrt{x_i}|^2,\qquad
J(x)=-\sum_i x_i\log x_i+\mathbb E(Y_x\log Y_x),
$$

using $0\log 0=0$. Let $N$ unit vectors form a tight frame in $\mathbb C^d\otimes\mathbb C^d$ and let $\rho_i$ be their first reduced density matrices. For a uniform unit vector $g$ in $\mathbb C^d$, set $x_i(g)=d\langle g,\rho_i g\rangle/N$. Write $u$ for the uniform law on the labels and $r=N^{-1}\sum_i\operatorname{tr}\rho_i^2$. Then

$$
J(u)-\mathbb E_g J(x(g))\ge \frac{dr-1}{24(d+1)}.
$$

In particular, equality of the two phase functionals characterizes maximal entanglement of every vector. For each $d\ge2$ and every $r\in[1/d,1]$ the theorem `equiangular_tight_frame_every_reduced_purity` in the cited construction realizes these hypotheses with $N=d^2+1$, common purity $r$ on both sides and squared overlaps $d^{-4}$. The bound holds separately on either side.

**Proof.** With $H(x)=-\sum_i x_i\log x_i$, Section 1 implies $J-H/3$ is concave. Indeed subtract the constant $1-c_p$ from $F_p-c_pN_p$ on the simplex and divide by $p-2<0$. The limit at two is $(J-H/3)/2$. To check this, differentiation of the exponent contributes $\mathbb E(Y_x\log Y_x)/2$ and differentiation of the amplitudes contributes $H/2$ by phase orthogonality. Also $\partial_p N_p|_{p=2}=H/2$. Delete zero coordinates first. Differentiation is valid since the amplitude derivatives are bounded for fixed $x$ near two and the power and its first derivatives extend continuously at zero there.

Tightness gives $\sum_i\rho_i=NI/d$ by partial trace. Hence $x(g)$ is a probability law of mean $u$. Concavity gives a lower bound of $(H(u)-\mathbb E H(x(g)))/3$, or one third the label average of $\mathbb E[Z\log Z]$ with $Z=d\langle g,\rho_i g\rangle$.

For a fixed label let $C=\rho_i-I/d$. The centered moments are

$$
\sigma^2=\mathbb E(Z-1)^2=\frac{d\operatorname{tr}C^2}{d+1},\qquad
\mathbb E(Z-1)^3=\frac{2d^2\operatorname{tr}C^3}{(d+1)(d+2)}\le 2\sigma^2.
$$

Indeed diagonalize $C$ and write a standard Gaussian as radius times independent uniform direction by polar coordinates. Its squared radius has moments $d(d+1)\cdots(d+k-1)$ from the transform $(1-t)^{-d}$. The Gaussian quadratic form has moment generating function $\prod_j(1-t\lambda_j(C))^{-1}$. Expanding its logarithm through order three and using trace zero gives the formulas. Each eigenvalue of $C$ is at most one.

Finally $z\log z-z+1\ge(z-1)^2/(2(1+z))$ for $z\ge0$ by the second derivative bound on the segment from one to $z$. Cauchy–Schwarz and $\mathbb E[(Z-1)^2(1+Z)]\le4\sigma^2$ give $\mathbb E[Z\log Z]\ge\sigma^2/8$, including constant $Z$. Averaging proves the bound. At minimal purity all $\rho_i=I/d$, so $x(g)=u$ identically.

