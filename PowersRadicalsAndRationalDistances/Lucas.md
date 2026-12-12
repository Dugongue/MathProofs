# A simple primitive prime divisor at every sufficiently large Lucas index

**Status.** Written proof assuming the all-degree, slope-one $abc$ inequality announced by Alpöge and a collaborator on 7 December 2026. The argument uses the stated inequality as a hypothesis. It has not been formally verified.

## Result and comparison

Let $u,v$ be coprime integers, $v\ne0$, and let $\alpha,\beta$ be the roots of $X^2-uX+v$. Assume $\gamma=\alpha/\beta$ is not a root of unity. Put $A=\max(|\alpha|,|\beta|)$, $\Delta=u^2-4v$ and $U_j=(\alpha^j-\beta^j)/(\alpha-\beta)$. The rank of a prime is its first positive index of divisibility.

**Theorem 1.** Uniformly over all these Lucas sequences, as $n\to\infty$,

$$
\sum_{\substack{p\nmid 2v\Delta,\ \mathrm{rank}(p)=n\\p\parallel U_n}}\log p
=\varphi(n)\log A\left(1+O\left(\frac1{\log\log n}\right)\right).
$$

The sum with $p^2\mid U_n$ in place of $p\parallel U_n$, weighted by $v_p(U_n)\log p$, is $O(\varphi(n)\log A/\log\log n)$. In particular, there is an absolute threshold beyond which **every index** has a prime divisor of multiplicity one appearing there for the first time.

