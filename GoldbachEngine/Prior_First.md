# The first signed sum and a possible exceptional character

Use the interval $I=[X/8,5X/8]$, $L=\log X$, $e(t)=e^{2\pi it}$ and $\lambda(m)=(-1)^{\Omega(m)}$. Let
$$
P(\alpha)=\sum_{p\in I,\ p\ {\rm prime}} e(p\alpha),\qquad
G(\alpha)=\sum_{m\in I}\lambda(m)e(m\alpha)\sum_{d\mid m} c_d
$$
for bounded coefficients supported on $d\le X^\xi$ with fixed $\xi<1$. The coefficient of $e(n\alpha)$ in $PG$ is the first sum $A(n)$ of [the signed sieve](Prior_Signed.md) for $c_d=\alpha_d$. Set
$$
Q=\exp(L^{1/3}),\qquad T=\exp(\sqrt L).
$$
Let $\mathfrak M$ be the union modulo one of $| \alpha-h/q|\le Q/X$, $q\le Q$, $(h,q)=1$. These arcs are disjoint for large $X$.

**Theorem 1.** Let $\chi$ of conductor $r\le Q$ be the possible exceptional primitive real character with real zero $\beta>1-c_0/\sqrt L$, for a sufficiently small absolute $c_0>0$. For every fixed $D>0$ and positive $n\le X$,
$$
\left|\int_{\mathfrak M} P(\alpha)G(\alpha)e(-n\alpha)\,d\alpha\right|
\ll X L^{12}\frac{(n,r)}r+O_D(XQ^{-D}). \tag{1}
$$
Omit the first term when there is no such character. The bound holds without a density loss in $n$. In particular any loss of a fixed logarithmic saving on these arcs requires $r/(n,r)$ to be bounded by a fixed power of $L$.

**Theorem 2.** A very close real zero can force a large value of the **full** first sum at individual targets. For the two parameter rows of the signed sieve, let $V$ be the constant in its equation (4), and take sufficiently fine fixed meshes. There are absolute $C,c>0$ such that if a primitive real $\chi$ of large conductor $r$ has a real zero $\beta$ with
$$
X\ge r^C,\qquad \eta=(1-\beta)\log X<c,
$$
then at every even $X/2<n\le X$ divisible by $r$,
$$
-\chi(-1)A(n)\ge V M,\qquad
M=\mathfrak S(n)|I\cap(n-I)|/L^2. \tag{2}
$$
Here $\mathfrak S(n)=2\prod_{p>2}(1-(p-1)^{-2})\prod_{p\mid n,\ p>2}(p-1)/(p-2)$, and $V>0$ in both rows. This theorem also applies for $r>Q$. Its hypothesis is conditional. No such zero is known to be required by the construction.

In particular, even a bound of $O(X^{1-\epsilon})$ targets with $|A(n)|\ge VM$ for a single fixed $\epsilon>0$ would imply a real zero-free region $1-\beta\gg_\epsilon1/\log r$ for **all** sufficiently large conductors. Take $X=r^F$ with fixed $F>\max(C,1/\epsilon)$ and count the $\gg X/r$ even multiples. For odd characters the large values are positive, the adverse direction in the first signed term of the Goldbach lower bound. A negative value from an even character has the opposite effect.

## 1. Small-denominator twists

By [Landau–Page and the classical zero-free region, Tao, Notes 2, Theorems 53–54 and surrounding discussion](https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/), at height $\le2T$ the region $\Re s>1-c_0/\log T$ for primitive conductors $\le Q$ has at most the indicated simple real zero. The zeta function obeys the same exclusion without an exception. Use $\psi$ for a character modulo $\le Q$ and $\psi^*$ for the primitive character inducing it.

