# From phase retrieval to observation of string packets

## An exact criterion for a uniform pencil inequality

Take $m\ge2r$, $r\ge2$ and $q=m-r$. Let $U$ be a complex $q\times m$ matrix of rank $q$. Take an $m\times r$ matrix $F$ whose columns form a basis of $V=\ker U$. For $x\in[-1,1]^m$ set
$$
D_x=\operatorname{diag}(x),\qquad
B(x)=\begin{bmatrix} U\\UD_x\end{bmatrix},\qquad
\eta(x)=\min_{|I|=q+1}\operatorname{diam}\{x_i:i\in I\}.
$$

The following three conditions are equivalent.

1. There is $c>0$ such that $\sigma_{\min}(B(x))\ge c\eta(x)$ throughout the cube, using the least gain on unit vectors.
2. $B(x)$ is injective at every point with $\eta(x)>0$.
3. Every $r$ rows of $F$ are independent and $F$ does phase retrieval. This means $|Fa|=|Fb|$ entrywise forces $Fa$ and $Fb$ to agree up to a single unimodular factor.

Moreover $\sigma_{\min}(B(x))\le\|U\|\eta(x)$ always. Choose $q+1$ indices realizing the minimum. A unit dependence vector on these columns is killed by $U$. In the second block subtract any of the chosen values times the first block to get the estimate.

The first condition implies the second. To deduce the third, a failure of row independence gives a nonzero $v\in V$ with at least $r$ zero coordinates. Set $x=0$ on its support and take distinct nonzero values elsewhere. Then $\eta(x)>0$ yet $B(x)v=0$.

Phase retrieval is equivalent to this implication for $v,w\in V$ with $v\ne0$,
$$
\operatorname{Im}(w_i\overline{v_i})=0\text{ for every }i
\quad\Longrightarrow\quad w\in\mathbb R v.
$$
Indeed the hypothesis gives equal magnitudes for $v+iw$ and $v-iw$. If one is a unit scalar times the other, the scalar cannot be $-1$, and solving gives a real multiple. Conversely split two vectors of equal magnitude into $v\pm iw$. The case $v=0$ is immediate and a real multiple gives the required phase in the other case.

If this implication fails, replace $v$ by $v+t w$ for a real $t$ avoiding finitely many values, making every zero of $v$ a zero of $w$. This preserves both real independence and the imaginary-part equalities. Set $x_i=w_i/v_i$ wherever possible and fill the common zeros with any real values. No $q+1$ entries can equal a single $s$, since then $w-sv\in V$ vanishes in at least $r$ places, contradicting row independence and $w\notin\mathbb R v$. Scale $x$ by a positive constant into the cube. We again have $\eta(x)>0$ and $B(x)v=0$.

To prove the uniform estimate assume the third condition. On the compact set of pairs of unit vectors $v,w\in V$ orthogonal for the **real** inner product, the norm of $(\operatorname{Im}(w_i\overline{v_i}))_i$ has a positive minimum $\delta$. Fix a unit $v\in V$ and write $D_x v=w+e$ by complex orthogonal projection onto $V$. Subtracting a real multiple of $v$ from $w$ leaves all imaginary parts unchanged. Hence
$$
\delta\operatorname{dist}(w,\mathbb Rv)
\le\|(\operatorname{Im}(w_i\overline{v_i}))_i\|
=\|(\operatorname{Im}(e_i\overline{v_i}))_i\|\le\|e\|.
$$
By row independence at least $q+1$ entries of $v$ have modulus bounded below by some fixed $\kappa>0$. This follows by minimizing the $(q+1)$st largest modulus on the unit sphere in $V$. For every real $s$ at least one of these entries has $|x_i-s|\ge\eta(x)/2$. Therefore
$$
\kappa\eta(x)/2 \le \operatorname{dist}(D_x v,\mathbb Rv)
\le (1+1/\delta)\|e\|.
$$
Since $U$ is bounded below on $V^\perp$, this gives $\|UD_xv\|\ge c'\eta(x)$ on that unit sphere in $V$.

For arbitrary $a=v+h$ with $v\in V$ and $h\in V^\perp$,
$$
\|h\|\le C\|Ua\|,\qquad c'\eta(x)\|v\|\le\|UD_xa\|+\|U\|\|h\|.
$$
Use $\eta(x)\le2$ to conclude. Rescaling extends the estimate to any fixed bounded set of real offsets, with a possibly different constant.

For $r\ge2$ a real $U$ cannot have this uniform property. Its kernel contains two independent real vectors, violating the imaginary-part implication. This obstruction concerns the entire cube. It alone does not rule out a particular real design at specific arithmetic frequencies.

## An explicit Gaussian integer construction

Let $m\ge4r-4$. Use nodes $0,\ldots,2r-2$ followed by $j+i$ for $j=0,\ldots,m-2r$. Let $F$ evaluate polynomials of degree at most $r-1$ at these nodes. Any $r$ rows are independent by the Vandermonde determinant.

Suppose $P,Q$ give equal magnitudes. The polynomial $|P(t)|^2-|Q(t)|^2$ in real $t$ has degree at most $2r-2$ and vanishes identically by its $2r-1$ zeros. In $|P(t+i)|^2-|Q(t+i)|^2$ the two leading coefficients are still zero. Indeed for $P$ with highest two coefficients $a,b$ in slots $r-1,r-2$, shifting changes the second slot to $b+i(r-1)a$ without changing $2\operatorname{Re}(\bar a b)$. The remaining degree bound $2r-4$ and the $2r-3$ or more shifted samples give an identity there as well.

