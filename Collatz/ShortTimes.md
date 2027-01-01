# Short prescribed times in Collatz progressions

Let $b$ be any positive integer coprime to $6$. No squarefreeness hypothesis is needed. We use the [elementary representation lemma](Progressions.md) and two exponential sum bounds of Bourgain.

**Theorem.** Fix an integer $z\ge 0$ and $0<\delta<1/4$. There is a constant $C=C(z,\delta)$ such that for every integer $W$ prime to $3$ and every integer

$$
r\ge (1+\delta)\log_3 b+C
$$

there exist integers $e_0>\cdots>e_{r-1}\ge 0$ satisfying

$$
\sum_{i=0}^{r-1}3^i2^{e_i}\equiv W\pmod {b3^{r+z}},
\qquad e_0<C(b^{2\delta}+r b^\delta).
$$

For the shortcut map $T$, take the starting class $a$ modulo $2^n3^m b$, a positive target $x$ prime to $3$, $q$ odd steps among the first $n$ steps from $a$, and $c_0=T^n(a)$. With $z=m+q$ and $W=2^S x-3^r c_0$, the theorem supplies the representation in [Progressions](Progressions.md) at every prescribed time $S\ge C(b^{2\delta}+r b^\delta)$ after those first $n$ steps. For fixed $m,n$ take the maximum over $0\le q\le n$. In particular, when $r$ is the least integer allowed by the theorem, the time threshold is $O_{\delta,m,n}(b^{2\delta})$. The conclusion concerns the existence of a starting integer in each class.

## Two exponential sum bounds

