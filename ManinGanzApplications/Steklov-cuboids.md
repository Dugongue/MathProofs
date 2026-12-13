# Hearing the side lengths of a cuboid

*Research draft for independent review · Catalogue 752 · AIM 1025*

**Theorem.** In dimension $d\ge3$ the unweighted Steklov spectrum of a Euclidean cuboid, with multiplicities, determines all its side lengths up to permutation. Agreement of the spectral multisets outside a bounded interval suffices. Given $d$ and an oracle approximating the ordered eigenvalues of the full spectrum to requested absolute errors, one can compute the ordered side lengths to any prescribed accuracy.

This addresses Conjecture 1.9 of [Girouard, Lagacé, Polterovich and Savo, *The Steklov spectrum of cuboids*](https://arxiv.org/pdf/1711.03075) (GLPS), [Mathematika 65 (2019), 272–310](https://doi.org/10.1112/S0025579318000414). We use their separation theorem. The first nonzero oscillation in a high-frequency window determines both the multiplicity of the shortest side and the volume. These allow us to subtract all contributions from previously recovered sides, including coincident periods. A separate finite search proves computability without testing equality of real numbers.

## 1. A smooth lattice parametrization

Use **full** lengths $L_i$. Put $V=\prod_i L_i$, $P=\sum_i V/L_i$ and $D=d-1$. Fix a nonempty proper set $I$ of trigonometric coordinates, with $p=|I|$ and $q=d-p$ hyperbolic coordinates. Write $B=\operatorname{diag}(L_i)_{i\in I}$. On $\mathbb R^p\setminus\{0\}$ define
$$
 F(y)=\frac{By-2h_q(y)}{\pi},\qquad
 h_q(y)_i=\arctan\left(\frac{\sqrt q\,y_i}{|y|}\right).
$$
For large $|n|$, let $y(n)$ solve $F(y)=n$. The map $y\mapsto B^{-1}(\pi n+2h_q(y))$ sends a ball of sufficiently large fixed radius about $\pi B^{-1}n$ into itself, with derivative $O(|n|^{-1})$ there. Every solution lies in the ball. Thus there is a unique smooth inverse in the exterior with bounded derivative. It commutes with coordinate reflections and preserves signs including zeros, since $|h_q(y)_i|\le\sqrt q\,|y_i|/|y|$.

For every $n\in\{1,2,\ldots\}^p$ of sufficiently large norm this sector contains a cluster of $2^q$ entries
$$
 \sigma=\frac{|y(n)|}{\sqrt q}+O_M(|n|^{-M})\qquad\text{for every }M.
 \tag{1}
$$
These exhaust the sector up to finitely many entries. Estimates here are for a fixed box.

Indeed, [GLPS, Theorem 2.6 and its proof](https://arxiv.org/pdf/1711.03075#page=9) give the complete separated count with finite exceptions. In a trigonometric coordinate the Robin conditions give
$$
 L_i\alpha_i=n_i\pi+2\arctan(\alpha_i/\sigma).
$$
For half-length $a_i=L_i/2$ the odd and even equations are $\alpha_i\cot(a_i\alpha_i)=\sigma$ and $-\alpha_i\tan(a_i\alpha_i)=\sigma$. Their positive branches alternate in intervals of width $\pi/L_i$. In every hyperbolic coordinate $\beta_j\tanh(a_j\beta_j)=\sigma$ or $\beta_j\coth(a_j\beta_j)=\sigma$. Thus $\beta_j=\sigma+O_M(\sigma^{-M})$ at high frequency. Since $\sum\alpha_i^2=\sum\beta_j^2$, we have $\sigma=|\alpha|/\sqrt q+O_M(|\alpha|^{-M})$. Substituting in the angles gives $F(\alpha)=n+O_M(|n|^{-M})$. The bounded inverse derivative proves (1), even when some $n_i$ stay small.

## 2. A spectral window

Fix a nonzero nonnegative $\chi\in C_c^\infty((1,2))$. Consider
$$
 W_R(t)=\sum_j \chi(\sigma_j/R)e^{it\sigma_j}.
$$
Replacing clusters by (1) costs $O_{t,M}(R^{-M})$ for every $M$, since there are $O(R^p)$ terms per sector and the summand has bounded derivative for fixed $t$. All finite exceptions disappear.

Write $f_R(n)=\chi(|y(n)|/(\sqrt q R))\exp(it|y(n)|/\sqrt q)$, extended by zero through the bounded interior where the inverse is unused. For large $R$ this is smooth and compactly supported. By sign symmetry the contribution of $I$, up to the preceding error, is
$$
 2^{q-p}\sum_{J\subseteq I}(-1)^{p-|J|}
       \sum_{n\in\mathbb Z^J} f_R(n).
 \tag{2}
$$
Coordinates outside $J$ are zero. Inclusion-exclusion matters because a crude count on the walls can exceed the oscillation being measured. The empty term vanishes. In dimension $r=|J|>0$ the restriction uses $B_J$ and the original $q$.

Apply Poisson summation with Fourier exponent $-2\pi i k\cdot n$. Substitute $n=F_J(Rz)$ on the support. The $k$-term for $k\in\mathbb Z^J$ becomes
$$
 \frac{R^r}{\pi^r}\int_{\mathbb R^r}
 e^{iR\Phi_k(z)}
 \chi(|z|/\sqrt q)\,e^{4i k\cdot h_q(z)}
 \det(B_J-2R^{-1}Dh_q(z))\,dz,\qquad
 \Phi_k(z)=t|z|/\sqrt q-2(B_J k)\cdot z .
 \tag{3}
$$
The determinant is positive for large $R$. For the infinite tail absorb $4k\cdot h_q(z)/R$ into the phase. After division by $|k|$ this corrected phase has uniformly bounded derivatives on the annulus and gradient bounded away from zero for $|k|$ and $R$ sufficiently large. Repeated integration by parts gives $O_N(R^r(R|k|)^{-N})$, summable for $N>r$. Thus only finitely many modes matter at each fixed $t$.

At $t=0$ only $k=0$ contributes at leading order. Terms of order $R^D$ come exactly from $q=1,J=I$, whence
$$
 \lim_{R\to\infty} R^{-D}W_R(0)
 =\frac{2^{1-D}}{\pi^D}P\int_{\mathbb R^D}\chi(|z|)\,dz .
 \tag{4}
$$
So both $D$ and $P$ are spectral.

Fix $t>0$. For the finite remaining modes the gradient can vanish only at $t=2\sqrt q\,|B_Jk|$, $k\ne0$. At such a resonance put $z=\rho\omega$ and $v=B_J k/|B_J k|$. The angular phase is $\rho(t/\sqrt q)(1-v\cdot\omega)$. At $\omega=v$ its Hessian in orthonormal tangent coordinates is $(\rho t/\sqrt q)\mathrm{Id}$. Away from a neighborhood of $v$ integrate by parts radially. On that neighborhood sphere stationary phase gives the factor
$$
 e^{i\pi(r-1)/4}\left(\frac{2\pi\sqrt q}{R\rho t}\right)^{(r-1)/2}
$$
multiplying the amplitude at $v$, with error $O(R^{-(r+1)/2})$ before the outside power $R^r$. Equivalently use local coordinates $1-v\cdot\omega=|u|^2/2$ with unit Jacobian at the origin and the quadratic stationary phase formula. The estimate is uniform in $\rho$ on the annulus. For $r=1$ sum over the two signs directly, retaining just the matching sign.

A resonant term is therefore $O(R^{(r+1)/2})$. Only $r=D$ survives after division by $R^{(D+1)/2}$, so again $q=1,J=I$. Define
$$
 C_D(t)=\frac{2^{1-D}}{\pi^D} e^{i\pi(D-1)/4}
 (2\pi/t)^{(D-1)/2}\int_0^\infty\chi(\rho)\rho^{(D-1)/2}\,d\rho \ne 0 .
$$
For $k\in\mathbb Z^d$ write $Lk=(L_i k_i)_i$ and $S(k)=\{i:k_i\ne0\}$. Summing (3) over choices of the omitted coordinate gives the spectral invariant
$$
 \begin{split}
 A(t)&=\lim_{R\to\infty}\frac{W_R(t)}{R^{(D+1)/2} C_D(t)}\\
 &=\sum_{\substack{k\in\mathbb Z^d,\ 2|Lk|=t\\0<|S(k)|<d}}
 \left(P-V\sum_{i\in S(k)}L_i^{-1}\right)
 \exp\left(4i\sum_{i\in S(k)} k_i\arctan\frac{L_i k_i}{|Lk|}\right).
 \end{split}
 \tag{5}
$$
Indeed the mode occurs once for each omitted $j\notin S(k)$ with coefficient $V/L_j$. There are finitely many modes in any bounded time interval. Formula (5) permits cancellations.

## 3. Recovering every length

Let $a$ be the minimum length and $m$ its multiplicity. No mode occurs before $2a$. At $2a$ the only modes are signed unit vectors on these $m$ axes. Their phases are all $e^{4i\arctan(1)}=-1$, so
$$
 A(2a)=-2m(P-V/a)\ne0.
$$
The first nonzero time gives $a$. Put $x=-A(2a)/(2P)$. Since $0<V/(aP)\le 1/m$, we have
$$
 m-1\le x<m,\qquad m=\lfloor x\rfloor+1,\qquad V=aP(1-x/m).
$$
The left endpoint includes the cube.

From (5) subtract the terms supported entirely on the recovered coordinates. Their combined weights use only $P,V$ and those coordinates. If lengths remain, write $b$ for the least remaining one. Every residual mode uses a remaining coordinate, hence has time at least $2b$. Equality forces a signed unit vector on one of the new axes. The residual value there is $-2m_b(P-V/b)$, determining its multiplicity $m_b$. This remains true if $b$ is a multiple of an earlier length or coincides with the norm of a mixed earlier mode. After at most $d$ steps all lengths have been determined. Finite changes of the spectrum do not affect any of the limits. This proves rigidity.

## 4. A finite search for each accuracy

For an effective inverse we avoid deciding whether a coefficient vanishes. First bound the box by finite data. Write $l=\min L_i$, $H=\max L_i$. The centered coordinate along a longest side is a boundary-mean-zero trial function. Its squared boundary norm on a pair of faces perpendicular to a shortest different coordinate is $VH^2/(6l)$. Thus
$$
 \sigma_1\le 6l/H^2\le 6/H .
$$
The one-dimensional fundamental theorem of calculus and Cauchy–Schwarz, averaged over the interval and summed over endpoints and directions, give
$$
 \|u\|^2_{\partial\Omega}\le (4d/l)\|u\|_\Omega^2+4H\|\nabla u\|_\Omega^2 .
$$
In the span of the first $K^d+1$ Steklov modes including the constant, choose a nonzero function orthogonal in volume to the $K^d$ Neumann product modes with all indices below $K$. The remaining Neumann frequencies are at least $\pi K/H$. Its boundary Rayleigh quotient is at most $\sigma_{K^d}$, giving
$$
 1/\sigma_{K^d}\le 4dH^2/(\pi^2 l K^2)+4H
 \le 24d/(\pi^2\sigma_1 K^2)+4H .
$$
Search by dovetailing for a positive lower bound on $1/\sigma_{K^d}-24d/(\pi^2\sigma_1K^2)$. Such a $K$ exists because $\sigma_{K^d}=O(K^{d/(d-1)})$ by the GLPS Weyl law and $d>2$. This gives a positive lower bound on $H$, hence on $l\ge\sigma_1 H^2/6$, as well as the upper bound on $H$. We obtain a compact rational box of ordered positive lengths.

To compute the forward data at boundary parameter $s\ge0$ use the one-dimensional Robin eigenvalues $\lambda_j(s,L)$, indexed from zero, of the form $\int |u'|^2-s(|u(0)|^2+|u(L)|^2)$. They are simple, continuous and strictly decreasing in $s$ by the endpoint derivative formula for a normalized eigenfunction. Products give the box Robin eigenvalues $\sum_i\lambda_{j_i}(s,L_i)$. Their zeros, with all tuples counted, are precisely the Steklov spectrum. For $j=0,1$ the eigenvalues tend to $-\infty$ by the two hyperbolic equations above. For $j\ge2$ they stay positive by the codimension-two Dirichlet constraint and are bounded above by their Neumann values. So a tuple has a unique nonnegative crossing exactly when at least one index is 0 or 1. Only the all-zero tuple crosses at zero.

At rational lengths and rational $s>0$ the interval values can be isolated by the two hyperbolic equations, the linear transition $s=2/L$ for $j=1$, and the trigonometric branches in Section 1. Specifically $j=1$ uses $n=0$ for $s<2/L$ and $j\ge2$ uses $n=j-1$. The zero-parameter values are Neumann values. Strict sign brackets at dovetailed rational trial points compute each positive crossing. For $\sigma_k$ it suffices to use indices at most $k$ in every coordinate, since lowering any one larger index gives at least $k+1$ strictly earlier crossings. Sorting approximate values preserves their maximum error, including at ties.

For effective continuity pull the Rayleigh quotient back to the unit box. After canceling volume, the energy terms have weights $L_i^{-2}$ and the pairs of boundary faces have weights $L_i^{-1}$. Thus if corresponding lengths have ratios in $[1/c,c]$, $c\ge1$, min-max bounds the ratios of positive eigenvalues within $[c^{-3},c^3]$.

Finally subdivide the ordered compact parameter box into rational cells of shrinking mesh, using one ordered rational representative per cell. At stage $n$ enclose the first $n$ eigenvalues over each cell by the preceding ratio estimate and outward-rounded forward approximations of error at most $2^{-n}$. Discard a cell if any interval misses its measured counterpart of error at most $2^{-n}$. The true point remains. The surviving union eventually has diameter below any prescribed tolerance. Otherwise compactness gives a subsequential limit separated from the true point but with every fixed eigenvalue identical, contradicting Section 3. A rational bounding box for the survivors therefore yields a terminating algorithm. No running-time estimate or a priori separation of side lengths is used.

