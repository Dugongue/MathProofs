# A logarithmic saving for orders of abelian planar difference sets

Write $v(t)=t^2+t+1$. A planar difference set of order $n$ in a finite abelian group $G$ of size $v(n)$ is a set $D$ of size $n+1$ representing each nonzero group element exactly once as an ordered difference. Count an order only once, regardless of how many groups or sets occur.

**Theorem.** The number of integers $2\le n\le X$ admitting such a set and having at least two distinct prime factors is

$$
\ll \frac{X}{(\log X)^{3/2}}.
$$

Consequently the number of admissible orders through $X$ is $\pi(X)+O(X/(\log X)^{3/2})$, by Singer's construction and the elementary bound on higher prime powers.

Peluse proved the asymptotic for cyclic point groups. The displayed error estimate in her paper involves iterated logarithms. The argument below gives a fixed power of the logarithm and allows arbitrary abelian point groups. We use her quartic reciprocity step and the quadratic surface from her prime-order case. [Peluse, Theorem 1.2 and Sections 5–6](https://arxiv.org/pdf/2003.04929)

Three ingredients give the saving. A single stabilizer accounts for the entire part of the group supported at small primes, outside a thin set of orders. An Eisenstein norm identity then leaves just one large prime factor of the group order. On a quadratic surface, the forbidden residues at the prime factors of $n$ can be included in the same sieve as primality. This last step uses uniform congruence counting on homogeneous spaces. The theorem leaves the existence of individual exceptions open.

## 1. Localizing the fixed points

Let $M$ be the group of numerical multipliers, viewed faithfully modulo the exponent of $G$. Put $m=|M|$. After a translation $M$ stabilizes $D$, and every prime dividing $n$ is a multiplier. For nonsquare $n$, every multiplier has odd order modulo each prime $q\mid v(n)$. In particular every $p\mid n$ is a square modulo every such $q$, and a fourth power when $q\equiv1\bmod 4$. These are the classical multiplier facts in [Gordon, Theorems 2, 3 and 5](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v1i1r6/pdf/#page=2). We discard square orders throughout at cost $O(\sqrt X)$.

Here and below $(a/p)$ in a residue test denotes the Legendre symbol. For any subgroup of multipliers the fixed points form a subgroup $U$ of $G$. The unique pair giving a nonzero fixed difference is itself fixed term by term. Hence

$$
|U|=v(d),\qquad d=|D\cap U|-1.
$$

If $1<|U|<|G|$, then $1\le d\le\sqrt n$. Indeed each other coset contains at most one point of $D$, as all differences in $U$ are used. Thus $n-d\le v(n)/v(d)-1$, giving the claim. For related use of fixed subplanes see [Cinna Davis and OpenAI Codex, numerical multipliers](https://itsdavis.com/solved-conjectures/results/abelian-planar-difference-sets/).

Fix $A\ge2$. Put $L=\log X$, $Y=L^{8A}$, $T=Y^{20}$, and $Z=T^4$. We may take $X$ sufficiently large. Outside $O_A(X/L^A)$ composite orders, we have

1. Every nonidentity multiplier fixes fewer than $Y$ points of $G$.
2. $m>T$.

For the first assertion count all $n$ with $v(d)\mid v(n)$ and $Y\le v(d)$, $1\le d\le\sqrt X$. The number of roots of $v$ modulo $u$ is at most $\tau(u)$, by simple lifting away from three and the absence of roots modulo nine. The total is at most

$$
\sum_d \tau(v(d))\left(\frac{X}{v(d)}+1\right)
\ll X Y^{-3/8}+X^{5/8},
$$

using $\tau(u)\ll u^{1/8}$.

For the second assertion suppose $m\le T$. Take a prime $p\mid n$ with $p\le\sqrt X$. Any prime $q>Z$ dividing $v(n)$ divides $p^m-1$. For fixed $p,m$ there are $O(TL)$ possibilities for $q$, by the size of this integer. Each pair $p,q$ allows at most $2(X/(pq)+1)$ orders, by the Chinese remainder theorem. Summing costs

$$
\ll T^2 L\left(\frac{XL}{Z}+\sqrt X\right).
$$

The remaining $v(n)$ have only prime factors at most $Z=L^{640A}$. Discard $n\le\sqrt X$. By accumulating prime factors with repetition, find a divisor $u$ between $X^{1/3}$ and $X^{1/3}Z$. Again use the root bound. With $\eta=1/(2000A)$ the cost is

$$
\ll X^{1-\eta/3}
\prod_{p\le Z}(1-p^{-1+\eta})^{-2}
= X^{1-\eta/3+o(1)},
$$

since the logarithm of the product is $O(Z^\eta)=o(L)$. This proves both assertions.

Let $B$ be the subgroup comprising all primary components for primes at most $Y$, and put $b=|B|$. Then $b<Y$. Otherwise $B$ has a subgroup of order in $[Y,Y^2]$ by accumulating prime factors. All subgroups are stable under scalars, and the scalar image on this subgroup has order at most $Y^2<m$. A nonidentity element in the kernel contradicts assertion 1.

A nonidentity multiplier fixing a point outside $B$ would fix a subgroup of order greater than $Y$. Conversely some nonidentity multiplier fixes $B$ pointwise since $b<m$. Thus $B$ itself is a fixed subgroup and $M$ acts freely outside it. In particular

$$
b=v(d),\quad -1\le d<\sqrt Y,\quad m\mid n-d,\quad
m\mid q-1\quad(q>Y,\ q\mid v(n)).
\tag{1}
$$

The last divisibility uses injectivity on any subgroup of order $q$. After discarding $n\le\sqrt X$ at negligible cost there is a prime factor above $Y$, since $b<Y$. In particular $M$ is cyclic in this range. We have proved the stronger description (1) without assuming cyclicity of either group.

## 2. The structure outside an arbitrarily small logarithmic error

**Proposition.** For each fixed $A\ge2$, with $O_A(X/(\log X)^A)$ exceptions, every admissible composite $n\le X$ satisfies
$$
v(n)=v(d)q,\qquad v(d)<(\log X)^{8A},\qquad q\text{ prime},
$$
where $v(d)$ is the size of a fixed subgroup as in (1). For every witnessing group, its numerical multiplier group is cyclic, acts freely off this subgroup and has order exceeding $(\log X)^{160A}$. In particular, if it acts freely on all nonzero group elements, $v(n)$ must be prime outside this exceptional set.

**Proof.** Take $R=X/L^{8A}$. If there is a prime $Y<q\le R$ dividing $v(n)$, then, with the actual multiplier order $m>T$, we must have
$$
m\mid q-1,\qquad n\equiv d\bmod m,\qquad v(n)\equiv0\bmod q.
$$
For fixed $q,m,d$ there are at most $2(X/(qm)+1)$ possibilities. Summing over divisors $m>T$ of $q-1$ and all $d$ gives
$$
\ll \sqrt Y\left(\frac{XL^2}{T}+RL\right)\ll_A X/L^A,
$$
using $\sum_{j\le R}\tau(j)\ll R\log R$ and partial summation. We may discard $n\le\sqrt X$ so $v(n)/b>1$.

If $v(n)/b$ is composite, its smallest prime divisor $q$ satisfies $R<q\le X$. This time counting congruence classes separately would cost too much. Put $\omega=(-1+\sqrt{-3})/2$ and write $N$ for the norm on the Eisenstein integers. Since $q\mid N(n-\omega)$, choose $\alpha\mid n-\omega$ with $N(\alpha)=q$. Indeed $q>3$ splits, and the ring is Euclidean. Define
$$
w=\frac{n-\omega}{\alpha}-(d-\omega)\bar\alpha .
$$
Then
$$
\alpha w=n-d-(q-1)(d-\omega).
$$
Both terms on the right are divisible by $m$ by (1), and $\alpha$ is invertible modulo $m$ since $N(\alpha)=q\equiv1\bmod m$. Thus both integer coordinates of $w$ in the basis $1,\omega$ are divisible by $m>T$. Also $w\ne0$ since the coefficient of $\omega$ on the right is $q-1$. We have
$$
|w|\le \frac{\sqrt{v(n)}}{\sqrt q}+\sqrt{bq}\ll \sqrt X L^{4A}.
$$

The same coefficient gives a second constraint. With $\xi=\omega-\bar\omega$, the trace of $\xi\alpha w$ is $-3(q-1)$, whence
$$
N(\xi\alpha+\bar w)=3q+N(w)-3(q-1)=3+N(w).
\tag{2}
$$

Put $U=C X L^{8A}$ for a large absolute constant $C$. There are $O(U/T)$ possible nonzero $w$ of norm at most $U$ with the required common divisor, by summing $O(U/j^2)$ over integer divisors $T<j\le\sqrt U$. The number of Eisenstein integers of positive norm $h$ is at most $6\tau(h)$ by unique factorization. For fixed $w,d$, equation (2) allows at most $6\tau(3+N(w))$ values of $\alpha$, each determining $n$. The second moment over the whole punctured ball is bounded, up to a constant, by
$$
\sum_{h\le U}\tau(h)\tau(h+3)^2\ll U(\log U)^9 .
$$
Indeed use Cauchy–Schwarz and the bounds $\tau^2\le\tau_4$, $\tau^4\le\tau_{16}$, where $\tau_j$ counts ordered factorizations into $j$ positive factors. These inequalities follow prime by prime from $\tau_j(h)^2\le\tau_{j^2}(h)$ by choosing a nonnegative integer matrix with the two given lists of row and column sums for each prime exponent. Summing $\tau_j$ costs $O_j(U(1+\log U)^{j-1})$ by the harmonic sum bound.

Another application of Cauchy–Schwarz, this time to the sparse set of $w$, bounds the number of orders by
$$
\ll \sqrt Y\,(U/T)^{1/2}\big(U(\log U)^9\big)^{1/2}
\ll_A X/L^A .
$$
This proves the proposition. In what follows it suffices to take $A=2$.

## 3. Sieve convention and the small fixed subgroup

We recall the elementary upper-bound sieve in the form we need. Suppose a finite set has counting measure with main mass $W$, and for squarefree $u$ the count in the bad classes at every prime dividing $u$ is

$$
W\prod_{p\mid u}g(p)+O(u^C E),\qquad 0\le g(p)\le C/p.
$$

We may omit any fixed initial segment of primes so $g(p)\le1/2$. The number avoiding the bad classes up to $X^\delta$ is

$$
\ll W\prod_{p\le X^\delta}(1-g(p))+O(X^{C'\delta}E)
\tag{3}
$$

for a constant $C'$ depending only on $C$. Indeed apply Selberg's upper-bound sieve with weights supported up to $D_0=(X^\delta)^K$. Its denominator is the sum over squarefree $u\le D_0$ supported on the sieving primes of $\prod_{p\mid u}g(p)/(1-g(p))$. This captures at least half of the unrestricted product for fixed large $K$, since the product distribution selects each $p$ with probability $g(p)$ and the expected $\log u$ is $O(\delta\log X)$. The usual weight bound $\prod_{p\mid u}(1-g(p))^{-1}\le 2^{\omega(u)}$ gives the indicated error on expanding the square. [Oh, Applications of the Selberg sieve, Sections 1–2](https://web.math.princeton.edu/~gyujino/Selbergsieve.pdf)

Suppose $b>1$. Fix $d$ and a prime $q\mid b=v(d)$. For each of at most $\tau(b)$ possible classes of $n$ modulo $b$, sieve the integers in that class. For primes $p\nmid 2b$ up to $X^\delta$, $\delta<1/10$, forbid

- the roots of $v(n)$ modulo $p$, since $b$ accounts for all small factors,
- the class $n=0\bmod p$ when $\chi(p)=(p/q)=-1$, by the multiplier restriction.

These classes are disjoint. Formula (3) applies with $W=X/b$, $E=1$ and the number of forbidden classes divided by $p$ as $g(p)$, by the Chinese remainder theorem. The first condition contributes $\log\log(X^\delta)+O(1)$ to the sum of the densities before omitting primes dividing $2b$, by Mertens' theorem in progressions. The second contributes at least

$$
\tfrac12\log\log(X^\delta)-O(1+\log\log(3q)).
$$

Indeed, for $z=X^\delta$, replacing $1/p$ up to $z$ by $1/p^{1+1/\log z}$ over all primes in the character sum costs $O(1)$ by Chebyshev's bound and partial summation. The new sum is $\log L(1+1/\log z,\chi)+O(1)$, with the Dirichlet function bounded above by $O(\log(3q))$ by splitting at $q$ and using cancellation over periods. Omitting primes dividing $2b$ costs $O(1+\log\log(3b))$.

Taking $\delta$ sufficiently small gives the required $O(X/L^{3/2})$ after summation, since for each fixed $C_1$

$$
\sum_{d\ge1}\frac{\tau(v(d))(\log(3v(d)))^{C_1}}{v(d)}<\infty
$$

and the number of classes in the error term is bounded by a fixed power of $L$.

## 4. Uniform sieve on a quadric

For $b=1$ the proposition leaves only prime group order. We will use the integral points in a box of height $H$ on the surface

$$
x^2+y^2-z^2=3.
$$

For squarefree $u$ coprime to a fixed integer, any subset of the points of the surface modulo $u$ has count in the box equal to its fraction of all surface points modulo $u$ times a main mass $A_H\ll H$, with error $O(u^{C}H^{1-\rho})$ for fixed $C,\rho>0$. The mass is independent of $u$ and the subset.

Here are details of the uniformity. Apply [Browning and Gorodnik, Remark 1.3 and Theorem 2.1](https://arxiv.org/pdf/1606.06342#page=11). The form is indefinite, nonsingular and isotropic over the rationals. For the equation $Q=m_0$, the value of $-m_0\det Q$ is $3$. Thus the stabilizer torus is anisotropic over the rationals. The invariant volume in the box is $O(H)$, by diagonalizing over the reals and integrating the two positive coordinates in polar coordinates at fixed third coordinate.

The integral points split into finitely many arithmetic group orbits, as in the proof of that theorem. On each orbit the principal congruence subgroup is normal of index polynomial in $u$. Its suborbits have equal main terms since their stabilizer lattices are conjugate and the real orbit is unchanged. Summing the uniform error over these suborbits costs only a power of $u$. More precisely, with arithmetic group $\Gamma$, level subgroup $\Gamma_u$, and point stabilizer $\Gamma_y$, the number of suborbits is $k=[\Gamma: \Gamma_u]/[\Gamma_y: \Gamma_y\cap\Gamma_u]$. The covolume ratio in Theorem 2.1 for each is therefore $1/k$ times the original one. Their reductions are uniformly distributed as a collection over the surface modulo $u$, for the following reason.

The spin group is split of type $A_1$. More explicitly, the form identifies over the rationals with the determinant up to a scalar on trace-zero matrices, using

$$
\begin{pmatrix}x&y+z\\y-z&-x\end{pmatrix}.
$$

Conjugation by a fixed principal congruence subgroup of $\mathrm{SL}_2(\mathbb Z)$ preserves the corresponding lattice, since the changes of coordinates are rational. Its image reduces onto the full conjugation action modulo squarefree $u$ away from that level, by elementary matrices and the Chinese remainder theorem. At every good prime the matrices have distinct eigenvalues over the algebraic closure and one rational canonical form. The determinant on the general linear centralizer is surjective by the product or finite-field norm map, so the special linear action is transitive. Thus each residue point receives the same number of congruence suborbits. This proves the asserted count, including independence of the mass by summing over all suborbits. In particular (3) applies with $E=H^{1-\rho}$ when $H$ is between $X$ and $X L$ up to constants, by choosing $\delta$ sufficiently small.

## 5. Prime group order

Let $q=v(n)$ be prime. If $q\equiv3\bmod 4$, every odd prime $p\mid n$ is $1\bmod 4$, since $q\equiv1\bmod p$ and $(p/q)=1$. Sieve $n$ itself, excluding roots of $v$ and excluding zero at primes $3\bmod4$. These disjoint conditions have sum of densities $\tfrac32\log\log(X^\delta)+O(1)$ and (3) gives the result.

Finally suppose $q\equiv1\bmod4$. Write $q=a^2+c^2$ with $c$ even and take $x=2a,y=2c,z=2n+1$ on the surface, with $H=4X$. Split by $q\bmod8$. For $p$ odd dividing $n$, $p$ is a fourth power modulo $q$. Set $p^*=(-1)^{(p-1)/2}p$. By [quartic reciprocity as in Peluse, Theorem 6.3](https://arxiv.org/pdf/2003.04929#page=15), using the square root $1$ of $q$ modulo $p$, when $a\ne0\bmod p$ we have

$$
\left(\frac{1+c}{p}\right)
=\left(\frac{p^*}{q}\right)_4
=(-1)^{((p-1)/2)((q-1)/4)}.
$$

Thus at each sieving prime $p>3$ we forbid

1. $z^2+3=0$,
2. $z=1$, $x\ne0$, with $( (1+y/2)/p )$ opposite to the displayed sign.

The first test is necessary because $z^2+3=4q$ and $q$ exceeds the sieve range. It gives $4p+O(1)$ points if $p\equiv1\bmod12$ and $O(1)$ otherwise, by counting solutions of $x^2+y^2=0$ for the at most two choices of $z$. There are $p^2+O(p)$ points in total, since every nonzero fibre value of $x^2+y^2$ has $p-(-1/p)$ representations.

For the second test the conic $a^2+c^2=1$ has $p+O(1)$ points, and the two signs occur equally often up to $O(1)$. Indeed, writing $\chi$ for the quadratic character extended by zero, their difference before removing the at most two points with $a=0$ is

$$
\sum_c \chi(1+c)(1+\chi(1-c^2))
=\sum_{c\ne-1}\chi(1-c)=-\chi(2).
$$

The tests are disjoint and

$$
g(p)=\frac{4\mathbf{1}_{p\equiv1\bmod12}+1/2}{p}+O(p^{-2}).
$$

This gives $O(X/L^{3/2})$ by (3). Each original order supplies at least one integral point and $z$ determines the order, so no lower bound on the multiplicity of representations is required. Together the cases prove the theorem.