For fixed $\rho>0$, uniformly on $X^\rho\le Y\le X$, some $c_\rho>0$ gives
$$
\sum_{m\le Y}\lambda(m)\psi(m)
\ll_\rho Y e^{-c_\rho\sqrt L}
\quad\text{if }\psi^*\ne\chi . \tag{3}
$$
If the exceptional character is absent the restriction is empty. Here are details to ensure that the reciprocal of the $L$-function is controlled. Set $\delta=c_0/(10\log T)$. On the disc of radius $4\delta$ about $1+\delta+it$ for $|t|\le T$ use $F(s)=L(s,\psi)$ for nonprincipal characters. For principal characters multiply this function by $(s-1)/(s+1)$ to cancel the pole. These functions are nonvanishing there. They satisfy $|F|\le(\log T)^{O(1)}$. For a nonprincipal character truncate at $T^4$ and use partial summation with character partial sums bounded by the modulus. For the principal character use the same zeta truncation with the integral tail $(T^4)^{1-s}/(s-1)$ and error $O((1+|s|)T^{-4\Re s})$, and bound the removed Euler factors by $\prod_{p\le Q}(1+p^{-1+3\delta})\le(\log T)^{O(1)}$. At the center $1/|F|\ll(\log T)^2$ by absolute convergence and the pole correction.

Apply Harnack's inequality to $C_1\log\log T-\log|F|$ with $C_1$ sufficiently large. On the concentric disc of radius $2\delta$ the upper bound is three times its value at the center by the Poisson kernel. This gives $1/L(s,\psi)\ll(\log T)^{O(1)}$ throughout $1-\delta\le\Re s\le1+1/\log Y$, $|\Im s|\le T$. The Dirichlet series of $\lambda\psi$ there continues as $L(2s,\psi^2)/L(s,\psi)$. Use truncated Perron at height $T$ from $1+1/\log Y$ and move to $1-\delta$. For a half-integer endpoint the truncation error is $O(Y\log Y/T)$, by summing the bound $\min(1,1/(T|\log(Y/m)|))$ times $(Y/m)^{1+1/\log Y}$ near and away from $Y$. Moving the endpoint to that half-integer costs at most one. The vertical and horizontal costs are $\ll (Y^{1-\delta}+Y/T)(\log T)^{O(1)}$. This proves (3).

For primes the [classical progression estimate with exceptional term, Exercise 55 of the same notes](https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/) gives, after removing prime powers and partial summation, for $|b|\le Q/X$,
$$
\sum_{p\in I}\psi(p)e(bp)
=\mathbf1_{\psi^*=1}J_1(b)-\mathbf1_{\psi^*=\chi}J_\beta(b)+O_D(XQ^{-D}),
\qquad
J_u(b)=\int_I t^{u-1}e(bt)\frac{dt}{\log t},
$$
where the sum is over primes. The modulus satisfies $\log Q=o(\sqrt L)$ and a real zero left of our threshold contributes at most $O(Xe^{-c_2\sqrt L})$ for a fixed $c_2>0$ before the oscillatory partial summation. Its cost $O(1+Q)$ is harmless. Integration by parts gives $|J_u(b)|\ll X/(1+X|b|)$ for $u=1,\beta$.

## 2. Keeping the saving in the denominator

For reduced $h\bmod q$, expand $e(hv/q)$ on the units in characters. The coefficient of the character induced by $\chi$ is
$$
\frac1{\varphi(q)}\sum_{v\bmod q}^{*}\overline{\chi(v)}e(hv/q).
$$
It vanishes unless $q=rs$ with $(r,s)=1$ and $s$ squarefree. In that case it is $\chi(h)$ times a constant of modulus $\sqrt r/\varphi(q)$. Indeed inclusion-exclusion on primes of $q$ outside $r$ leaves zero unless the divisor removed equals $q/r$, by summing over lifts of each residue modulo $r$. The primitive Gauss sum has modulus $\sqrt r$ by finite Parseval, since nonunit frequencies vanish by primitivity and unit frequencies have equal modulus. For the principal character the coefficient is $\mu(q)/\varphi(q)$.

Consequently on each arc
$$
P(h/q+b)=\frac{\mu(q)}{\varphi(q)}J_1(b)+\chi(h)P_{q,\chi}(b)+O_D(XQ^{-D}),\qquad
|P_{q,\chi}(b)|\le\frac{\sqrt r}{\varphi(q)}|J_\beta(b)|, \tag{4}
$$
where the second term occurs only for the indicated $q=rs$. All primes in $I$ exceed $Q$. Errors in this and subsequent expansions can absorb any fixed power of $Q$ by starting with larger $D$.