Write $\mathrm e_M(y)=\exp(2\pi \mathrm i y/M)$. We use the following results for arbitrary moduli, as stated in [Bourgain, C. R. Acad. Sci. Paris 344 (2007), 349–352](https://comptes-rendus.academie-sciences.fr/mathematique/item/10.1016/j.crma.2007.01.019.pdf), Theorem 2 and Remark (2) following Corollary 3. The latter cites Bourgain, *J. Analyse Math.* 97 (2005), 317–356.

1. For every $\alpha>0$ there is $\sigma>0$ such that if $H$ is a multiplicative subgroup of the units modulo $M$ of size $>M^\alpha$, then for every unit $u$ the average of $\mathrm e_M(uy)$ over $y\in H$ is $O_\alpha(M^{-\sigma})$ in absolute value.
2. For every $\gamma>0$ there exist $\epsilon,\tau>0$ and a positive integer $k$ such that the average of $\mathrm e_M(u y_1\cdots y_k)$ over independent uniform elements of sets $Y_1,\ldots,Y_k$ modulo $M$ is $O_\gamma(M^{-\tau})$ in absolute value for every unit $u$, provided every residue class modulo every divisor $d>M^\epsilon$ of $M$ contains a fraction $<d^{-\gamma}$ of each set.

All estimates below concern sufficiently large $b$. Constants in the Fourier estimates depend only on $\delta$.

## Choosing the divisor and the allowed shifts

Let $K$ be a positive constant to be fixed later. With order modulo $1$ defined as $1$, choose $c\mid b$ maximizing

$$
\frac{c^\delta}{L(c)},\qquad
L(c)=\operatorname{lcm}\big(\operatorname{ord}_c(2),2\cdot3^{K+z-1}\big).
$$

Put $L=L(c)$, $A=2^L$, $B=b/c$, and $F(j)=(A^j-1)/c$ for $j\ge 0$. Comparison with $1$ and with $cD$ for $D\mid B$ gives

$$
L\le 2\cdot3^{K+z-1} b^\delta,\qquad
\operatorname{ord}_{cD}(A)=L(cD)/L\ge D^\delta. \tag{1}
$$

In particular $\gcd(F(1),B)=1$. For every $d\mid b$, comparison with $\operatorname{lcm}(c,d)$ gives

$$
\operatorname{ord}_d(A)\ge (d/\gcd(c,d))^\delta. \tag{2}
$$

For $p\mid\gcd(c,B)$ we have $v_p(A-1)=v_p(c)$, and hence $v_p(F(j))=v_p(j)$ for $j>0$ by lifting the exponent. This identity also follows by expanding a $p$th power at $1$ and iterating, since $p$ is odd. The sequence $F$ modulo $D\mid B$ has period $P_D=\operatorname{ord}_{cD}(A)\le D$, because all powers belong to the $D$ residues congruent to $1$ modulo $c$.

Put

$$
N=\lfloor b^\delta\rfloor,\qquad
w=\lfloor(\delta/3)\log_2 b\rfloor,\qquad
u_i=3^i2^{(K-1-i)(w+LN)}\quad (0\le i<K).
$$

We will prove that the sums

$$
\sum_{i=0}^{K-1}u_i F(j_i),\qquad 0\le j_i<N, \tag{3}
$$

cover every class modulo $B$ for a fixed $K=K(\delta)$. The estimates will be uniform in $c,L,K$ subject to (1) and (2). In particular they permit choosing $K$ before maximizing over $c$.

## Complete periods

For $D\mid B$, $D>1$, and $v$ a unit modulo $D$, we claim

$$
\left|\mathbb E_{j\bmod P_D}\mathrm e_D(vF(j))\right|\ll D^{-\beta_0} \tag{4}
$$

for some $\beta_0>0$. Let $R$ be the product of the full prime powers $p^e\parallel D$ with $e\le v_p(c)$, and put $Q=D/R$. Let $c_Q$ be the part of $c$ supported on primes of $Q$, and $M=Qc_Q\le D^2$. We have $\gcd(R,M)=1$. Modulo $R$, the binomial expansion gives $F(j)\equiv jF(1)$. Modulo $Q$, use $(c/c_Q)F(j)=(A^j-1)/c_Q$. Thus by the Chinese remainder theorem the summand equals, up to a constant of modulus one,

$$
\mathrm e_R(v_1j)\,\mathrm e_M(v_2 A^j), \tag{5}
$$

with unit coefficients in their respective moduli. Factors of modulus $1$ are omitted. The full average may be taken over any common multiple of $P_D,R$ and $s=\operatorname{ord}_M(A)$.

If $R\le D^{\delta/4}$, fix $j$ modulo $R$. The order of $A^R$ modulo $M$ is at least $Q^\delta/R$, since $\operatorname{lcm}(c,M)=cQ$ and (1) applies. This is at least $D^{\delta/2}$. Apply the subgroup estimate to the resulting coset modulo $M$.

Otherwise the average vanishes unless $R\mid s$, by translating $j$ by $s$. When $R\mid s$, square the absolute value of the average and express it as the average of the correlations of (5) at shifts $h$ modulo $s$. The linear character contributes a constant phase to each correlation. The other factor averages a primitive additive character on the subgroup generated by $A$ modulo

$$
M'=M/\gcd(M,A^h-1).
$$

Its order is divisible by $R/\gcd(R,h)$. Indeed, with $g=\gcd(M,A^h-1)$ and $s'=\operatorname{ord}_{M'}(A)$, one has $A^{hs'}\equiv1\bmod\operatorname{lcm}(g,M')$. The kernel of reduction from the units modulo $M$ to this last modulus has order supported on primes of $M$, since the two moduli have the same prime divisors. As $R\mid s$ and $\gcd(R,M)=1$, it follows that $R\mid hs'$.

The fraction of shifts with $\gcd(R,h)>\sqrt R$ is at most the number of divisors of $R$ divided by $\sqrt R$, hence $O(R^{-1/4})$ by the elementary divisor bound. For all other shifts the order is at least $\sqrt R>D^{\delta/8}$. Since $M'\le D^2$, the subgroup estimate gives a power saving, proving (4). For every fixed $D>1$ there is also a uniform strict bound below $1$ on the absolute average. Indeed $P_D\le D$ and the phases at $0$ and $1$ are different $D$th roots of unity.

## Short intervals and large conductors

Fix an integer $J>5/\delta$ and a block $I$ of $J$ consecutive indices in (3). For a unit $v$ modulo $D\mid B$, put

$$
G(D,v)=\mathbb E_{0\le j_i<N,\ i\in I}
 \mathrm e_D\left(v\sum_{i\in I}u_i F(j_i)\right).
$$

The averaging variables are independent. We prove, for some $\beta>0$,

$$
|G(D,v)|\ll b^{-\beta}\qquad (D>b^{\delta/4}). \tag{6}
$$

Take the constants $\epsilon,\tau,k$ of the second exponential sum bound for $\gamma=\delta/8$, decreasing $\epsilon$ to at most $1$ if necessary. Fix $0<\eta<\epsilon\delta/100$ and put $g=\gcd(c,D)$.

### Small common divisor

Suppose $g\le D^\eta$. We estimate a single factor of $G$. Use the preceding decomposition (5) with $v$ replaced by $v u_i$. Here $R,c_Q\le g$ and $D^{1-\eta}\le M\le D^{1+\eta}$. Fixing $j$ modulo $R$ leaves an average of

