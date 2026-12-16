# Simultaneous prime deletions and integral tensor rank

How much cheaper is it to destroy the prime representations of several even numbers together than separately? Sharing primes can lower the cost. For a density-one set of targets the maximum fractional saving for $h$ targets has order

$$
\min\!\left(1,(h-1)\frac{\log\log X}{\log X}\right)
$$

on the dyadic interval $[X,2X]$. This estimate holds uniformly up to $X^{1-o(1)}$ targets in the precise range given below. The same bound governs simultaneous rank drops under a shared deletion of primes in a family of integral tensors. No asymptotic estimate for every individual even number is assumed or proved.

## Quantitative theorem

Let $L=\log X$, $\ell=\log L$, $\rho=\ell/L$. For an even integer $n\in[X,2X]$ let $\mathcal R_n$ be its family of unordered representations as sums of two primes. Regard a repeated summand as a one-element set. Write

$$
R_n=|\mathcal R_n|,\qquad
g(n)=\prod_{\substack{p\mid n\\p>2}}\frac{p-1}{p-2},\qquad
\mathcal G_X=\{n\text{ even in }[X,2X]: R_n\ge c\,g(n)X/L^2\}.
$$

Here $c>0$ is a sufficiently small fixed absolute constant. For a nonempty set $E$ of targets write

$$
h=|E|,\quad S=\sum_{n\in E}R_n,\quad
D=\min\{|B|: B\text{ is a set of primes meeting every representation of every }n\in E\}.
$$

Since the representations of one target are disjoint, $S$ is the cost of separate deletions. Let $J$ be the largest number of representations in the union that can be chosen with no prime repeated between representations.

**Theorem.** The even numbers outside $\mathcal G_X$ in this interval number $O_A(X/L^A)$ for every fixed $A>0$. For all sufficiently large $X$ and all nonempty $E\subseteq\mathcal G_X$,

$$
\frac{S}{1+C(h-1)\rho}\ \le\ J\ \le\ D\ \le\ S. \tag{1}
$$

In fact, for each $n\in E$ at least $(1-C(h-1)\rho)R_n$ representations use no prime occurring for any other target of $E$. These subfamilies can all be taken together.

There is an absolute $C_0>0$ such that, for every integer $2\le h\le X\exp(-C_0 L^{1/3})$,

$$
\max_{\substack{E\subseteq\mathcal G_X\\|E|=h}}\left(1-\frac{D}{S}\right)
\asymp \min(1,(h-1)\rho),
\qquad
\min_{\substack{E\subseteq\mathcal G_X\\|E|=h}}\frac{D}{S}
\asymp \frac1{1+(h-1)\rho}. \tag{2}
$$

The implied constants are independent of $X$ and $h$. Thus $h=o(L/\ell)$ guarantees $D\sim S$ uniformly. Already for two targets the error order in (1) cannot be reduced uniformly.

### Density and uniform upper bounds

