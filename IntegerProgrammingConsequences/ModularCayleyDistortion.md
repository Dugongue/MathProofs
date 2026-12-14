# Sharp Hilbert distortion for Cayley graphs of powers of a cycle

Let $G=(\mathbb Z/q\mathbb Z)^r$, with $q\ge2$ arbitrary and $r\ge1$. Count each pair $\{g,-g\}$ of nonzero elements once, including when $g=-g$. For an allowable number $d$ of distinct pairs generating $G$, let $W_q(r,d)$ be the maximum of the least Hilbert distortions of their unweighted word metrics.

**Theorem.** Uniformly over all parameters, with absolute constants,

$$
\boxed{\displaystyle
W_q(r,d)\asymp
\min\!\left\{
d,\ \sqrt{d\big(1+(d-r)\log q\big)},\
\log(2q^r/d)
\right\}.}
$$

The modulus may be composite. Even a single generator beyond the minimum can raise the order of distortion from $\sqrt d$ to $d$ when $\log q\gtrsim d$. For bounded $q$, reaching linear distortion at sparse degrees requires a positive fraction of redundant generators.

For the spectral construction of hard Abelian Cayley graphs see [Newman and Rabinovich](https://theoryofcomputing.net/articles/v005a006/) and the code quotient method of [Khot and Naor](https://arxiv.org/abs/math/0510547). We extend the [fixed-prime repetition argument](CayleyRedundancy.md) by controlling lengths in the dual over a ring and using the [bound for finite groups of Clifford translations](CliffordQuotients.md) for the upper estimate.

## 1. Reduction and upper bounds

Write $A=\mathbb Z/q\mathbb Z$ and put $t=d-r$. The minimum number of generators is $r$, by reduction modulo a prime divisor of $q$. The [general Abelian Cayley graph bound](AbelianCayleyDistortion.md) gives the two upper estimates $O(d)$ and $O(\log(2q^r/d))$ and a matching lower bound for their minimum when $d\ge2r$. In that case $t\ge d/2$, so the middle term is at least a constant times $d$. Hence we need only treat $r\le d\le2r$.

Use signed representatives of residues of smallest absolute value. For $v\in A^m$ denote their $\ell_1$ and Euclidean norms by $|v|_1$ and $|v|_2$. The former is also called Lee length. A generating set defines a surjection $A^d\to G$ with kernel $C$ of order $q^t$. The word metric is the quotient of $|\cdot|_1$ by $C$, by collecting signed generator steps. It lies between the quotient of $|\cdot|_2$ and $\sqrt d$ times this quotient. The latter Euclidean product metric on $A^d$ before taking the quotient is the product of cycle geodesic distances. Replacing each cycle by a regular polygon with chord distance changes all distances by at most a factor $\pi/2$ after rescaling. Translation by $C$ now acts by Clifford translations of a Hilbertian metric. The finite quotient bound gives distortion $O(\sqrt{1+t\log q})$ for the Euclidean quotient. This proves the remaining upper estimate.

## 2. A code with long dual words

For $1\le t\le d/2$, put

$$
m=\min\{d,\lceil2t(1+\log q)\rceil\},\qquad
S=q^{t/m},\qquad Q=q/S .
$$

Thus $m\ge2t$, $S\ge e^{0.15}$ since $m/t\le3+2\log q$, and $Q\ge\sqrt q$. We need a subgroup $C_0\subseteq A^m$ of the form

$$
C_0=\{(u,Mu):u\in A^t\}
$$

for an $(m-t)\times t$ matrix $M$. Orthogonality of vectors is with respect to the usual dot product in $A$.

**Lemma.** For all sufficiently large $m$, with a universal $c>0$, one can arrange that every nonzero $w\in C_0^\perp$ has $|w|_1\ge c m S$. One may simultaneously require that each nonzero vector in $C_0$ have more than two nonzero entries. For every such graph code, a uniform $u\in A^m$ has distance at least $c m Q$ from $C_0$ in Lee length with probability at least $1/2$, after decreasing $c$ if necessary.

**Proof.** Write $N_m(v)$ for the number of integer vectors of $\ell_1$ length at most $m v$. We use

$$
N_m(v)\le [2e(v+1/2)]^m,\qquad
N_m(v)\le \exp(Cm\sqrt v)\quad(0<v\le1).
\tag{1}
$$

The first bound follows by adjoining unit cubes and comparing with the $\ell_1$ ball of radius $m(v+1/2)$. For the second, weight each integer coordinate $z$ by $\exp(-|z|/\sqrt v)$. The one-dimensional sum is $1+2/(e^{1/\sqrt v}-1)$ and each counted vector contributes at least $\exp(-m\sqrt v)$.

Draw $M$ with independent uniform entries. If $w=(w',w'')$ has additive order $a>1$, the probability of membership in $C_0^\perp$ is at most $a^{-t}$. Indeed $w'=-M^{\mathsf T}w''$ requires that $w''$ already have order $a$. Each independent dot product with $w''$ is then uniform on the unique order-$a$ subgroup of $A$. Such a $w$ has all signed entries divisible by $g=q/a$. The expected number of nonzero dual vectors with $|w|_1\le c m S$ is therefore bounded by

$$
\sum_{\substack{a\mid q\\ a>1}}
a^{-t}\big(N_m(cS/g)-1\big),\qquad g=q/a.
\tag{2}
$$

Fix $c$ sufficiently small. We show (2) tends to zero uniformly as $m$ grows.

* If $g\le S/10$, the first estimate in (1) bounds the summand by
$$
[2e(c+g/(2S))]^m g^{t-m}\le (1/2)^m g^{-m/2}.
$$
The sum tends to zero even over all positive integers $g$.
* If $g>S/10$ and $a\ge q^{1/4}$, the second estimate gives a bound $\exp(Cm\sqrt{10c}) S^{-m/4}$. There are at most $cmS$ contributing integers $g$, since otherwise $N_m(cS/g)=1$. This sum also tends to zero because $S\ge e^{0.15}$.
* If $1<a<q^{1/4}$, we have $S/g\le q^{-1/4}$. The second estimate gives $N_m(cS/g)\le\exp(Cm\sqrt c\,q^{-1/8})\le 2^{t/2}$, since $(3+2\log q)q^{-1/8}$ is bounded. The summand is at most $a^{-t/2}$. For $t$ tending to infinity the sum over all integers $a\ge2$ tends to zero. For bounded $t$ and growing $m$, the bound $m\le t(3+2\log q)$ implies $cm q^{-1/4}<1$ eventually, so every such summand vanishes. These alternatives give uniform convergence by first fixing a large threshold for $t$.

To control the primal code, group nonzero $u$ supported on at most two coordinates by their order $a$. There are at most $2m^2a^2$ possibilities for each order. The entries of $Mu$ are independent uniform elements of the subgroup of order $a$. The probability that at most one entry is nonzero is at most $m a^{-(m-t-1)}$. Summing the product of the bounds over all $a\ge2$ gives $o(1)$, since $m-t\ge m/2$. Both requirements therefore hold simultaneously for large $m$.

Finally the relative size of the union of Lee balls of radius $cmQ$ centered at the $q^t$ codewords is at most $N_m(cQ)/Q^m$. For $Q\ge10$ the first bound in (1) gives at most $(1/2)^m$. For $\sqrt 2\le Q<10$ the second gives at most $(e^{C\sqrt{10c}}/\sqrt2)^m$ for small $c$, which is below $1/2$ for large $m$. This proves the lemma.

## 3. Repetition and the detecting characters

If $m$ is below the threshold of the lemma and $m=d$, the trivial distortion lower bound one suffices. If $m$ is below the threshold and $m<d$, then $q$ is bounded by the definition of $m$. Take $M=0$. The two Lee length conclusions still hold after decreasing $c$, since nonzero lengths are at least one and the proportion of points outside the code is at least $1/2$.

Let $b=\lfloor d/m\rfloor$. Repeat each coordinate $b$ times and pad with zeros to define $R:A^m\to A^d$. Set $C=R(C_0)$, $X=A^d/C$ and $H=R(A^m)/C\subset X$. The code $C$ is a graph over $t$ chosen coordinates, one copy of each input coordinate, so $X\cong A^{d-t}=G$ by eliminating these coordinates. For large $d$ each nonzero word of $C$ has support larger than two. This follows from the lemma for large $m$ and from $b\ge3$ otherwise. Thus the images of the $d$ coordinate vectors are nonzero and pairwise distinct up to sign. Bounded $d$ needs only the trivial lower bound one.

For a uniform $h\in H$ its word distance from zero is distributed as $b$ times the Lee distance from a uniform vector in $A^m$ to $C_0$. Its mean square is at least $c_1 d^2Q^2$, since $bm\ge d/2$.

A character indexed by $v\in C^\perp$ is nontrivial on $H$ precisely when $R^{\mathsf T}v\ne0$. In that case $R^{\mathsf T}v\in C_0^\perp$ and

$$
|v|_2^2\ge c_2 m S^2.
\tag{3}
$$

Indeed if $m=d$, Cauchy–Schwarz gives this from $|v|_1\ge cmS$. If $m<d$, then $S\le e^{1/2}$ by the definition of $m$. The entries are integers in signed representatives, so

$$
|v|_2^2\ge |v|_1\ge |R^{\mathsf T}v|_1\ge cmS.
$$

This proves (3) in both cases.

Take a noncontracting Hilbert embedding $f$ of $X$ with Lipschitz constant $L$. Fourier expansion with normalized counting measure, averaging over independent $x\in X$ and $h\in H$, gives

$$
c_1d^2Q^2
\le \mathbb E\|f(x+h)-f(x)\|^2
=2\sum_{v: \ R^{\mathsf T}v\ne0}\|\widehat f(v)\|^2.
$$

On the coordinate steps, using $\sin(\pi u/q)\ge2u/q$ for $0\le u\le q/2$, we get

$$
dL^2\ge \sum_{j=1}^d\mathbb E_x\|f(x+e_j)-f(x)\|^2
\ge\frac{16}{q^2}\sum_{v\in C^\perp}|v|_2^2\|\widehat f(v)\|^2.
$$

By (3) and $SQ=q$, these inequalities imply $L^2\gtrsim dm$. Since $m\asymp\min(d,1+t\log q)$ for $t\ge1$, this proves the claimed lower bound.

For $t=0$ take $X=H=A^d$ with the standard generators. The average Lee length is at least $dq/8$ by direct summation, and every nonzero frequency has squared signed length at least one. The same Fourier estimates give $L^2\gtrsim d$, finishing the proof.
