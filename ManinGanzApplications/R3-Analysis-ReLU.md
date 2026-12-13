# A sharp lower bound for uniform approximation by shallow ReLU networks

**Catalogue 1005.** Fix $d\ge2$. Let $\Sigma_n$ consist of an arbitrary affine function plus at most $n$ real multiples of $(w\cdot x+b)_+$, with no restrictions on any parameters. Then for some $c_d>0$ and every $n\ge1$,

$$
\sup_{\|f\|_\infty+\operatorname{Lip}(f)\le1}
\inf_{S\in\Sigma_n}\|f-S\|_{L^\infty([0,1]^d)}
\ \ge\ c_d n^{-1/d}.
$$

Here the Lipschitz constant uses Euclidean distance. This treats the Lipschitz uniform case of [DeVore, Hanin and Petrova, Problem 3](https://arxiv.org/pdf/2012.14501#page=70). See also [Mao, Siegel and Xu, introduction](https://arxiv.org/pdf/2408.10996) for the rate question.

The argument uses a matrix of polynomial coefficients on a ball. Its radial indices record differences of degrees. Its angular indices record products of spherical polynomials. A single ridge gives bounded rank in the radial indices and rank one in the angular indices. A radial target gives the identity in both. The choice of integration weight makes the radial rank bound exact.

## 1. Orthogonal coordinates and one ridge

Let $B\subset\mathbb R^d$ be the unit ball. Give it the probability measure $\mu$ proportional to $(1-|x|^2)^a\,dx$, where $a=0$ for even $d$ and $a=1/2$ for odd $d$. Put

$$
b=d/2-1,\qquad \lambda=a+d/2\in\mathbb N,\qquad \gamma=\lambda-1/2 .
$$

Write $x=r\theta$, and use normalized area measure $\nu$ on the unit sphere. Under $\mu$, $u=r^2$ has density $u^b(1-u)^a/\mathrm B(b+1,a+1)$, independently of $\theta$. Here $\mathrm B$ denotes the beta function.

Let $Y_{\ell h}$ be a real orthonormal basis of spherical harmonics of degree $\ell$ in $L^2(\nu)$, with $Y_{01}=1$. For $0\le\ell\le k$, $k-\ell=2j$, define

$$
Q_{k\ell h}(x)=
\frac{r^\ell P_j^{(a,b+\ell)}(2r^2-1)}{N_{k\ell}}Y_{\ell h}(\theta),
\qquad E_{k\ell}=\frac{P_j^{(a,b+\ell)}(1)}{N_{k\ell}},
$$

where $P_j$ is the standard Jacobi polynomial and $N_{k\ell}>0$ normalizes the $L^2(\mu)$ norm. These are polynomials of degree $k$. They are orthonormal and each is orthogonal to every polynomial of smaller degree. Indeed the harmonic decomposition of a homogeneous polynomial of degree $p$ uses terms $r^{\ell+2i}Y_{\ell h}(\theta)$ with $\ell+2i=p$. After angular integration, the radial orthogonality is Jacobi orthogonality in $u$ against weight $u^{b+\ell}(1-u)^a$. Equivalently, the harmonic decomposition follows by splitting homogeneous polynomials of degree $p$ into harmonic ones and $|x|^2$ times homogeneous polynomials of degree $p-2$, recursively. For this split use the monomial inner product with squared norms $\eta!$ on $x^\eta$, making multiplication by $|x|^2$ adjoint to the Laplacian. Harmonics of different degrees are orthogonal on the sphere by their distinct spherical Laplacian eigenvalues.

The [Jacobi norm formula](https://dlmf.nist.gov/18.3) gives

$$
N_{k\ell}^2=
\frac{\Gamma(j+a+1)\Gamma(j+b+\ell+1)}
{\mathrm B(b+1,a+1)(2j+a+b+\ell+1)\,\Gamma(j+1)\Gamma(j+a+b+\ell+1)}.
\tag{1}
$$

We use $P_j^{(a,c)}(1)=\Gamma(j+a+1)/(\Gamma(a+1)\Gamma(j+1))$.

For $X\sim\mu$ and a unit vector $\omega$, the marginal of $\omega\cdot X$ has density $\kappa(1-t^2)^\gamma$ on $(-1,1)$, with $\kappa$ the normalizing constant. Given $t$, the conditional point has the form $t\omega+\sqrt{1-t^2}\,Z$, where $Z$ has a fixed rotationally invariant distribution on the unit ball of $\omega^\perp$. This follows by scaling the cross section. Thus the conditional average of $Q_{k\ell h}$ is a polynomial of degree at most $k$ in $t$, since odd transverse powers average to zero. It is orthogonal to all lower degrees and at $t=1$ its continuous extension equals $E_{k\ell}Y_{\ell h}(\omega)$. Consequently

$$
\mathbb E[Q_{k\ell h}(X)\mid \omega\cdot X=t]=
E_{k\ell}Y_{\ell h}(\omega)\frac{P_k^{(\gamma,\gamma)}(t)}{P_k^{(\gamma,\gamma)}(1)}.
$$

For a ridge $R(x)=(\omega\cdot x-c)_+$ with $|c|<1$ and $k\ge2$, [Rodrigues' formula](https://dlmf.nist.gov/18.5) gives

$$
\int_c^1 (t-c)(1-t^2)^\gamma P_k^{(\gamma,\gamma)}(t)\,dt
=\frac{(1-c^2)^{\gamma+2}}{4k(k-1)}
P_{k-2}^{(\gamma+2,\gamma+2)}(c).
$$

Indeed the integrand without $t-c$ is the second derivative of the right side with $c$ replaced by $t$. Both primitives vanish at $1$. Write $C_j^\eta$ for Gegenbauer polynomials and put

$$
W_k=4k(k-1)P_k^{(\gamma,\gamma)}(1)
\frac{C_{k-2}^{\lambda+2}(1)}{P_{k-2}^{(\gamma+2,\gamma+2)}(1)}.
$$

With inner products on the ball taken in $L^2(\mu)$, the exact formula is

$$
\frac{W_k}{E_{k\ell}}\langle R,Q_{k\ell h}\rangle
=\kappa(1-c^2)^{\gamma+2}
C_{k-2}^{\lambda+2}(c)\,Y_{\ell h}(\omega).
\tag{2}
$$

This uses proportionality of the symmetric Jacobi and Gegenbauer polynomials at parameter $\gamma+2=(\lambda+2)-1/2$. For $|c|\ge1$ the ridge is affine or zero on the ball and all these coefficients vanish.

## 2. A matrix with a rank bound and a norm bound

Fix an integer $m\ge1$, set $K=8m$, and let $H_1,\ldots,H_D$ be a real orthonormal basis on the sphere of restrictions of homogeneous polynomials of degree $m$. Restriction is injective by homogeneity, so

$$
D=\binom{m+d-1}{d-1},\qquad \sum_{i=1}^D H_i(\theta)^2=D.
$$

The sum of squares is rotation invariant and has integral $D$. Each product $H_iH_j$ is a sum of even spherical harmonics of degrees at most $2m$.

For $k=K+2(u-v)$ with $0\le u,v<m$ define

$$
G_k(f)=
\frac{W_k}{W_K}
\sum_{\substack{0\le\ell\le2m\\ \ell\ {\rm even}}}
\sum_h\frac{E_{K0}}{E_{k\ell}}\langle f,Q_{k\ell h}\rangle\,Y_{\ell h}.
$$

Form an $M\times M$ matrix, $M=mD$, by

$$
\mathcal A(f)_{(u,i),(v,j)}
=\int G_{K+2(u-v)}(f)(\theta) H_i(\theta)H_j(\theta)\,d\nu(\theta).
$$

**Rank.** For the ridge in (2), this entry equals

$$
\frac{\kappa E_{K0}}{W_K}(1-c^2)^{\gamma+2}
C_{K+2(u-v)-2}^{\lambda+2}(c)\,H_i(\omega)H_j(\omega).
$$

Indeed the spherical harmonic sum evaluates the product $H_iH_j$ exactly. The angular matrix has rank at most one. Put $p=\lambda+2$, a positive integer. The [Gegenbauer generating function](https://dlmf.nist.gov/18.12) is

$$
\sum_{s\ge0} C_s^p(c)z^s
=(1-e^{i\psi}z)^{-p}(1-e^{-i\psi}z)^{-p},
\qquad c=\cos\psi,\quad 0<\psi<\pi.
$$

Partial fractions give a sum of the two exponentials $e^{\pm i s\psi}$ times polynomials in $s$ of degree at most $p-1$. At $s=K+2(u-v)-2$ each sign gives columns in the span of the $p$ vectors $u^j e^{\pm2iu\psi}$, $0\le j<p$. Thus each neuron gives rank at most $2p$, regardless of the size of its coefficients, including when the poles approach each other. Every nonconstant input linear form can be normalized to unit length by positive homogeneity. Since affine terms vanish,

$$
\operatorname{rank}\mathcal A(S)\le 2pn\qquad (S\in\Sigma_n).
\tag{3}
$$

**Norm.** Uniformly in the displayed indices $6m\le k\le10m$, $\ell\le2m$, equation (1) and fixed-shift gamma ratios give

$$
N_{k\ell}\asymp_d m^{-1/2},\qquad
E_{k\ell}\asymp_d m^{a+1/2},\qquad
W_k\asymp_d m^{2\lambda+3}.
$$

Here $j$ and $j+b+\ell$ are both comparable to $m$. For the final estimate use $C_s^p(1)=\binom{s+2p-1}{2p-1}$. Thus every multiplier in $G_k$ is bounded by a constant $C_d$ independent of $m$. Orthogonality gives $\sum_k\|G_k(f)\|_2^2\le C_d^2\|f\|_{L^2(\mu)}^2$, summing over distinct $k$. For each block Bessel's inequality yields

$$
\sum_{i,j}\left|\int G_k H_iH_j\,d\nu\right|^2
\le\sum_i\|G_k H_i\|_2^2=D\|G_k\|_2^2.
$$

Each $k$ appears in at most $m$ blocks. We conclude that

$$
\|\mathcal A(f)\|_F\le C_d\sqrt M\,\|f\|_{L^2(\mu)},
\qquad \mathcal A(Q_{K01})=I_M .
\tag{4}
$$

The identity follows because $G_K(Q_{K01})=1$ and the other $G_k$ vanish. Here $Q_{K01}$ denotes the radial basis element with indices $(K,0,1)$.

## 3. A Lipschitz target

Write $q_m=Q_{K01}$. If $2pn\le M/2$, equations (3) and (4) imply

$$
\|q_m-S\|_{L^2(\mu)}\ge \frac1{\sqrt2 C_d}=:\eta_d .
$$

Indeed, on the kernel of $\mathcal A(S)$ the difference matrix acts as the identity, giving squared Frobenius norm at least $M/2$.

We next cut off the radial polynomial near $r=0,1$. For every $\eta>0$ there is a fixed smooth cutoff $0\le\chi\le1$ supported in $0<r<1$ such that for all sufficiently large $m$

$$
\|(1-\chi)q_m\|_{L^2(\mu)}<\eta,\qquad
\|\chi q_m\|_\infty+\operatorname{Lip}(\chi q_m)\le C_{d,\eta} m .
\tag{5}
$$

To verify this put $2r^2-1=\cos\theta$ and $j=4m$. The squared mass of $q_m$ as a measure in $\theta$ has density proportional to

$$
(\sin(\theta/2))^{2a+1}(\cos(\theta/2))^{2b+1}
P_j^{(a,b)}(\cos\theta)^2
$$

on $(0,\pi)$. Its normalizing integral is asymptotic to $1/(2j)$ by (1) after restoring the beta factor. On any compact interior interval the [Darboux formula, DLMF 18.15.4_5](https://dlmf.nist.gov/18.15) therefore gives the normalized density

$$
\frac{2}{\pi}
\cos^2\left((j+(a+b+1)/2)\theta-(2a+1)\pi/4\right)+o(1)
$$

uniformly. Integration over that interval tends to its length divided by $\pi$. Choose an interior interval of limiting mass greater than $1-\eta^2$ and take $\chi=1$ there. On the slightly larger compact interior support, the same formula gives $|P_j^{(a,b)}|=O(j^{-1/2})$. The [Jacobi derivative identity](https://dlmf.nist.gov/18.9) expresses its derivative as $(j+a+b+1)P_{j-1}^{(a+1,b+1)}/2$, hence the derivative is $O(j^{1/2})$ there. Division by $N_{K0}$ gives (5), including after zero extension outside the ball.

Use $\eta=\eta_d/2$ in (5). Then $g_m=\chi q_m$ has distance at least $\eta_d/2$ from every such network in weighted $L^2$ on $B$, hence also in uniform norm there. The function $g_m(2x-\mathbf1)$ on the unit cube has supremum norm plus Lipschitz constant at most $2C_{d,\eta}m$. Divide by this bound. Pulling any putative approximant back to the ball and undoing the scalar division preserves network width. The uniform error on the cube is thus at least $\eta_d/(4C_{d,\eta}m)$.

Finally choose $m=\lceil A_d n^{1/d}\rceil$ with $A_d$ sufficiently large. Since $M=m\binom{m+d-1}{d-1}\ge m^d/(d-1)!$, this ensures $2pn\le M/2$ and also puts $m$ above the cutoff threshold for every $n\ge1$. This proves the claimed lower bound. $\square$