This sharpens the conclusion of [Samin Riasat, Theorem 1.1](https://arxiv.org/pdf/2611.20650), which uses only rational $abc$ and gives density one for each fixed sequence, with pointwise control when $\varphi(n)/n$ is bounded below. Here the hypothesis is stronger. The distinction matters for indices such as the products of the first $k$ primes. The result does not assert that *all* primitive divisors are simple.

Two consequences address the complements of the [Wikipedia prime-number questions](https://en.wikipedia.org/wiki/List_of_unsolved_problems_in_mathematics#Prime_numbers).

* For every integer $a\ge2$ and every sufficiently large $n$, a prime $p$ has $\operatorname{ord}_p(a)=n$ and $a^{p-1}\not\equiv1\bmod p^2$. The threshold is independent of $a$.
* For $(u,v)=(a,-1)$, $a\ge1$, every sufficiently large $n$ is the exact rank of a Lucas non-Wieferich prime. This includes Fibonacci and Pell numbers. The existence of a Wall–Sun–Sun prime, or infinitely many Wieferich primes in any particular base, does not follow.

## A uniform theorem for algebraic numbers

Use natural logarithms and the absolute logarithmic Weil height $h$. For $\gamma\ne0$ algebraic and not a root of unity set $K=\mathbb Q(\gamma)$, $k=[K : \mathbb Q]$, $H=h(\gamma)$. At a finite prime $\mathfrak p$ of $K$ use the integral valuation and weight $w_{\mathfrak p}=\log N\mathfrak p/k$. Write $r_{\mathfrak p}$ for the residue order of $\gamma$ at places where it is a unit. Put

$$
S_n=\sum_{\substack{r_{\mathfrak p}=n\\v_{\mathfrak p}(\gamma^n-1)=1}}w_{\mathfrak p},\qquad
B_n=\sum_{\substack{r_{\mathfrak p}=n\\v_{\mathfrak p}(\gamma^n-1)\ge2}}
v_{\mathfrak p}(\gamma^n-1)w_{\mathfrak p}.
$$

**Theorem 2.** For each fixed $D$, uniformly for $k\le D$,

$$
S_n=\varphi(n)H\left(1+O_D(1/\log\log n)\right),\qquad
B_n=O_D(\varphi(n)H/\log\log n).
$$

### Hypothesis and elementary bounds

We use the assertion named `SlopeOneExplicit` in `AbcInequalityRelative.lean`, recorded in [§6 of the Waterloo guide to the 41 statements](https://www.math.uwaterloo.ca/~mrubinst/alpoge_41_statements/). For a number field $F$ of degree $f$, $x\in F\setminus\{0,1\}$ and integer $t\ge0$, assume

$$
h(x)\le(1+1/(t+1))R_F(x)
+E_t\frac{\log |\operatorname{disc} F|}{f}
+C_t(1+\log f)^{E_t},
\qquad E_t=2^{2^{13}(t+2)},\quad C_t=2^{2^{\,2^{16}(t+2)}}.
$$

Here $R_F$ sums $\log N\mathfrak P/f$ once for each finite prime at which $x$ or $x-1$ is a nonunit.

We use $H\gg_D1$. Indeed, the minimal polynomial of an algebraic number of degree at most $D$ and height at most $1$ has coefficients bounded by $2^D e^D$, by expanding its roots and using the Mahler measure formula. There are finitely many such numbers. A nonzero one of height zero has all powers in this finite set and is torsion.

Set $L=\log\log n$, $y=(\log n)/8$ and

$$
m=\prod_{p\mid n,\ p\le y}p,\qquad T=n/m,\qquad M=\varphi(m)T.
$$

The product of primes up to $y$ is at most $\exp(4y)$ for $y\ge2$. Indeed the product on $(2^{j-1},2^j]$ divides $\binom{2^j}{2^{j-1}}\le 2^{2^j}$, and summing the logarithms up to the next power of two proves the claim. Hence $m\le\sqrt n$ and $T\ge\sqrt n$. Also

$$
\frac{\varphi(n)}{M}=\prod_{p\mid n,\ p>y}(1-1/p)=1+O(1/L)
$$

since the omitted primes have reciprocal sum at most $\log n/(y\log y)$. This is the reason to keep the small prime divisors of $n$ together.

Let $F=K(\zeta_m)$ for a primitive $m$th root of unity. Then $f\le Dm$ and

$$
\frac{\log|\operatorname{disc}F|}{f}\le \log m+O_D(1+H).
$$

For the cyclotomic field the normalized log discriminant is at most $\log m$ since $\Phi'_m(\zeta_m)$ divides $m\zeta_m^{m-1}$ in its integers, and the field discriminant divides the polynomial discriminant. For the relative extension take $\theta=b\gamma$ with $b>0$ the leading coefficient of the primitive minimal polynomial. It is integral. The Mahler measure formula gives $b\le e^{DH}$ and all conjugates of $\theta$ have modulus at most $e^{2DH}$. The relative discriminant divides the discriminant of the relative power basis of $\theta$. Under each embedding its absolute value is bounded by $(2e^{2DH})^{D(D-1)}$ by the product of root differences. Taking norms and applying the discriminant tower formula gives the bound, including the case when the two fields intersect.

Take $t=\lfloor L/200000\rfloor$. Both $\log C_t=O((\log n)^{0.23})$ and $E_t=O((\log n)^{0.03})$ follow directly from the displayed exponents. Thus the two additive terms in the hypothesis together are at most $(1+H)n^{o_D(1)}=o_D(TH/L)$. For each primitive $m$th root $\xi$, apply the hypothesis to $x_\xi=\gamma^T/\xi$. It has height $TH$, so

$$
R_F(x_\xi)\ge TH(1-O_D(1/L)).
\tag{1}
$$

### Counting primes across the roots of unity

For each $\xi$, remove primes above $m$ and primes at which $\gamma$ is a nonunit. The loss in (1) is at most $\log m+2H$, by the finite parts of the heights of $\gamma$ and $\gamma^{-1}$. At each remaining prime $\mathfrak P$ above $\mathfrak p$, the $m$th roots of unity have distinct reductions, since the residue characteristic does not divide $m$. Exactly one primitive $\xi$ contributes if the reduction of $\gamma^T$ has order $m$, and none contribute otherwise. When it contributes,

$$
v_{\mathfrak P}(x_\xi-1)=v_{\mathfrak P}(\gamma^n-1)
$$

by factoring $(\gamma^T)^m-1$. The extension $F/K$ is unramified away from $m$ since the relative minimal polynomial of $\zeta_m$ divides $X^m-1$, whose discriminant is a unit there. Thus the valuations above are $v_{\mathfrak p}(\gamma^n-1)$, and the weights over $\mathfrak p$ sum to $w_{\mathfrak p}$.

Let $\mathcal P$ be the primes of $K$ away from $m$ at which $\gamma^T$ has order $m$. Summing (1), and bounding positive finite valuations of $x_\xi-1$ by $h(x_\xi-1)\le TH+\log2$, gives

$$
MH(1-O_D(1/L))\le R:=\sum_{\mathcal P} w_{\mathfrak p}
\le V:=\sum_{\mathcal P}v_{\mathfrak p}(\gamma^n-1)w_{\mathfrak p}
\le \varphi(m)(TH+\log2).
$$

Consequently $V-R=O_D(MH/L)$. Repeated factors across the entire set have total valuation weight at most $2(V-R)$ since $e\le2(e-1)$ for $e\ge2$.

### Removing smaller orders

The possible orders $d=r_{\mathfrak p}$ satisfy $d/\gcd(d,T)=m$. These are divisors of $n$ with the full prime powers of $n$ at every prime dividing $m$. If $\mathcal D$ denotes this set, then

$$
\sum_{d\in\mathcal D}\varphi(d)=mT\prod_{p\mid m}(1-1/p)=M.
$$

Indeed, over each prime power $p^a\parallel n$ one gets $\varphi(p^a)$ for $p\mid m$, and $\sum_{j=0}^a\varphi(p^j)=p^a$ otherwise. A prime of order $d$ divides $\Phi_d(\gamma)$ by the cyclotomic factorization. Its total weight together with all other primes of that order is at most

$$
h(\Phi_d(\gamma))\le\varphi(d)(H+\log2)
$$

by factoring over the roots of unity and using subadditivity of height for products. Hence the total radical weight with $d<n$ is bounded by $(M-\varphi(n))(H+\log2)=O_D(MH/L)$. Every place of exact order $n$ occurs in $\mathcal P$ since its residue characteristic is prime to $n$. Subtracting both smaller orders and repeated factors proves Theorem 2.

### Returning to Lucas sequences

Here $K$ is rational or quadratic. In fact $\beta=u/(1+\gamma)$ and $\alpha=\gamma\beta$ since $\gamma\ne-1$, so both roots belong to $K$. The homogeneous coordinates $(\alpha:\beta)$ are integral and relatively prime at finite places, since a common prime would divide both $u$ and $v$. At every infinite embedding their maximum absolute value is $A$. Hence $H=h(\alpha/\beta)=\log A$. Also $\log |2v\Delta|\le\log8+4H$. Places over these excluded primes cost $O(H)$ in $S_n$. For any remaining rational prime $p$, $\beta$ and $\alpha-\beta$ are units there, and $p$ is unramified since the quadratic polynomial has discriminant $\Delta$. Thus

$$
v_{\mathfrak p}(\gamma^j-1)=v_p(U_j)\quad(\mathfrak p\mid p).
$$

All places over $p$ have the same rank, with weights summing to $\log p$. Theorem 1 follows.

At a good odd prime, Frobenius either fixes both roots or swaps them. Thus $n\mid p-(\Delta/p)$ when $p$ has rank $n$, with $(\Delta/p)$ the Legendre symbol. The quotient is prime to $p$, so raising $\gamma^n$ to this quotient preserves valuation one by the geometric sum formula. Hence $p^2\nmid U_{p-(\Delta/p)}$. Taking $(u,v)=(a+1,a)$ gives roots $a,1$, proving the ordinary base claim as well.

### A numerical constant for counting the complementary primes

For each fixed sequence, if $W(X)$ counts good Lucas non-Wieferich primes up to $X$, then

$$
\liminf_{X\to\infty}\frac{W(X)\log A}{\log X}
\ \ge\ \prod_p\left(1+\frac1{p(p-1)}\right)
=\frac{\zeta(2)\zeta(3)}{\zeta(6)}.
$$

More generally, restrict to ranks $n\equiv b\bmod q$ for any fixed $q\ge1$. The same left side with the restricted count has lower bound

$$
\frac1q\prod_{p\mid\gcd(b,q)}\frac p{p-1}
\prod_{p\nmid q}\left(1+\frac1{p(p-1)}\right).
$$

Indeed fix $0<\eta<1$. By Theorem 1 every sufficiently large $n$ with $\varphi(n)\le Y=(1-\eta)\log X/\log A$ gives at least one such prime up to $X$, since even their product at that rank is at most $X$. Different ranks give distinct primes. For fixed $z\ge q$, the periodic function $g_z(n)=\prod_{p\le z,\ p\mid n}(1-1/p)^{-1}$ satisfies $g_z(n)\le n/\varphi(n)$. Count $n\le Yg_z(n)$ with $n\equiv b\bmod q$ separately in each residue class modulo $q\prod_{p\le z,\ p\nmid q}p$. A prime dividing $q$ divides every such $n$ exactly when it divides $b$. For each other prime up to $z$, the average local factor is $1+1/(p(p-1))$, independently by the Chinese remainder theorem. This gives $Y$ times the displayed expression truncated at $z$, up to $O_{z,q}(1)$. Let $X$, then $z$ tend to infinity and finally $\eta$ decrease to zero. The case $q=1$ gives the zeta quotient by Euler factors. For the base-$a$ specialization replace $\log A$ by $\log a$.

This refines the $1/q$ factor in [Riasat, Corollary 1.2](https://arxiv.org/pdf/2611.20650). The counting refinement itself tolerates a density-zero exceptional set because $g_z$ is bounded for fixed $z$. The main advance in the argument above is control of every sufficiently large rank.
