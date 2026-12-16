# A pointwise sieve for the rare prime class of a real character

Suppose $\chi$ is a primitive real character of sufficiently large conductor $r$ with a real zero $\beta$ of $L(s,\chi)$ close to one. Primes with $\chi(p)=1$ can then have unusually low density. We give a relative sieve estimate for these primes, uniform in the even target $n$. For the targets forcing one such prime in every prime pair coprime to $r$, it gives a pointwise upper bound for the number of pairs. Together with the [forced factor estimate](ForcedFactors.md) it determines the signs of any fixed finite list of [prime filters](Filters.md) in a specified range, without isolated exceptions in that conditional statement.

## Results

Put $\eta=(1-\beta)\log n$, $V=\log n/\log r$, $\ell=\log\log n$ and let $R(n)$ count ordered prime pairs of sum $n$. Write

$$
\mathfrak S(n)=2\prod_{p>2}(1-(p-1)^{-2})\prod_{p\mid n,\ p>2}\frac{p-1}{p-2},\qquad
B_n=\frac{n\mathfrak S(n)}{(\log n)^2},
$$

with products over primes. Define $H_r(n)$ by starting with $\chi(-1)$ and multiplying by $-1/(p-2)$ at each odd $p\mid r$ missing from $n$. If $2^b\parallel r$ with $b\ge2$, multiply also by $1,-1,0$ according as $2^b\mid n$, $2^{b-1}\parallel n$, or $2^{b-1}\nmid n$. Call $n$ adverse if $H_r(n)=-1$.

**Theorem 1.** There are absolute constants $A>10$, $c>0$ and $\gamma>0$ such that whenever $n$ is even, $V\ge A$ and $0<\eta<c$, every adverse target satisfies

$$
R(n)\ll\eta B_n. \tag{1}
$$

There are also $\gg\eta B_n$ primes $p$ in $(n/3,n/2)$ with $\chi(p)=1$ for which $\chi(n-p)=-1$ and all prime factors of $n-p$ are at least $n^\gamma$. In particular the complementary summand has at most $1/\gamma$ prime factors, with multiplicity.

**Theorem 2.** Fix an even $K\ge2$. For all sufficiently large $r$, if

$$
A\le V\le\log\log r,\qquad 0<\eta<c_K/\ell
$$

for a sufficiently small $c_K>0$, then at **each** even $n$ in this range the three complex projections $C_n,H_n,H_n^+$ and all $G_k$ for even $2\le k\le K$ have the same strict sign.

* At adverse targets all are positive.
* Elsewhere all are negative and $R(n)\ge B_n/2$.

Here $H_n$ denotes the modified phase, distinct from the local factor $H_r(n)$. The existence of characters meeting the zero hypotheses is not asserted. The adverse case still permits $R(n)=0$. The second assertion of Theorem 1 controls almost primes in that case.

## 1. The local condition

For units $u,w$ modulo $r$ with $u+w=n\bmod r$, the average of $\chi(u)\chi(w)$ over such pairs equals $H_r(n)$. Indeed the local factors multiply by the Chinese remainder theorem. At an odd prime $p\mid r$ the conductor exponent is one since the kernel of reduction has odd order. If $p\mid n$, the product equals $\chi_p(-1)$. Otherwise the map $u\mapsto w/u=n/u-1$ runs once through the units except $-1$, giving average $-\chi_p(-1)/(p-2)$. At $2^b$ the local character is nontrivial on $1+2^{b-1}$ by primitivity. When $n$ is divisible by $2^{b-1}$, $w/u$ is constant and yields the stated sign relative to $\chi_2(-1)$. Otherwise, writing $2^j\parallel n$ with $1\le j<b-1$, $w/u$ is uniform on the residues $-1+2^j t$ for odd $t$ modulo $2^{b-j}$. Multiplication by $1+2^{b-1}$ permutes these residues and reverses the sign. A primitive character cannot have exact conductor exponent one at 2.

Thus for adverse $n$ every unit pair has opposite character values, and all odd primes dividing $r$ divide $n$ except possibly 3. At any other target $H_r(n)\ge-1/3$.

## 2. A relative estimate for nonnegative sieve weights

