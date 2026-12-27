# When normalized projection exactly optimizes a Gaussian vector game

Write $\Pi_j$ for orthogonal projection onto total Hermite degree $j$ on standard Gaussian space. For a bounded real profile $q$ on positive odd degrees let $Q=\sum q_j\Pi_j$, acting as zero on even degrees. For vector outputs of dimension $d$ put
$$
 V_d(q)=\sup_{n,f,g}\langle f,Qg\rangle,
 \qquad f,g\colon\mathbb R^n\longrightarrow\overline B^d
$$
with measurable tests and the Gaussian $L^2$ inner product. The Gaussian dual formulation of [Heilman, Jones and Malavolta](https://arxiv.org/abs/2610.10477) minimizes $V_1(q)$ under $q_1=1$, $|q_j|\le1$ to obtain the reciprocal real Grothendieck constant. We analyze the rank dependence for specified games. The scalar minimization remains open.

Let $F=X/|X|$ where $X$ consists of the first $d$ inputs. Pad inputs by independent Gaussians when necessary. The candidate value is
$$
 B_d(q)=\langle F,QF\rangle=\sum_{j\ {\rm odd}} q_j\|\Pi_j F\|_2^2.
$$

**Theorem 1 (signed games).** Suppose $q_1=1$ and $|q_j|\le 1-\delta$ for all odd $j\ge3$, with fixed $0<\delta\le1$. Uniformly over these profiles, with absolute positive constants $C,c$,
$$
 0\le V_d(q)-B_d(q)\le Cd\exp(-c\delta^2d).
$$
For a fixed finite profile, write $q_j=0$ above $2m+1$, taking $m$ minimal. If the polynomial
$$
 P(s)=\sum_{k=0}^m q_{2k+1}\frac{(1/2)_k}{k!}(1-s)^k
$$
is strictly positive on $[0,\infty)$, equality $V_d(q)=B_d(q)$ holds for all sufficiently large $d$. Here $(b)_k$ is the rising factorial. For instance this gives an exact eventual value for $Q=\Pi_1-a\Pi_3$ for every $0<a<1$.

**Theorem 2 (noise).** For $q_j=\rho^j$, $0<\rho<1$, equality $V_d(q)=B_d(q)$ holds whenever
$$
 d\ge9\quad\text{or}\quad
 d\ge3\ \text{ and }\ \rho^6+\frac{d+1}{d-2}\rho^4\le1.
$$
Consequently for Gaussian correlation $-\rho$ the minimum of $\mathbb E f(X)\cdot f(Y)$ among sphere-valued maps into $\mathbb R^d$ is $-B_d(q)$ in that range. Here $X,Y$ denote the full correlated inputs. This follows by splitting into odd and even parts. The even terms are nonnegative and the odd part is ball-valued. Equality is attained by normalized projection. In particular the result includes $d=3$ through $\rho=0.68$.

For context see [Hwang et al., Conjecture 1.1](https://arxiv.org/pdf/2111.01254), [Heilman](https://arxiv.org/abs/2306.03912) and [Theorem 1.6 of Sharp Hardness for MAX-3-CUT and Quantum MAX-CUT](https://arxiv.org/pdf/2608.00333), which states ranges through 0.5843 at rank three and 0.6 above rank three. We make no assertion of priority.

## 1. Removing the first chaos

Replace tests by their odd parts, and put $u=(f+g)/2$, $v=(f-g)/2$. Then $|u|^2+|v|^2\le1$ pointwise. Rotate the input space so the linear projections of all components of $u$ use only the first $d$ coordinates. Put $r=|X|$. By symmetry $QF=\alpha(r)F$. There is a constant matrix $A$ such that $h=u-AF$ has zero first chaos, because $\Pi_1 F=c_d X$ with $c_d=\mathbb E r/d$. In particular $\|A\|_{\rm HS}\le1/c_d=O(\sqrt d)$ by the norm of $\Pi_1 u$ and the chi mean formula. Self-adjointness and $(Q-\alpha)AF=0$ give
$$
 \langle f,Qg\rangle-B_d(q)=
 \langle h,(Q-\alpha)h\rangle+
 \langle v,(-Q-\alpha)v\rangle+
 \mathbb E[\alpha(|u|^2+|v|^2-1)].                 \tag{1}
$$
Here $\alpha$ in an operator expression denotes multiplication. In particular if $Q$ is positive semidefinite and $\alpha\ge0$, it suffices to dominate $Q$ by $\alpha$ on the odd subspace orthogonal to linear functions.

## 2. Signed profiles

By rotational equivariance and orthogonality,
$$
 \Pi_{2k+1}F=c_d X\frac{(1/2)_k}{(d/2+1)_k}L_k^{d/2}(r^2/2),
$$
where $L_k^{a-1}$ has generating function $(1-t)^{-a}\exp(-yt/(1-t))$ at argument $y$. Indeed an equivariant polynomial is $X$ times a polynomial in $r^2$, and the squared-norm weight for the latter is $d$ times the gamma probability of shape $d/2+1$ in $y=r^2/2$. For shape $b$ the mean of the generating function is $(1-t)^{b-a}$, and for shape $a$ the mean of the product at $t,z$ is $(1-tz)^{-a}$. Pairing with $F$ uses shape $(d+1)/2$ and prefactor $\mathbb E r$. These identities give the formula.

Put $s=r^2/d$. Here is a uniform tail estimate, with absolute positive constants $C,c$:
$$
 \mathbb E(1-\delta-\alpha)_+\le C\exp(-c\delta^2 d).             \tag{2}
$$
It suffices to handle $\delta^2 d$ sufficiently large, since $\mathbb E|\alpha|\le1$. Set $\eta=\delta/1000$, $a=d/2+1$, $K_0=\lfloor a\eta^2\rfloor$. Use the preceding projection formula first on $|s-1|\le\eta$. With $y=r^2/2$ we have $|y-a|\le2a\eta$. At $1\le k\le K_0$ take the generating function on the circle of radius $R=k/(4a\eta)\le\eta/4$. The real part of its logarithm is bounded above by
$$
 |a-y|R+(a+y)R^2/(1-R)\le k/2+k/4<k .
$$
Thus Cauchy's estimate gives
$$
 \frac{(1/2)_k}{(a)_k}|L_k^{a-1}(y)|
 \le (k/a)^k e^k R^{-k}=(4e\eta)^k .
$$
Summing this geometric majorant, the part of $\alpha$ through index $K_0$ differs from $c_dr$ by at most $c_dr\,4e\eta/(1-4e\eta)$. Here $c_d\sqrt d\le1$ and $1-c_d\sqrt d=\mathbb E(1-\sqrt s)^2/2\le1/d$ since $\mathbb E(s-1)^2=2/d$. Hence this partial sum is at least $1-\delta$ throughout the indicated shell.

The squared projection norms are
$$
 w_k=d c_d^2\frac{(1/2)_k^2}{k!(a)_k}\le\frac{k!}{(a)_k}.
$$
For integer $L=K_0+1$ the sum of these majorants over $k\ge L$ is
$$
 (a-1)\int_0^1 t^L(1-t)^{a-3}dt
 =\frac{L!}{(a)_L}\frac{L+a-1}{a-2},
$$
by the beta integral. It is exponentially small in $\eta^2d$ since $L!/ (a)_L\le (L/a)^L$ and $L/a\le1/2$. Thus the discarded contribution is exponentially small in $L^1$ by orthogonality. The complementary shell has probability at most $2\exp(-d\eta^2/8)$ by the chi-square moment generating function and Chernoff's bound. Use Cauchy–Schwarz and $\|\alpha\|_2\le1$ there. This proves (2).

In (1) the spectral upper bounds for $Q$ on $h$ and $-Q$ on $v$ are both $1-\delta$. The excess score is thus at most $O(d)$ times (2), since $|h|\le1+\|A\|_{\rm HS}$ and $|v|\le1$. This proves the first assertion. In particular for fixed gap the Gaussian vector optimum has expansion
$$
 V_d(q)=1-\frac{1-q_3}{2d}+O(d^{-2})
$$
by Stirling's formula for $w_0=(\mathbb E r)^2/d$, $w_1=w_0/(2d+4)$ and the beta tail above starting at $L=2$.


### Exactness for a finite profile

Consequently $\alpha=\sqrt s P_d(s)$ where $P_d\to P$ coefficientwise for fixed $m$. Indeed $c_d\sqrt d\to1$ and the explicit expansion
$$
 L_k^{a-1}(y)=\sum_{j=0}^k \frac{(a)_k(-y)^j}{(a)_j(k-j)!j!}
$$
gives the limit. Since $P/(1+s^m)$ is bounded below by a positive constant, $P_d$ is uniformly positive for large $d$. Thus $\alpha^{-1}\to1$ in $L^2$ by convergence in probability and the bounded fourth moments of $\sqrt d/r$ for large $d$.

For every scalar polynomial $w$ of degree at most $2m+1$, hypercontractivity and Cauchy–Schwarz now give $\mathbb E[w^2/\alpha]\le(1+o(1))\|w\|_2^2$, uniformly in the input dimension. By weighted Cauchy–Schwarz and duality, the projection of any bounded function $b$ onto these degrees has squared norm at most $(1+o(1))\mathbb E[\alpha b^2]$. Apply this componentwise to $h,v$ in (1) and use the factor $1-\delta$ on the contributing upper bounds. This proves exactness.

### What a gap would say about scalar rounding

In fact a gap of at least $\delta$ for some minimizing profile is equivalent to the following **linear error bound** for all finite mixtures of scalar odd Gaussian pairs bounded by one, with $c_j$ their averaged Hermite inner products and $I$ the reciprocal Grothendieck constant:
$$
 I-\left(c_1-\sum_{j\ge3}|c_j|\right)\ge\delta\sum_{j\ge3}|c_j|.       \tag{G}
$$
The forward implication follows by testing that profile. Conversely, impose $q_1=1$, $|q_j|\le1-\delta$ otherwise. For any finite collection of scalar pairs, finite-dimensional convex separation gives a common such profile with all scores at most $I$. Indeed the set of their simultaneous scores is a compact convex image of the product box by absolute summability. If it missed the lower orthant ending at $I$, a separating functional would have nonnegative coefficients, which we could normalize to a mixture whose minimum score over the box exceeded $I$, contrary to (G). Compactness and the finite intersection property now give a common profile for all pairs, necessarily minimizing.

Consequently if no minimizing profile has a uniform gap, for every $\epsilon>0$ there is a mixture with nonzero higher tail whose deficit is less than $\epsilon$ times that tail. Conversely, in the gap case every near-optimal mixture approaches the linear correlation $It$ in coefficient norm with distance at most $(1+2/\delta)$ times its deficit. Whether either branch holds for the unrestricted value remains unresolved.

## 3. A reciprocal weight for noise

For the noise profile $QF$ equals the conditional average of $F$ at $\rho X+\sqrt{1-\rho^2}Z$ with independent standard Gaussian $Z$. Set $a=\rho r/\sqrt{1-\rho^2}$. For $r>0$,
$$
 \alpha=\mathbb E\frac{a+Z_1}{|ae_1+Z|}
 =a\,\mathbb E\frac1{\chi_{d+2+2N}},
 \qquad N\sim{\rm Poisson}(a^2/2),
$$
where the chi variable is drawn conditionally on $N$. Indeed insert the integral for $b^{-1/2}$ with density $t^{-1/2}e^{-bt}/\sqrt\pi$ in $dt$, $b=|ae_1+Z|^2$. Absolute integrability follows from the bounded quotient. Taking the Gaussian expectation leaves the factor $a(1+2t)^{-d/2-1}\exp(-a^2t/(1+2t))$, giving the Poisson formula by expansion. Since $\mathbb E(1/\chi_j)=1/\mathbb E\chi_{j-1}\ge1/\sqrt{j-1}$ by gamma integration, Jensen yields
$$
 0<1/\alpha\le\sqrt{1+(d+1)(\rho^{-2}-1)/r^2}.       \tag{3}
$$

By (1) it suffices to prove, for every finite odd Hermite polynomial $w$ with zero first chaos,
$$
 \mathbb E[w^2/\alpha]\le\sum_{j\ge3}\rho^{-j}\|w_j\|_2^2,\qquad w_j=\Pi_jw. \tag{4}
$$
Indeed $\langle h,Qh\rangle$ componentwise is the supremum of $2\langle h,w\rangle$ minus the right side, by completing squares and truncating. Using the left side instead gives an upper bound $\mathbb E[\alpha h^2]$.

## 4. Two radial estimates

For $d\ge3$, on each total chaos $j$ we claim
$$
 \mathbb E[w_j^2/r^2]\le\|w_j\|_2^2/(d-2).          \tag{5}
$$
For $d\ge9$ and the full $w$ of (4) we also have
$$
 (d+1)\mathbb E[w^2/r^2]\le\sum_j j\|w_j\|_2^2.     \tag{6}
$$

Decompose in Hermite polynomials on the extra variables of degree $b$ and spherical harmonics of degree $\ell$ on the first $d$ coordinates. In each such sector the radial basis after extracting $r^\ell$ is $L_n^{a-1}(r^2/2)$ with $a=d/2+\ell$, of total degree $j=b+\ell+2n$. Indeed homogeneous polynomials decompose into harmonics times powers of the squared radius, and orthogonality against lower degrees follows from the gamma weight of shape $a$. The sectors remain mutually orthogonal with weight $1/r^2$.

On normalizing the radial basis in ordinary Gaussian norm, the matrix of the weighted form is
$$
 M_{nk}=\frac1{2(a-1)}\sqrt{\frac{C_{\min(n,k)}}{C_{\max(n,k)}}},
 \qquad C_n=(a)_n/n!.
$$
To see this, division by $r^2$ changes the gamma weight to shape $a-1$ with prefactor $1/(2(a-1))$. The generating functions give $L_n^{a-1}=\sum_{i=0}^n L_i^{a-2}$. Summing squared norms through index $p$ gives $\sum_{i=0}^p(a-1)_i/i!=C_p$. The diagonal proves (5).

For (6), write $B=b+\ell$ which is odd. The radial indices start at $n_0=1$ for $B=1$ and zero for $B\ge3$. With positive weights $p_n=1/\sqrt{C_n}$ the weighted row sum is
$$
 \sum_{k\ge n_0} M_{nk}\frac{p_k}{p_n}
 =\frac1{2(a-1)}
 \left(n-n_0+1+\frac{n+1}{a-2}\right).
$$
Here $\sum_{k>n}1/C_k=(n+1)/((a-2)C_n)$ by telescoping the ratio of successive terms. Multiply the row sum by $d+1$. Since $(d+1)/(d-2)\le10/7$ and $1/(a-2)\le2/5$, the result is at most $2n+4/7$ for $B=1$, and $2n+2$ otherwise. Both are at most $j$. Applying $2|x_nx_k|\le x_n^2p_k/p_n+x_k^2p_n/p_k$ proves (6).

## 5. Closing the noise estimate

Normalize $\|w\|_2=1$. Write $T=\sum_j\rho^{-j}\|w_j\|_2^2$. By (3) and Jensen,
$$
 (\mathbb E[w^2/\alpha])^2\le1+(d+1)(\rho^{-2}-1)\mathbb E[w^2/r^2].
$$
For $d\ge9$ put $J=\sum_j j\|w_j\|_2^2$. By (6) the right side is at most $1+(\rho^{-2}-1)J\le\rho^{-2J}\le T^2$ by convexity and $J\ge1$.

For $d\ge3$ use (5), the triangle inequality and Cauchy–Schwarz to get
$$
 \mathbb E[w^2/r^2]\le\frac1{d-2}\left(\sum_j\|w_j\|_2\right)^2
 \le\frac{\rho^3 T}{(d-2)(1-\rho^2)}.
$$
Since $T\ge\rho^{-3}$, division by $T^2$ bounds the squared ratio in (4) by $\rho^6+(d+1)\rho^4/(d-2)$. This gives precisely the other stated range.