The classical almost-all Goldbach estimate gives the density assertion. Specifically the [proof of Theorem 4.3 in Bhowmik and Grimmelt](https://link.springer.com/content/pdf/10.1007/s10476-026-00191-z.pdf#page=21) gives a lower bound of half the singular series times $n$ for the ordered von Mangoldt convolution outside $O_A(X/L^A)$ exceptions. For even $n$ the singular series is $2g(n)\prod_{p>2}(1-1/(p-1)^2)$. Terms containing a proper prime power contribute $O(\sqrt X L^3)$ by counting powers. The rest contribute at most $2R_n\log^2(2X)$. This proves the claim for small $c$.

For distinct even $n,m$ in the interval let $I(n,m)$ count primes occurring in both families. We need estimates with uniform constants,

$$
R_n\ll g(n)X/L^2,\qquad
I(n,m)\ll g(n)\ell X/L^3. \tag{3}
$$

Here are the sieve details. Count the integers $t\in[1,2X]$ for which $t,n-t$ and, for the second bound, $m-t$ are primes. Write $k=2$ or $3$ for the number of forms, $Y=X^{1/10}$, and sieve by primes $5\le p\le Y$. There are $\nu(p)$ forbidden residues, the distinct classes among $0,n$ or $0,n,m$. Integers where a form equals a sieving prime cost $O(kY)$. For squarefree products $d$ of sieving primes put $a(d)=\prod_{p\mid d}\nu(p)/p$ and $b(d)=\prod_{p\mid d}\nu(p)/(p-\nu(p))$. Include $d=1$.

To bound survivors, sum the square of $\sum_{d\le Y}\lambda_d$ restricted at each $t$ to divisors of the product of the forms, taking $\lambda_1=1$. The Chinese remainder theorem counts the simultaneous forbidden residues modulo $d$ with error at most $\prod_{p\mid d}\nu(p)\le d$. Thus the main term is $2X$ times

$$
\sum_{d,e\le Y}\lambda_d\lambda_e a([d,e])
=\sum_{j\le Y}\frac{y_j^2}{b(j)},\qquad
y_j=\sum_{\substack{d\le Y\\j\mid d}}\lambda_d a(d),
$$

by expanding $1/a((d,e))=\sum_{j\mid(d,e)}1/b(j)$, with $[d,e]$ denoting the least common multiple. Put $G=\sum_{j\le Y}b(j)$ and $y_j=\mu(j)b(j)/G$. Möbius inversion gives $\lambda_1=1$ and $|\lambda_d|\le1/a(d)\le d$. Hence the bound is $2X/G+O(Y^6)$, using $[d,e]\le de$ in the error.

For $z=Y^\delta$ with a sufficiently small absolute $\delta>0$, the product $\prod_{5\le p\le z}(1+b(p))$ gives at most $2G$. Indeed under its normalized weights on squarefree products, the expected logarithm of the product is $\sum_{5\le p\le z}\nu(p)\log p/p\ll\log z$, by the prime number theorem. Thus at least half its weight is on products at most $Y$. We use $\prod_{p\le z}(1-1/p)^{-1}\asymp\log z$. The harmonic sum up to $z$ gives the lower bound. For the upper bound replace $1/p$ by $p^{-1-1/\log z}$ at a factor $\exp(O(\sum_{p\le z}(\log p)/(p\log z)))=O(1)$, then bound by $\zeta(1+1/\log z)$.

It follows that the sieved count, including the exceptions, is

$$
\ll \frac{X}{L^k}\prod_{5\le p\le z}
\frac{1-\nu(p)/p}{(1-1/p)^k}.
$$

The logarithm of each factor is $(k-\nu(p))/p+O(1/p^2)$. For $k=2$ the numerator $k-\nu(p)$ equals $[p\mid n]$. For $k=3$ it is at most $[p\mid n]+[p\mid m(m-n)]$, including simultaneous collisions. The first term costs $O(g(n))$ after exponentiation. For any $1\le |d|\le 4X^2$,

$$
\exp\left(\sum_{p\mid d}1/p\right)\ll\ell.
$$

Indeed primes up to $L$ give this bound by the product estimate, and larger primes contribute $O(1)$ to the sum by counting factors. This also gives $g(n)\ll\ell$ and proves (3).

### Packing and simultaneous deletion

For each $n$, at most $\sum_{m\ne n}I(n,m)$ of its representations meet another family, because the representations for $n$ are disjoint. Equations (3) and the definition of $\mathcal G_X$ prove the individual guarantee.

Make a graph with the $S$ representations as vertices, adjacent when sharing a prime. The sum of its degrees is at most $\sum_{n\ne m} I(n,m)\le C(h-1)\rho S$, summing over ordered pairs. Under a uniformly random ordering, vertices preceding all their neighbors form an independent set with expected size $\sum_v 1/(1+\deg v)$. Cauchy–Schwarz bounds this below by the first term of (1). Each of these disjoint representations requires a separate deletion, and deleting one prime per representation always suffices.

### Many targets with large families

Write $V=\pi(2X)\asymp X/L$. We construct a set $\mathcal H\subseteq\mathcal G_X$ of size at least $X\exp(-C_0L^{1/3})$ on which

$$
a\rho V\le R_n\le b\rho V \tag{4}
$$

for absolute positive $a,b$. This step matters because the density theorem alone allows the exceptional set to contain all multiples of a large primorial.

Take $W_0=\prod_{p\le L^{1/3}}p$. Then $\log W_0=O(L^{1/3})$. Apply the [prime number theorem in arithmetic progressions with a possible exceptional character, Exercise 55(iii) in Tao's notes](https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/), at $X/2$ and $X$. For reduced classes modulo $W_0$ the von Mangoldt sum through $t$ is

$$
\frac{t}{\varphi(W_0)}-
\frac{\chi(a)t^\beta}{\beta\varphi(W_0)}
+O(t\exp(-c_1\sqrt{\log t})),
$$

where the second term is absent unless there is an exceptional real nonprincipal character. If present, delete from $W_0$ one prime dividing the conductor and call the result $W$. Otherwise put $W=W_0$. Since $W_0$ is squarefree the character sums to zero on every fiber of the reduction of units modulo $W_0$ to units modulo $W$. Indeed its component at the deleted prime is nontrivial. The errors remain negligible after summation since $W_0=\exp(O(L^{1/3}))$.

Consequently every reduced class modulo $W$ contains $\gg X/(\varphi(W)L)$ primes from $(X/2,X]$, after discarding prime powers. Pair each such class with its negative. The resulting ordered pairs give

$$
\sum_{\substack{X\le n\le 2X\\ W\mid n\\ 2\mid n}} R_n
\gg \frac{X^2}{\varphi(W)L^2}
\gg \frac{X}{W}\,\rho V .
$$

Here $W/\varphi(W)\asymp\ell$ by the product estimate, even with one factor removed. There are $O(X/W)$ candidate targets and every one satisfies $R_n\ll \rho V$ by (3). Thus $\gg X/W$ targets have $R_n\ge a\rho V$ for small enough $a>0$. They satisfy the regularity threshold defining $\mathcal G_X$ upon fixing $c$ sufficiently small, since $g(n)\ll\ell$. This proves (4).

### Sharpness at small and large family sizes

For $E\subseteq\mathcal H$, let $d_p$ count the targets using prime $p$ in some representation, and put $K=\sum_p(d_p-1)_+$. In the graph of representations take a maximal matching of size $u$. Among the unmatched vertices each prime occurs at most once. Removing the $2u$ matched vertices removes at most $4u$ incidences, so $K\le4u$. Each matched pair can be covered by one shared prime. Thus

$$
S-D\ge u\ge K/4. \tag{5}
$$

Fix a large constant $B>2/a$. For $2\le h\le B/\rho$, sample $h$ targets independently and uniformly from $\mathcal H$, initially counting copies separately. For a prime $p\le 2X$ let $q_p$ be the fraction of targets using it. Then

$$
\mathbb E K=\sum_{p\le 2X}F(q_p),\qquad
F(q)=hq-1+(1-q)^h .
$$

The mean of the $q_p$ is at least $a\rho$ by (4). Since $F$ is increasing and convex on $[0,1]$, Jensen's inequality gives $\mathbb E K\ge V F(a\rho)$. The probability of exactly two successes among $h$ independent trials shows that

$$
F(a\rho)\ge \binom h2(a\rho)^2(1-a\rho)^{h-2}
\gg_B h(h-1)\rho^2 .
$$

Repeated targets have probability at most $\binom h2/|\mathcal H|$ and $K\le hV$, so their contribution is negligible uniformly in this range. Some distinct sample therefore has $K\gg h(h-1)\rho^2 V$. Dividing (5) by $S\le bh\rho V$ gives the required fractional saving.

For $h>B/\rho$ take any $h$ targets in $\mathcal H$. Deleting all $V$ primes suffices, so $D/S\le1/(ah\rho)<1/2$. Together with (1) and the trivial $D/S\le1$ on the smaller range this proves both assertions of (2).

## One tensor for the joint cost

Use one bit for each $(n,t)$ with $n\in E$ and $2\le t\le n/2$. For a deletion set $B$ of primes let

$$
A_{nt}(B)=[t,\ n-t\text{ are primes outside } B].
$$

Write these bits as a column $A$ of length $d$. A prime deletion simultaneously clears all bits for pairs containing that prime. We give the construction to specify exactly which changes are allowed. The tensor has dimensions $(9+d)\times6\times(28+d)$, with each bit occurring in one entry. Put $r=28+d$. Then

$$
R_{\mathbb Z}(T(A))=\begin{cases}r&A=0,\\r+1&A\ne0.\end{cases}
$$

Over every nonzero commutative local ring the rank is always $r$. Hence $D$ is precisely the minimum number of prime deletions attaining the integral flattening bound for this one tensor. The separate costs defining $S$ are obtained from the same construction applied to each singleton. The distinction between deleting a prime and clearing an arbitrary entry is essential.

### Proof

Use ordinary indices $O=\{u,s,\alpha,\beta\}$, selectors $F=O\setminus\{u\}$, and a pivot $0$ on each side. Add an extra column $z$ and one extra row $\lambda$ for each form in this list.

$$
M_{iu}-M_{ui}\quad(i\in F),\qquad
M_{su}+2M_{\alpha u}+3M_{\beta u}-5M_{uu},\qquad
A_j M_{su}\quad(1\le j\le d).
$$

Let $f_{\lambda ij}$ be the coefficients and $\lambda(i)$ the row of the first form for $i$. Take as slices the following matrices, with $E_{ij}$ denoting matrix units.

* Take $P=E_{00}+E_{0u}+E_{u0}$.
* Take $E_{i0},E_{0i},E_{\lambda(i),i}$ for each selector $i$, also $E_{iz}$ for all $i\in O$ and $E_{\lambda u}$ for every extra row.
* For $(i,j)\in O^2$ except pairs of distinct selectors take

$$
Q_{ij}=\left(e_i+\sum_\lambda f_{\lambda ij} e_\lambda\right)(e_j+e_z)^t .
$$

Finally from $Q_{su}$ subtract $\sum_j A_j E_{\lambda_j u}$, with $\lambda_j$ the row for the last form indexed by $j$. This leaves the bits only in column $z$ of that slice. The operation is a unimodular basis change so we work with the original list. The list has $1+(17+d)+10=r$ members. Reading the pivot and the ordinary entries, subtracting their slices, and reading the remaining unit entries gives a left inverse to the flattening. This proves the rank lower bound by reduction to a residue field. Splitting $P$ into its first column and $E_{0u}$ gives the upper bound $r+1$.

In a simple matrix in the span with pivot one, normalize both factors at $0$ to one. The entries with one index $0$ force all extra coordinates to vanish and both $u$ coordinates to equal one. The entry at $(\lambda,z)$ in the span equals the corresponding form on ordinary entries, so all forms vanish. Thus the ordinary factors coincide by the first three forms. Their selector values satisfy

$$
x_i x_j=0\quad(i\ne j\text{ in } F),\qquad
x_s+2x_\alpha+3x_\beta=5,\qquad A x_s=0 .
$$

Conversely each such solution gives a simple matrix in the span. Subtract $P$ and the ordinary entries times $Q_{ij}$. The displayed equations cancel the extra entries at $(\lambda,z)$ and all residual entries occupy listed units. The simple matrix replaces $P$ by a triangular basis change with unit diagonal, proving rank $r$. In particular $A=0$ allows $x_s=5$, and over a local ring one can always take either $x_\alpha=5/2$ or $x_\beta=5/3$, with other selectors zero.

To prove necessity over the integers, at length $r$ the simple matrix factors form a basis of the span. Indeed the flattening factors as their column list times a square matrix, which the left inverse makes left invertible and hence unimodular. Over the rationals the normalized solutions use exactly one selector with value $5,5/2$ or $5/3$. Thus their matrices have denominators prime to five and all reduce to the same matrix modulo five. Every integral simple factor having nonzero pivot is its pivot times such a matrix. Since the basis is independent modulo five, at most one factor has nonzero pivot. The pivot of $P$ is one, so exactly one does and its pivot is a sign. Normalizing integrally forces $x_s=5$ and therefore $A=0$. This completes the proof.

The overlap estimate concerns targets satisfying the stated lower threshold. For an isolated target with no representation, the corresponding tensor already attains $r$. Neither the density estimate nor the joint lower bound excludes such a target.