We use [Gallagher's character sum estimate in Bhowmik and Grimmelt, Proposition 5.2(2)](https://link.springer.com/content/pdf/10.1007/s10476-026-00191-z.pdf#page=23). Choose a small fixed $\theta>0$, put $Q=n^\theta$ and assume $r\le Q^{1/2}$. We require $\eta<c$ for a small absolute $c$ so that $\beta$ is in the exceptional region of [Landau–Page](https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/) at level $Q$. In particular $\beta>1-1/\log Q$ and $\exp(\sqrt{\log n})\le Q\le n$ for large $n$. For either $I=(\sqrt n,n]$ or $I=(n/3,n/2)$ Gallagher gives, with $e_\theta=\exp(-c_0/\theta)$ for an absolute $c_0>0$,

$$
\sum_{\operatorname{cond}\psi\le Q}^{*}
\left|\sum_{m\in I}
\left(\Lambda(m)\psi(m)-\mathbf1_{\psi=1}
+\mathbf1_{\psi=\chi}m^{\beta-1}\right)\right|
\ll \eta n e_\theta. \tag{2}
$$

The star means primitive characters, including the trivial one of conductor 1. Here $\Lambda$ is the von Mangoldt function. We may replace $\Lambda(m)\psi(m)$ in this display by the sum over primes weighted by $\log p$, leaving the two correction terms summed over all integers. Indeed the aggregate error is $O(Q^2\sqrt n\log^2 n)=o(\eta n)$ with a power saving, since $1-\beta\gg r^{-1/2}$ by [Thorner and Zaman, Remark 1.2](https://arxiv.org/pdf/2108.10878#page=2) and we take $\theta<1/20$. For fixed $\theta$ this is absorbed in (2). Define
$$
M_I=\sum_{m\in I}(1-m^{\beta-1})\asymp \eta n
$$
by the contribution from $m$ comparable with $n$.

For finitely many odd primes $l\nmid nr$ put $Y_l(p)=\mathbf1_{l\mid n-p}$. For comparison take independent Bernoulli variables $Y_l$ of means $f_l=1/(l-1)$. For a squarefree $d$ on these primes write $Y_d=\prod_{l\mid d}Y_l$ with $Y_1=1$. Let
$$
W(Y)=\sum_{d\le Q^{1/2}} a_d Y_d
$$
be any polynomial of this form nonnegative for all zero-one inputs. We claim

$$
\sum_{p\in I}(1+\chi(p))(\log p) W(Y(p))
=M_I\mathbb E W + O(e_\theta\eta n\mathbb E W). \tag{3}
$$

The constant is absolute, independently of all coefficients and the chosen primes. The same holds with an additional factor $1-\xi(n)\xi(p)$ when $3\mid r$ and $3\nmid n$, where $\xi$ is the nonprincipal character modulo 3. This factor keeps only $p$ with $3\nmid n-p$ and doubles their weights.

To prove (3), expand $p\equiv n\bmod d$ by characters. Since $p>\sqrt n>d$, induced characters can be replaced by the primitive ones on these primes. The coefficient for each primitive character $\psi$ of conductor $s\mid d$, after summing over $d$, is $\overline{\psi(n)}b_s$, where
$$
b_s=\sum_{s\mid d}\frac{a_d}{\phi(d)}
=\mathbb E\left[W(Y)\prod_{l\mid s}\frac{Y_l-f_l}{1-f_l}\right].
$$
Indeed a monomial missing any $l\mid s$ has expectation zero after the multiplication. Otherwise the product equals one wherever that monomial is nonzero. All factors lie in $[-1,1]$, since $f_l\le1/2$. Therefore
$$
|b_s|\le\mathbb E W=b_1. \tag{4}
$$

The twists by $1,\chi$ and, in the optional case, by $\xi,\chi\xi$ use distinct primitive characters after removing imprimitive factors. Indeed $\psi$ has conductor coprime to $r$, and the four characters on the $r$ part are distinct for $r>3$. All resulting conductors are at most $rQ^{1/2}\le Q$. Only $\psi=1$ with twists $1,\chi$ contributes the pole and exceptional corrections, giving $b_1 M_I$. Now (4) and (2) give (3). This is the reason for keeping the full polynomial when bounding character errors. Bounding the monomial coefficients separately would spend the available relative saving.

## 3. Transferring the sieve

Choose $\theta$ sufficiently small in (3) so that the relative error is below $1/10$, and require $A\ge 2/\theta$. We sieve by odd primes $l<z=n^\gamma$ not dividing $nr$. The independent survival probability is
$$
P=\prod_{\substack{2<l<z\\l\nmid nr}}\left(1-\frac1{l-1}\right).
$$

Here is a finite polynomial construction for both bounds. Partition the sieving primes into blocks
$[z^{2^{-i-1}},z^{2^{-i}})$, $i\ge0$, omitting empty ones. In every block $\sum f_l\le C$ for an absolute constant by Mertens' estimate, also for the final small blocks. The block survival probability $P_i$ is at least $e^{-2C}$.

Fix a sufficiently large even integer $J$. In block $i$ take $U_i$ to be inclusion-exclusion for survival through degree $J+2i$, and $D_i$ to be the next unsigned term. If $S_i$ is the indicator of block survival, Bonferroni's inequalities give
$0\le U_i-S_i\le D_i$. Put
$$
U=\prod_i U_i,\qquad E=\sum_i D_i\prod_{j\ne i}U_j .
$$
Both polynomials are nonnegative on the cube. Telescoping the product gives $U-E\le\prod_i S_i\le U$. Their monomial indices are at most
$$
z^{\sum_{i\ge0}2^{-i}(J+2i+1)}=z^{2J+6}.
$$
Choose $\gamma=\theta/(4J+12)$ so these indices are at most $Q^{1/2}$. By independence
$$
\frac{\mathbb E E}{\mathbb E U}
=\sum_i\frac{\mathbb E D_i}{\mathbb E U_i}
\le e^{2C}\sum_{i\ge0}\frac{C^{J+2i+1}}{(J+2i+1)!}<1/10
$$
for our choice of $J$. Hence $P\le\mathbb E U\le(10/9)P$. Applying (3) to $U$ and $E$ separately places the weighted sum of actual survivors between two absolute positive multiples of $\eta n P$, with or without the optional factor.

For adverse $n$, Mertens' formula gives
$$
P\asymp\frac{\mathfrak S(n)}{\log n}.
$$
Indeed the unrestricted odd-prime product is comparable to $1/\log z$ since each factor equals $(1-1/l)(1-(l-1)^{-2})$. The omitted primes multiply this by $\prod_{l\mid nr,\ 2<l<z}(l-1)/(l-2)$. Only 3 can occur from $r$ alone, and the primes of $n$ above the cutoff contribute $1+o(1)$ uniformly, since their count is at most $1/\gamma$.

Use the short interval $I=(n/3,n/2)$ and the optional factor if applicable. Every surviving prime of positive weight has $\chi(p)=1$. Its complementary summand is odd, coprime to $n$ since $p\nmid n$, and coprime to $r$ by the optional restriction and the adverse divisibility condition. Thus it has no prime factor below $z$ and has character value $-1$. Dividing by the maximum weight $4\log n$ gives the lower count in Theorem 1.

For the upper bound use $(\sqrt n,n]$ without the optional factor. Discard $O(\sqrt n)$ ordered pairs having a prime at most $\sqrt n$. In every other pair both primes are units modulo $r$, and one has character value 1. It is a survivor of weight at least $\log n$, and determines at most two ordered pairs. Thus $R(n)\ll\sqrt n+\eta B_n\ll\eta B_n$, as required. The last absorption uses the same effective lower bound on $1-\beta$ as in Section 2.

## 4. The signs at individual targets

Use the notation of [Filters.md](Filters.md). Let $A_j$ count primes $p\le n-2$ with $\Omega(n-p)=j+1$, and $D=16\lceil\log_2(1+\lfloor\log_2 n\rfloor)\rceil$. For any fixed even $K\ge2$, each of the filters $F$ in Theorem 2 satisfies, uniformly in sufficiently large even $n$,
$$
b_K B_n/\ell\le F+R(n)\le 0.20 B_n \tag{5}
$$
for some $b_K>0$.

Here are the details. Apply [the forced divisor theorem, equation (3)](ForcedFactors.md) to $d$ with $\Omega(d)=K$. The disjoint families in its proof give $A_K+A_{K+1}\gg_K B_n\ell^K$. In each $G_k$ with $k\le K$ even, these levels have weights at least $D^{-K-1}$, and all other composite contributions and the regularizer are nonnegative. For the three projections these weights are $\gg_K D^{-K-1}$ by the fixed-level expansions. All composite weights through degree $3D$ are nonnegative. The absolute remaining tail is bounded by $3Dn(2/D)^{3D+1}=o(B_n/\ell)$. Since $D\asymp\ell$, this proves the lower bound in (5). For the upper bound use the [pointwise estimate](Pointwise.md) for $C_n$ and the [fixed-order upper bounds](Filters.md) for the other filters. In particular for $G_k$ the upper limiting constant is at most $3.75835 e^\lambda\lambda^k/k!$ for $\lambda=(\log2)/16$, largest at $k=2$ in the stated range.

At adverse targets (1) makes every filter positive if $c_K$ is chosen sufficiently small. To treat the other targets use [Matomäki and Merikoski, Theorem 1.4](https://arxiv.org/pdf/2112.11412#page=3). In their notation take modulus $r$, target $n$, $V=\log n/\log r\ge10$, zero parameter $Y=1/((1-\beta)\log r)=V/\eta$, and fixed choices $C=1$, $\varepsilon=1/10$. Their local correction is precisely $H_r(n)$ since at the 2-part it is zero unless $\phi(2^b)\mid n$, with sign $(-1)^{n/\phi(2^b)}$ otherwise. For odd $r$ that sign is one. The error divided by $n\mathfrak S(n)$ is
$$
O\left(e^{-\sqrt{V\log Y}}+e^{-(\log n)^{1/2}}+
\eta(\log(V/\eta))^6\right)=o(1).
$$
Indeed $n/\phi(n)\ll\mathfrak S(n)$, $Y\ge10$ for large $r$, $V\le\ell$ and $\eta\le c_K/\ell$. The final expression in parentheses tends uniformly to zero, since $t(\log(\ell/t))^6$ is increasing for $0<t\le c_K/\ell$ once $\ell$ is large. Off the adverse classes $1+H_r(n)\ge2/3$. Thus
$$
\sum_{m_1+m_2=n}\Lambda(m_1)\Lambda(m_2)
\ge (2/3-o(1))n\mathfrak S(n).
$$
Pairs with a higher prime power contribute $O(\sqrt n\log^3 n)$ and genuine prime pairs have weight at most $(\log n)^2$. Hence $R(n)\ge B_n/2$ for large $n$. The upper bound in (5) makes each filter negative there.

These conclusions classify the fixed signs under the specified real-zero hypothesis. Positive signs on adverse classes are compatible with genuine representations. In particular Theorem 1 does not distinguish a prime complementary summand from a product of several large primes.