In $G$ write $m=dv$, $a=(d,q)$, $t=(v,q/a)$, $v=tw$, $q'=q/(at)$. Then $(w,q')=1$ and the additive factor on $w$ is $e(h(d/a)w/q')$ with reduced numerator. The remaining factor $e(bdtw)$ costs $O(1+Q)$ in partial summation. All endpoints for $w$ exceed $X^{(1-\xi)/2}$ for large $X$. Apply (3) to every induced character except $\chi$. Even summing over $d$ costs only $\sum_{d\le X^\xi}1/d\ll L$ after the length bound $O(X/(dt))$. It follows that
$$
G(h/q+b)=\chi(h)G_q(b)+O_D(XQ^{-D}), \tag{5}
$$
with the first term absent unless $r\mid q$. In particular without an exceptional character all these arcs give only errors. For $q=rs$ as in (4), any surviving term requires $at\mid s$. For fixed $a,t$, summing $1/d$ over multiples of $a$ and using the trivial length bound for the remaining character give
$$
|G_q(b)|\ll
\sum_{at\mid s}\frac{\sqrt r}{\varphi(q')}\frac{XL}{at}
\le \frac{\sqrt r\,XL}{\varphi(q)}3^{\omega(s)}
\tag{6}
$$
up to the fixed coefficient bound. Here $\omega$ counts distinct prime factors and $\varphi(q)/\varphi(q')\le at$. When $q$ is a multiple of $r$ outside this form, both principal and exceptional terms of (4) vanish.

Insert (4)–(6) in the integral. For the principal term of (4) the sum over reduced $h$ of $\chi(h)e(-nh/q)$ has modulus at most $\sqrt r\,(s,n)$ by the Chinese remainder theorem and the Ramanujan sum bound. For its exceptional term the sum is $c_q(n)$ of modulus at most $(q,n)$. The two bounds follow from the prime-power formula for Ramanujan sums and the primitive Gauss sum just used. Since $\int_{|b|\le Q/X}|J_u(b)|\,db\ll L$, the total main contribution is
$$
\ll XL^2\frac{r(r,n)}{\varphi(r)^2}
\sum_{s\le Q}\frac{3^{\omega(s)}s}{\varphi(s)^2}.
$$
The sum is $O((\log(2Q))^3)$ by its Euler product and [Mertens' estimates](https://terrytao.wordpress.com/2013/12/11/mertens-theorems/), and $r/\varphi(r)\ll\log(2r)$. Integrated errors cost $O_D(XQ^{-D})$ since total arc measure is $O(Q^3/X)$ and both sums are trivially $O(XL)$. This proves (1).

## 3. A rare prime among the factors

We prove Theorem 2 in a slightly more general form. Suppose every pair of units $u,v\bmod r$ with $u+v\equiv n$ satisfies $\chi(u)\chi(v)=h$ for a fixed $h=\pm1$, and every odd prime divisor of $r$ except possibly 3 divides $n$. For $r\mid n$ this holds with $h=\chi(-1)$. We will show $-hA(n)\ge VM$ under these conditions.

Keep the fixed $a$ of the signed sieve, $y=X^a$. Call a prime $q$ rare if $\chi(q)=1$. We claim the number of primes $p\in I$ with $m=n-p\in I$ having no prime factor below $y$ and satisfying $\lambda(m)=h$ is
$$
\ll (\eta+o(1))M . \tag{7}
$$
The constants are absolute for the two rows. Take $C$ so large that $r<y$. Then $p,m$ are units modulo $r$. If $p$ and all prime factors of $m$ have character value $-1$, we have $h=-\lambda(m)$. Thus (7) only requires an upper bound for representations containing a rare prime. We give the estimates since ordinary progression errors taken one at a time need not retain this saving.

For either $l=1$ or an integer $l\le X/y$ with all prime factors $\ge y$, put $Y=X/l$. We need the number of rare primes $q\in[Y/8,5Y/8]$ such that $n-lq$ has no prime factor below $y$ and is positive. We show that this number is
$$
\ll(\eta+o(1))\mathfrak S(n)Y/(\log Y)^2 \tag{8}
$$
uniformly in $l$. Choose $R_0=Y^{1/40}$. Increasing $C$ if necessary gives $r\le R_0^{1/2}$. We use [Gallagher's exceptional estimate, Bhowmik and Grimmelt, Proposition 5.2(2)](https://link.springer.com/content/pdf/10.1007/s10476-026-00191-z.pdf#page=23). Indeed $\exp(\sqrt{\log Y})\le R_0\le Y$ for large $Y$, and $\eta<c$ puts the zero in the exceptional region at level $R_0$ by taking $c$ sufficiently small. For $J=[Y/8,5Y/8]$ this gives
$$
\sum_{\operatorname{cond}\psi\le R_0}^{*}
\left|\sum_{j\in J}\left(\Lambda(j)\psi(j)-\mathbf1_{\psi=1}
+\mathbf1_{\psi=\chi}j^{\beta-1}\right)\right|
\ll\eta Y. \tag{9}
$$
The star sums primitive characters including conductor 1. The normalizing factor $|J|+Y/R_0$ is $O(Y)$. Discarding higher powers in the von Mangoldt term costs $O(R_0^2\sqrt Y\log^2 Y)=o(Y)$ in aggregate. Rounding $Y$ to an integer in this application has no effect on these bounds.

For odd primes $v<z_0=R_0^{1/100}$ with $v\nmid nr$, let $Z_v(q)=\mathbf1_{v\mid n-lq}$. We have $z_0<y$ so $(l,v)=1$. For comparison let the $Z_v$ be independent Bernoulli variables with means $f_v=1/(v-1)$. Write $Z_d=\prod_{v\mid d}Z_v$ for squarefree products of sieve primes and $Z_1=1$. For any polynomial $U=\sum_{d\le R_0^{1/2}}u_d Z_d$ nonnegative on zero-one inputs, we have
$$
\sum_{q\in J,\ q\ {\rm prime}} (1+\chi(q))(\log q)U(Z(q))
\ll(\eta+o(1))Y\,\mathbb E U. \tag{10}
$$

To see this expand $q\equiv n/l\bmod d$ in characters. As $q>d$ induced characters can be replaced by their primitive versions on these primes. For primitive $\psi$ of conductor $s$ the untwisted coefficient, apart from the unit factor $\overline{\psi(n/l)}$ with division modulo $s$, equals
$$
b_s=\sum_{s\mid d}\frac{u_d}{\varphi(d)}
=\mathbb E\left[U\prod_{v\mid s}\frac{Z_v-f_v}{1-f_v}\right].
$$
This applies to $s$ dividing an index of the polynomial. A monomial missing a prime of $s$ gives expectation zero, and for all others the extra product equals one on their support. Hence $|b_s|\le\mathbb E U$ since $f_v\le1/2$. The twists by $\chi$ are distinct from the untwisted characters and from one another, since $(s,r)=1$, and have conductor $rs\le R_0$. The only main corrections in (9) therefore combine to give
$\mathbb E U\sum_{j\in J}(1-j^{\beta-1})\ll\eta Y\mathbb E U$.
Bounding all remaining terms with (9) proves (10).

We record a square majorizing survival with small expectation. Put $D_0=R_0^{1/4}$, extend $f_v$ and $g_v=f_v/(1-f_v)$ multiplicatively to the squarefree products, and set $J_0=\sum_{d\le D_0}g_d$. Choose real weights by inversion over multiples,
$$
\sum_{k\mid d,\ d\le D_0} w_d f_d=\mu(k)g_k/J_0 \qquad(k\le D_0).
$$
Here all indices are on the sieve primes. Thus $w_1=1$, and $U=(\sum_{d\le D_0} w_d Z_d)^2$ is one on survivors and nonnegative everywhere. It has the required support on reducing $Z_v^2=Z_v$. Its expectation is
$$
\sum_{d,e\le D_0} w_d w_e f_{[d,e]}=1/J_0,
$$
by expanding $1/f_{(d,e)}=\sum_{k\mid(d,e)}1/g_k$, with brackets denoting least common multiple and parentheses gcd. The unrestricted normalized $g$ weights have expected log product $\sum_{v<z_0,\ v\nmid 2nr} f_v\log v\le\log z_0+O(1)$ by Mertens. Hence Markov retains at least half their mass at $D_0$. This gives
$$
1/J_0\le2\prod_{v<z_0,\ v\nmid 2nr}(1-1/(v-1))\ll\mathfrak S(n)/\log Y.
$$
The product comparison uses $(1-1/v)(1-1/(v-1)^2)=1-1/(v-1)$, and at most the prime 3 is omitted by $r$ alone. Equation (10) now proves (8) after division by $\gg\log Y$.

Use (8) first with $l=1$ and $q=p$ to count rare first summands. For a rare factor $q\mid m$ put $l=m/q$. Then $p=n-lq$ exceeds $y$, so (8) applies again. Since $\log Y\ge aL$ and
$$
\sum_{\substack{l\le X/y\\v\mid l\Rightarrow v\ge y}}\frac1l
\le\prod_{y\le v\le X}(1-1/v)^{-1}\ll_a 1
$$
with prime $v$, summing proves (7). Here $|I\cap(n-I)|\ge X/4$.

## 4. From parity concentration to the first signed sum

In Section 2 of [the signed sieve](Prior_Signed.md), replace the odd-factor weight by $(1+h\lambda(m))/2$. Let $S_h,S_{v,h}$ be the resulting sifted count and the corresponding count marked by $v\mid m$. The same lower sieve for $S_h$ and upper sieves for $S_{v,h}$ yield
$$
S_h-\frac12\sum_{y\le v\le X^b,\ v\ {\rm prime}} S_{v,h}
\ge (V-o(1)-e_{\rm mesh})M+\frac h2 A(n).
$$
Indeed the ordinary discrepancy and main term remain unchanged. Only the signed remainder changes, by replacing the factor $-1/2$ with $h/2$. The coefficients in [Matomäki, Lemma 2](https://users.utu.fi/ksmato/wp-content/uploads/sites/1432/2025/04/Goldbach_k2pl2p1.pdf#page=3) are independent of the sifted sequence, so this uses exactly the original $A(n)$. The fixed mesh loss $e_{\rm mesh}$ can be made arbitrarily small. The left side is bounded above by $S_h$, which is the count estimated in (7). Thus
$$
-hA(n)\ge(2V-2e_{\rm mesh}-O(\eta)-o(1))M.
$$
Taking the mesh sufficiently fine, then $c$ sufficiently small, proves (2).

## 5. A conditional upper bound for exceptions

Under GRH for Dirichlet $L$-functions, the number of $X/2<n\le X$ where the coefficient of $PG$ has modulus $\ge X/L^D$ is
$$
O_{\epsilon,D}(X^{(1+\xi)/2+\epsilon})
$$
for every fixed $D,\epsilon>0$. This holds also if $P$ is the sum with any coefficients of modulus at most one on $I$, covering the second signed sum with its own $\xi$. In particular the exponent for the first row with $\xi=0.48$ is $0.74+\epsilon$ for both sums.

Indeed [Baker and Harman](https://doi.org/10.1112/jlms/s2-43.2.193), as stated in [He and Huang, (1.3)–(1.4)](https://www.impan.pl/shop/en/publication/transaction/download/product/91740#page=1), give under GRH
$\sup_\gamma|\sum_{k\le Y}\mu(k)e(\gamma k)|\ll_\epsilon Y^{3/4+\epsilon}$.
The identity $\lambda(k)=\sum_{v^2\mid k}\mu(k/v^2)$ transfers this bound to $\lambda$ by convergence of $\sum v^{-3/2}$. Complete multiplicativity then gives
$$
\sup_\alpha|G(\alpha)|\ll_\epsilon\sum_{d\le X^\xi}(X/d)^{3/4+\epsilon}
\ll_\epsilon X^{(3+\xi)/4+\epsilon}
$$
for small $\epsilon$. Parseval and $\int_0^1|P|^2\le X$ give the count on decreasing $\epsilon$. This still permits individual exceptions. Neither this estimate nor the control of the major arcs proves the pointwise sign needed for Goldbach.