$$
\mathrm e_M(v_3 (A^R)^\ell)
$$

with $v_3$ a unit and $\ell$ in an interval of length $\gg b^\delta/R$. For $d\mid M$ with $d>M^\epsilon$, (2) and $\gcd(c,d)\le c_Q$ give

$$
\operatorname{ord}_d(A^R)\ge (d/c_Q)^\delta/R
\ge d^\delta D^{-\eta(1+\delta)}\ge d^{\delta/2}.
$$

Let $l=\min(\lfloor b^{\delta/2}\rfloor,\operatorname{ord}_M(A^R))$. Translate $\ell$ by a sum of $k$ independent uniform shifts in $[0,l)$ and average. The boundary error is $O(k l R/b^\delta)$, a negative power of $b$. At fixed $\ell$, each shift contributes an independent uniform power from the set of the first $l$ powers of $A^R$ modulo $M$, which are distinct. The fraction in any given residue class modulo $d$ as above is at most

$$
1/l+1/\operatorname{ord}_d(A^R)<d^{-\delta/8}
$$

for large $b$, since $l\gg M^{\delta/3}$. The second exponential sum bound applies, giving (6) in this case.

### Large common divisor

Suppose $D/g\le D^\eta$. Write $s_0=\operatorname{ord}_D(A)$. We have $s_0\le D/g$, because $A\equiv1\bmod g$. Also

$$
F(j+s_0)\equiv F(j)+F(s_0)\pmod D,
$$

since $(A^j-1)F(s_0)=F(j)(A^{s_0}-1)$. On each progression modulo $s_0$ the phase is therefore linear, with the same slope across progressions. Its effective modulus is

$$
D_*=\frac D{\gcd(D,F(s_0))}\ge g/s_0>1
$$

by the valuation identity for primes dividing $g$. Write $v_*=vF(s_0)/\gcd(D,F(s_0))$, a unit modulo $D_*$. Let $y_i$ be the centered representative of $v_* u_i$ modulo $D_*$. Since $(A-1)F(s_0)$ is divisible by $D$, we have $A\equiv1\bmod D_*$. Consequently

$$
2^w y_{i+1}\equiv3y_i\pmod{D_*}
$$

for consecutive indices in $I$. If all $|y_i|\le D_* b^{-\delta/2}$, the congruences are equalities over the integers for large $b$. The first, nonzero $y_i$ would then be divisible by $2^{w(J-1)}>b$, which is impossible. Choose an index with $|y_i|>D_* b^{-\delta/2}$. Summing the geometric progression on each residue class modulo $s_0$ bounds its normalized factor by $O(s_0 b^{\delta/2}/N)$, proving (6) here.

### Intermediate common divisor

In the remaining case $g>D^\eta$ and $D/g>D^\eta$. Set $H=\lfloor b^{\eta\delta^2/8}\rfloor$. Translate all the variables in $G$ by the same uniform shift in $[0,H)$, with boundary error $O(JH/N)$. By Cauchy–Schwarz in the original variables, expansion of the square gives

$$
|G(D,v)|^2\ll JH/N+1/H+
\max_{1\le h<H,\ v'}|G(D_h,v')|,\qquad
D_h=\frac D{\gcd(D,A^h-1)},
$$

where $v'$ runs over units modulo $D_h$. In fact two shifts $a_1>a_2$ with difference $h$ give a constant plus $A^{a_2}(A^h-1)F(j_i)$ in each difference of $F$ values. The diagonal contributes $1/H$.

Since $A\equiv1\bmod g$, we have $D_h\le D^{1-\eta}$. On the other hand $\operatorname{ord}_D(A)\le hD_h$, by reduction modulo $D/D_h$, so (2) gives

$$
D_h\ge (D/g)^\delta/h\ge b^{\eta\delta^2/8}.
$$

Iterate only while $D>b^{\delta/4}$ and neither previous case applies. The upper bound $D_h\le D^{1-\eta}$ limits the number of iterations in terms of $\delta$ alone. If a resulting conductor is at most $b^{\delta/4}$, it is still at least $b^{\eta\delta^2/8}$. For such a conductor one factor of $G$ is bounded by $O(D^{-\beta_0}+D/N)$ by (4) and completion into periods of length at most $D$. All terminal estimates thus save a fixed power of $b$, and finitely many square roots preserve a power saving. This proves (6).