If either polynomial vanishes identically so does the other. Otherwise write $R=P/Q$, $R^\#(z)=\overline{R(\bar z)}$. The identities on the two lines imply rational identities
$$
R(z)R^\#(z)=1,\qquad R(z)R^\#(z-2i)=1.
$$
Thus $R^\#$ is periodic with nonzero period. A rational function with such a period has no finite poles, and a nonconstant polynomial changes under translation by comparing the first coefficient below the leading term. Thus $R$ is constant and has modulus one.

For each $j>r$ in one-based indexing place a row of $U$ on indices $1,\ldots,r,j$. Its entries are the signed $r$ by $r$ minors of those $r+1$ rows of $F$, deleting one row at a time with alternating signs. By determinant expansion $UF=0$, and the entries in the last $q$ columns form a nonsingular diagonal matrix. These coefficients are Gaussian integers.

For related phase retrieval results see [Bodmann and Hammen on low-redundancy frames](https://arxiv.org/abs/1302.5487) and [Wellershoff on two-line magnitude data](https://arxiv.org/abs/2202.03733). The polynomial argument above establishes all the properties used here.

## Sharp observability for arbitrary positive lengths

Use the [trace norm and weighted input norm](../EngineStringCodes/Proof.md) for $m$ strings with positive lengths $\ell_i$. The number of complex reports is $q+2a+b$ with up to $a$ arbitrary changes and $b$ marked erasures pointwise. Observation time satisfies $T\ge2\sum_i\ell_i$. Assume $F$ as in condition 3 exists, as it does for $m\ge4r-4$.

Here is the exact test at any specified order $s\ge-1$. For every $q+1$ element set $I$ choose one reference index $j\in I$. There must exist a fixed $c>0$ such that
$$
\max_{i\in I}\|n\ell_i/\ell_j\|_{\mathbb R/\mathbb Z}\ \ge c n^{-1-s}
\qquad(n=1,2,\ldots).
\tag{1}
$$
The number of sets is finite. Attainability is equivalent to (1), and the same matrix attains every order that passes. Orders below $-1$ fail by a single high mode.

For necessity discard $2a+b$ fixed rows of any design. If (1) fails at a single simultaneous zero, it fails also at all its multiples. Otherwise failure produces unbounded $n$ at which the left side times $n^{1+s}$ tends to zero. At $\omega=\pi n/\ell_j$ select on each string in $I$ a nearest nonzero frequency, eventually given by the nearest integer to $n\ell_i/\ell_j$. Their offsets from $\omega$ are uniformly $o(\omega^{-1-s})$. Use a unit dependence among the $q+1$ surviving columns, multiplying each coefficient by $\omega$ divided by the corresponding derivative multiplier. The packet norm at order $s$ is comparable to $\omega^{-s}$. Cancellation of the common phase leaves trace size $o(\omega^{-s})$ over the bounded interval. Even a finite family of supplementary scalar linear readings cannot repair this, by forming disjoint combinations as in [the channel lower bound](../EngineStringCodes/Proof.md).

For sufficiency use $U$ as the base mixer. Fix any target frequency $\lambda$ of string $j$ and let $\lambda_i$ be a nearest signed nonzero frequency of each string to $\lambda$. The real offsets $x_i=\lambda_i-\lambda$ are uniformly bounded. On every set $I$ apply (1) with the absolute mode number of its chosen reference frequency. This number is comparable to $1+|\lambda|$, and each distance to an integer is bounded above by a constant times the frequency diameter on $I$. Thus $\eta(x)\ge c'(1+|\lambda|)^{-1-s}$.

A left inverse of $B(x)$ has norm $O(1/\eta(x))$, for instance by inverting on its image and projecting. Multiply its $j$th row by $\eta(x)$ and split into two bounded rows $A,C$ of length $q$. Then $P(t)=A+tC$ satisfies $P(x_i)U_i=\eta(x)\mathbf1_{i=j}$ with $U_i$ the $i$th column. Use the Fourier test
$$
P(z-\lambda)\prod_{i=1}^m\frac{\sin(\ell_i z)}{z-\lambda_i}.
$$
The [simultaneous Fourier estimate](../EngineStringPencils/Proof.md) applies unchanged. It uses only bounded offsets, bounded linear coefficients and $m\ge4$. Namely these functions come from time kernels supported within radius $\sum_i\ell_i$, are bounded on the real line by $C(1+|z-\lambda|)^{1-m}$ with uniformly bounded sum over the centers, and isolate the target with gain at least $c''|\lambda|\eta(x)$. The resulting squared measurements sum to at most a constant times the squared observed norm and dominate the desired input norm squared. Encode $U$ with $q+2a+b$ Vandermonde rows as in [the moving fault proof](../EngineStringCodes/Proof.md) to finish.

## Algebraic lengths

Let $\rho$ be the smallest rational rank of any set of $q+1$ lengths. If $\rho=1$ there is exact simultaneous coincidence. Otherwise the infimum order is
$$
s_*=\frac1{\rho-1}-1.
$$
Indeed the [simultaneous approximation argument](../EngineStringPorts/Proof.md) for a minimizing set gives arbitrarily large $n$ with maximum distance $O(n^{-1/(\rho-1)})$. On each set choose $\rho-1$ ratios independent together with one. The [Subspace Theorem estimate](../EngineStringPorts/Proof.md) gives the reverse inequality with any positive power slack. These two facts and (1) give the infimum. At equality (1) is the exact criterion, and the [field norm argument](../EngineStringPencils/Proof.md) proves it if all lengths belong to a field of degree $\rho$. The code recognizes this sufficient condition in the supplied power-basis format.

