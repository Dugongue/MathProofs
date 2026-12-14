# How many coordinates does an optimal matrix orbit embedding need?

## Result

Let $\mathbb F=\mathbb R,\mathbb C$ or $\mathbb H$, put $b=\dim_{\mathbb R}\mathbb F$, and take $r\ge1$ and $n\ge2$. Equip

$$
X=\mathbb F^{r\times n}/G_r,\qquad
G_r=O(r),\,U(r),\,\mathrm{Sp}(r)
$$

respectively with $d([A],[B])=\min_{T\in G_r}\|A-TB\|_F$. The least Hilbert distortion is $\sqrt2$. **The minimum real dimension attaining it is exactly**

$$
N=n+b\binom n2.
$$

Already the cone of matrices of rank at most one forces this dimension. On its unit sphere alone the corresponding minimum is $N-1$.

More quantitatively, a specified finite subset of the cone, of size $O(n^{10})$, admits no map into $\mathbb R^{N-1}$ of squared distortion at most

$$
2+10^{-21}n^{-8}.
$$

The constants are deliberately conservative. No linearity, equivariance, homogeneity or regularity hypothesis on the embedding is needed.

In the real case this answers the question about decreasing the target dimension in [Blum-Smith, Derksen, Mixon, Qaddura and Vose, Proposition 17 and §4.2](https://arxiv.org/pdf/2506.04425). Their proposition already proves the real distortion and gives the sharp map. The dimension assertion requires excluding every other map. [Cahill, Iverson, Mixon and Willey, Theorem 3](https://arxiv.org/pdf/2603.23643) also consider near-optimal maps for real phase retrieval through a max filter bank. The obstruction here applies regardless of how the map is constructed. The general finite-dimensional attainment conjecture for arbitrary closed-orbit isometry groups remains outside this result.

## 1. From orbit distances to a cone of projectors

Use the real inner product $\langle A,B\rangle=\operatorname{Re}\operatorname{tr}(A^*B)$. The real trace is cyclic, including for quaternionic matrices, by $\operatorname{Re}(xy)=\operatorname{Re}(yx)$. Quaternionic column vectors are right modules.

The map $[A]\mapsto P=(A^*A)^{1/2}$ takes values in the real space of Hermitian matrices of dimension $N$. For $Q=(B^*B)^{1/2}$, write

$$
d([A],[B])^2=\|P\|_F^2+\|Q\|_F^2-2m,
\qquad
m=\|AB^*\|_*=\|PQ\|_*,
$$

where $\|\cdot\|_*$ is the sum of singular values. Indeed the maximum real trace against a unitary matrix equals that sum by singular value decomposition. In the polar factorizations $A=UP,\ B=VQ$, the partial isometries $U,V$ preserve the nonzero singular values of $UPQV^*$ because the range and initial space of $PQ$ lie in the supports of $P,Q$. These arguments use only orthonormal bases. For completeness, a positive Hermitian matrix over any of the three fields has an orthonormal eigenbasis by maximizing the real quadratic form on the sphere, using real Lagrange multipliers to obtain an eigenvector and passing to its invariant orthogonal complement. Applying this to $A^*A$ and normalizing the nonzero images of its eigenvectors gives the needed singular value decomposition.

Put $a=\operatorname{Re}\operatorname{tr}(PQ)$. We have $a\le m$. If a unitary $T$ realizes $m=\operatorname{Re}\operatorname{tr}(TPQ)$, Frobenius Cauchy-Schwarz gives

$$
\begin{aligned}
m&=\operatorname{Re}\operatorname{tr}
  \big((P^{1/2}Q^{1/2})(Q^{1/2}TP^{1/2})\big)\\
&\le \sqrt{a\,\operatorname{Re}\operatorname{tr}(TPT^*Q)}
 \le \tfrac12(a+\|P\|_F\|Q\|_F).
\end{aligned}
$$

Consequently $d^2\le\|P-Q\|_F^2\le 2d^2$.

Write $(t,u)$ for the orbit of $t e_1u^*$, with $t\ge0$ and $u$ a unit column of length $n$. With $P_u=uu^*$ the preceding formulas become

$$
d((t,u),(s,v))^2=t^2+s^2-2ts|u^*v|,\qquad
\|P_u-P_v\|_F^2=2-2|u^*v|^2. \tag{1}
$$

Thus the rank-one cone has a concrete metric independent of $r$.

## 2. Equality on angular circles

Normalize a candidate map $f$ so $d\le\|\Delta f\|\le Dd$, and translate $f(0)$ to zero when the origin is present. Write $f_t(u)=f(t,u)$. For orthonormal $u,v$ and $t>0$, the curve

$$
g(\theta)=t^{-1} f_t(u\cos(\theta/2)+v\sin(\theta/2))
$$

is $2\pi$-periodic, is $D/2$-Lipschitz and has $\|g(\theta+\pi)-g(\theta)\|\ge\sqrt2$. Parseval for its complexified Hilbert Fourier coefficients yields

$$
\tfrac12\le\sum_{k\ \mathrm{odd}}\|\widehat g_k\|^2
\le\sum_k k^2\|\widehat g_k\|^2\le D^2/4.
$$

The last bound follows also by applying Parseval to difference quotients and taking limits first in finite sums. Thus $D\ge\sqrt2$. At equality only the constant and the first harmonics survive. Since the continuous squared distance between opposite values has minimum at least two and mean two, the first harmonic has constant norm $1/\sqrt2$. Its cosine and sine vectors therefore have equal norm and are orthogonal.

Any two unit lines lie on one such circle. Multiply the second representative on the right by a unit scalar to make the inner product real nonnegative and orthogonalize. Hence for all $u,v$ at the same radius,

$$
\|f_t(u)-f_t(v)\|^2=t^2\|P_u-P_v\|_F^2. \tag{2}
$$

Define $Q_u=P_u-I/n$ and $H_0$ to be the space of traceless Hermitian matrices. The $Q_u$ span $H_0$. Coordinate vectors give the diagonal part, and the differences of the projectors for $(e_i\pm e_j a)/\sqrt2$, where $a$ ranges over the standard real orthonormal basis of $\mathbb F$, give every off-diagonal direction. Averaging the projectors of any orthonormal basis gives $I/n$. By centering distances at such an average and polarizing (2) we get

$$
f_t(u)=c(t)+tU_tQ_u,\qquad
c(t)=n^{-1}\sum_i f_t(e_i),
$$

where $U_t:H_0\to H$ is a real linear isometry into the target. Indeed the centered Gram matrices agree, so linear relations are preserved. This proves the unit-sphere claim, including attainment by $u\mapsto Q_u$.

## 3. Why the cone requires a further coordinate

Assume the target has dimension $N-1$. Then $U_t$ is onto. The center $c$ is Lipschitz, and $U_t$ is locally Lipschitz for $t>0$ by evaluating its formula on a fixed finite basis among the $Q_u$. Work at a common differentiability radius of $c$ and $U_t$. This suffices for differentiability of every $f_t(u)$ simultaneously.

If $u\perp v$, the function $s\mapsto\|f_s(u)-f_t(v)\|^2-s^2-t^2$ is nonnegative by (1), and zero at $s=t$ by (2). Its derivative gives

$$
\langle f'_t(u),U_t(Q_u-Q_v)\rangle=1.
$$

Sum over an orthonormal basis of $u^\perp$, using $\sum_{v\perp u}Q_v=-Q_u$ for that basis. This gives $\langle f'_t(u),U_tQ_u\rangle=(n-1)/n$. The derivative of $tU_tQ_u$ already contributes precisely this amount since $\|U_tQ_u\|^2=(n-1)/n$ is constant. Thus $c'(t)$ is perpendicular to all $U_tQ_u$ and vanishes. Since $c(0)=0$, absolute continuity forces $c=0$. But then $\|f_t(u)\|=t\sqrt{1-1/n}<t$, violating the lower bound from the origin. This proves the exact dimension assertion.

## 4. A finite certificate with a distortion gap

Here is an independent quantitative version of the lower dimension bound. Set

$$
\varepsilon=10^{-4}n^{-2},\quad
\eta=\varepsilon^2,\quad \beta=\eta/64,\quad
\delta=\beta^2/4,\quad t_0=1/(8\sqrt n).
$$

We have $\delta>10^{-21}n^{-8}$. Take the following $M=n+b n(n-1)\le4n^2$ directions $S$,

$$
e_i,\qquad (e_i\pm e_j a)/\sqrt2\quad(i<j,\ a\in\mathcal B),
$$

where $\mathcal B$ is the standard real orthonormal basis of $\mathbb F$. Each direction extends to an orthonormal basis in $S$, using the opposite sign and the remaining coordinate vectors when needed. For distinct lines the possible absolute inner products are $0,1/2,1/\sqrt2$ by direct inspection. For the same pair of indices and distinct phases use $|1\pm\bar a a'|=\sqrt2$.

Divide $[t_0,1]$ into $L=\lceil(1-t_0)/\varepsilon\rceil$ equal intervals. At each endpoint include every line in $S$. For every distinct pair in $S$ at that radius, use the circle of §2 starting at the first and passing through the second at angle $2\arccos|u^*v|$. Include all $K$ equally spaced points starting at angle zero, with $K$ the smallest multiple of $24$ at least $4/\beta$. Both lines occur among these points. Finally include the cone vertex. This gives at most

$$
1+(L+1)\left(M+K\binom M2\right)=O(n^{10})
$$

points. Suppose a normalized map of these points into $\mathbb R^{N-1}$ has $D^2\le2+\delta$.

### Angular estimate

On each sampled circle let $g_j$ denote the normalized values of §2. Take discrete Fourier coefficients $a_k$ with the average normalization and frequency representatives $-K/2<k\le K/2$. Opposite pairs and successive pairs give

$$
\sum_{k\ \mathrm{odd}}\|a_k\|^2\ge1/2,\qquad
\sum_k\lambda_k\|a_k\|^2\le(2+\delta)/4,\qquad
\lambda_k=\left(\frac{\sin(\pi k/K)}{\pi/K}\right)^2.
$$

Indeed successive normalized source distances are $2\sin(\pi/(2K))\le\pi/K$. We have $\lambda_1\ge1-4/K^2$, and for $|k|\ge2$,

$$
\lambda_k-\lambda_1\mathbf 1_{k\ {\rm odd}}\ge k^2/4
$$

by $\lambda_k\ge4k^2/\pi^2$ and $|k|\ge3$ in the odd case. Subtraction gives $\sum_{|k|\ge2} k^2\|a_k\|^2\le\delta+8/K^2\le\beta^2$. Cauchy-Schwarz bounds the norm of the tail at each sample by $2\beta$.

Write the first harmonic as $p(\theta)=A\cos\theta+B\sin\theta$. At every sample, opposite pairs imply $\|p\|\ge1/\sqrt2-2\beta$. Its mean squared norm is at most $(2+\delta)/(4\lambda_1)\le1/2+\beta^2$. Since $\|p(\theta)\|^2+\|p(\theta+\pi/2)\|^2$ is twice this mean, the squared norm differs from $1/2$ by at most $4\beta$ at each sample. For the designated second line at angle $\theta$, the point $\theta/2+\pi/2$ is also sampled by the choice of $K$. Now

$$
p(\theta)-p(0)=2\sin(\theta/2)p(\theta/2+\pi/2).
$$

The squared norm differs from $2\sin^2(\theta/2)$ by at most $16\beta$. The discarded tails change the difference vector by at most $4\beta$, and the first harmonic difference has norm at most two. Thus for all $u,v\in S$,

$$
\left|\|f_t(u)-f_t(v)\|^2-t^2\|P_u-P_v\|_F^2\right|
\le\eta t^2. \tag{3}
$$

### Centers and spanning estimates

Write $c_t=n^{-1}\sum_i f_t(e_i)$, $z_t(u)=f_t(u)-c_t$ and $q=1-1/n$. By centering (3),

$$
|\langle z_t(u),z_t(v)\rangle-t^2\langle Q_u,Q_v\rangle|\le2\eta t^2.
\tag{4}
$$

In detail, a zero-sum linear combination with coefficients $\alpha$ paired with another with coefficients $\gamma$ has inner product equal to $-\frac12\sum_{ij}\alpha_i\gamma_j d_{ij}^2$ for the corresponding image distances. Here both coefficient lists have absolute sum at most two. The same calculation gives $\|c_{t,E}-c_t\|\le\sqrt{2\eta}\,t$ for the average $c_{t,E}$ on any orthonormal basis $E$ in $S$, because both projector averages equal $I/n$.

For any $A\in H_0$ we have $\sum_{u\in S}\langle A,Q_u\rangle^2\ge\|A\|_F^2/4$. Indeed coordinates contribute the squared diagonal norm, and each pair of signs contributes at least twice the square of the corresponding real component of $A_{ij}$, by expanding the squares of $(A_{ii}+A_{jj})/2\pm\operatorname{Re}(A_{ij}a)$. Thus the projector Gram matrix has $N-1$ eigenvalues at least $1/4$, by the equality of nonzero eigenvalues of the Gram and frame operators. By (4) the perturbation from the scaled Gram matrix has operator norm at most $2M\eta t^2\le t^2/8$. The target dimension is $N-1$, so for every target vector $w$,

$$
\sum_{u\in S}\langle w,z_t(u)\rangle^2\ge (t^2/8)\|w\|^2. \tag{5}
$$

### Movement between shells

For consecutive radii $t,s=t+h$, use $\Delta$ for the forward difference. We have $\|\Delta f(u)\|\le2h$, $\|\Delta c\|\le2h$ and $\|\Delta z(u)\|\le4h$. For any $v\perp u$ in $S$, expansion and (3) yield

$$
2\langle\Delta f(u), f_t(u)-f_t(v)\rangle
\ge 2th+h^2-\|\Delta f(u)\|^2-\eta t^2.
$$

Average over a basis $E$ containing $u$, assigning zero to the $u$ summand. Using the sharper $\|\Delta f(u)\|^2\le(2+\delta)h^2$ and the center estimate gives

$$
\langle\Delta f(u),z_t(u)\rangle\ge qth-3h^2-3\eta,
$$

since $2h\sqrt{2\eta}\le 2h^2+\eta$. Reversing the radii gives $\langle\Delta f(u),z_s(u)\rangle\le qsh+3h^2+3\eta$. Replacing $z_s$ by $z_t$ costs at most $8h^2$. Therefore

$$
|\langle\Delta f(u),z_t(u)\rangle-qth|\le12h^2+3\eta.
$$

On the other hand $2\langle\Delta z(u),z_t(u)\rangle=\|z_s(u)\|^2-\|z_t(u)\|^2-\|\Delta z(u)\|^2$. By (4) the analogous error for $\Delta z(u)$ is at most $9h^2+2\eta$. Subtracting and applying (5) yields

$$
|\langle\Delta c,z_t(u)\rangle|\le24(h^2+\eta),\qquad
\|\Delta c\|\le144n(h^2+\eta)/t.
$$

Now $Lh^2\le\varepsilon$, $L\eta\le2\varepsilon$ and $\|c_{t_0}\|\le2t_0$. Telescoping gives

$$
\|c_1\|\le 2t_0+432n\varepsilon/t_0
\le (0.25+0.3456)/\sqrt n.
$$

But the mean squared norm of $f_1(e_i)$ is at least one by the vertex distances. Its variance about the center is at most $q+2\eta$ by (4). Thus $\|c_1\|^2\ge1/n-2\eta$, a contradiction. This proves the finite obstruction.