## Covering and assembly

For $1<D\le b^{\delta/4}$, the same completion into periods bounds a single factor by $O(D^{-\beta_0}+D/N)$. Thus for some fixed $D_0$ and $\beta_1>0$ it is at most $D^{-\beta_1}$ for $D>D_0$ in this range. For $1<D\le D_0$ it is at most a fixed $\rho<1$ for large $b$, by the strict bound following (4).

Take $K=J U$ for a fixed positive integer $U$. The Fourier coefficients of the distribution of (3) are products over $U$ disjoint blocks. A nontrivial character modulo $B$ has the form $\mathrm e_D(v\,\cdot)$ with $1<D\mid B$ and $\gcd(v,D)=1$. There are at most $D$ characters for each conductor $D$ and at most $b$ in all. The sum of absolute values of the nontrivial coefficients is at most

$$
\sum_{2\le D\le D_0}D\rho^U+
\sum_{D>D_0}D^{1-\beta_1 U}+
b(C_1 b^{-\beta})^U
$$

for a constant $C_1$ from (6). Choose $U$ so large that the first two terms sum to less than $1/2$ and $\beta U>1$. For sufficiently large $b$ the display is less than $1$. Fourier inversion gives positive mass at every residue, proving the covering assertion.

Finally put $h=r-K$. Reserve the last $K$ exponents at

$$
e_{h+i}=(K-1-i)(w+LN)+L j_i,\qquad 0\le i<K.
$$

They are strictly decreasing for every choice of the shifts. With all shifts initially zero, subtract these last $K$ terms from $W$. The difference remains prime to $3$. Write $t=1+v_3(\operatorname{ord}_c(2))$. By (1), $t\le1+\log_3 L\le\delta\log_3 b+O_{K,z}(1)$, so the stated lower bound on $r$ ensures $h\ge\max(2,t+\lceil\log_3 c\rceil)$.

Use the elementary representation lemma with $h$ terms and parameter $z+K$ on this difference, modulo $c3^{r+z}$. Require the smallest of these first $h$ exponents to be at least $K(w+LN)$ to preserve the order. Since $\operatorname{lcm}(2,\operatorname{ord}_c(2))\le L$, the required ceiling is

$$
O_{K,z}\big(K(w+LN)+hL\big)
=O_{\delta,z}(b^{2\delta}+r b^\delta).
$$

Changing the shifts adds $c3^h\sum_i u_i F(j_i)$ to the represented integer. This preserves the congruence modulo $c$ and modulo $3^{r+z}$ because $A\equiv1\bmod 3^{K+z}$. After dividing the discrepancy by $c$, the remaining condition modulo $B$ is soluble by (3), since $3^h$ is a unit there. This argument does not require $c$ and $B$ to be coprime.

For the finitely many smaller $b$, use the elementary representation lemma directly with $c=b$, increasing $C$ to cover the resulting linear bounds in $r$. This proves the theorem.

## First visits in one interval for many moduli

Fix $m,n\ge0$, $A_0>0$ and $0<\lambda<1$. Choose any $\xi>0$. For all sufficiently large integers $H$ put

$$
k=\left\lceil(1+\xi)A_0\log_3 H\right\rceil .
$$

For each positive $x$ prime to 3, consider all $y$ in the single interval

$$
2^H3^{-k}x-2^{H^\lambda}<y<2^H3^{-k}x
$$

that first reach $x$ at step $H$, stay strictly above $x$ until then and use exactly $k$ odd steps. Their residues cover **every class** modulo **each** $2^n3^m b$ with $1\le b\le H^{A_0}$ and $\gcd(b,6)=1$. The same interval and the same two step counts work for all these moduli. The representative can depend on the class and modulus.

Indeed take $0<\delta<\min(1/4,\xi,\lambda/(2A_0))$. For each class set $r=k-q$, $S=H-n$ and $z=m+q$. The excess of $r$ over $(1+\delta)\log_3 b$ tends to infinity uniformly. The theorem gives

$$
n+e_0+1\le n+1+O_{\delta,m,n,A_0,\xi}(H^{2\delta A_0}+H^{\delta A_0}\log H)=o(H^\lambda).
$$

Consequently there are more than $2k+2$ final halvings, and the inverse estimate and interval bound in [Section 3 of Progressions](Progressions.md#3-from-the-congruence-to-a-first-visit) give the assertion. In particular $x=1$ gives a set of convergent starts with this simultaneous coverage.
