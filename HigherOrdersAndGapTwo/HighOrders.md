# The size of high-order Goldbach tests and a change of variable

For an even integer $n\ge4$ put $L=\log n$, $\ell=\log L$ and

$$
D=16\lceil\log_2(1+\lfloor\log_2 n\rfloor)\rceil,\qquad
P(t)=\sum_{\substack{p\le n-2\\p\ {\rm prime}}}t^{\Omega(n-p)-1}
=\sum_{j\ge0}A_jt^j .
$$

Here $\Omega$ counts prime factors with multiplicity. The constant term $R=A_0$ counts ordered prime pairs of sum $n$. Write

$$
T_k=\sum_{j\ge k}\binom{j-1}{k-1}D^{-j}A_j .
$$

For even $k\ge2$ the original test is

$$
G_k=\left.\frac{t^k}{(k-1)!}\left(\frac{d}{dt}\right)^{k-1}\frac{P(t)}t\right|_{t=1/D}
+\frac{P(1/D)}{4n}=-R+T_k+\frac{P(1/D)}{4n}.
$$

The identity follows by differentiation and the last term belongs to $(0,1/4]$. In particular $G_k\le0$ implies $R>0$.

**Pointwise theorem.** Fix an odd prime $q$. Consider all even $n$ for which $q$ is the least prime not dividing $n$. There is $c_q>0$ such that uniformly for integers $\ell^4\le k\le c_q L$,

$$
T_k\asymp_q \frac{N_q(n)}{(qD-1)^k},\qquad
N_q(n)= n L^{q-2}\left(\frac{\varphi(n)}n\right)^{q-1}. \tag{1}
$$

Moreover $T_{k+2}/T_k=(1+o_q(1))(qD-1)^{-2}$ if both orders are in range. The constants may depend on the fixed prime. There is no exceptional subset in this statement.

For example, on all large even targets not divisible by three, the order at which the positive term falls below $1/2$ is

$$
\frac{\log n+\log\log n+2\log(\varphi(n)/n)}{\log(3D-1)}+O(1)
$$

within this range, including restriction to even orders. This concerns the size of the positive term. A large number of representations can make the test negative earlier. At **any** even order in (1), a nonpositive test requires $R\gg_q N_q(n)/(qD-1)^k$. For $R=0$ the test is positive at every order.

We first give a separate elementary improvement valid at every target. A rational change of variable replaces the base $3D-1$ by $3D$ in a sufficient stopping rule using the same derivatives. We then prove the pointwise theorem.

## 1. Two explicit stopping rules

Let $B=2+\lfloor\log_2 n\rfloor$ and $P_o(t)$ be $P(t)$ with the summand at $p=2$ removed. Its powers come from odd $m=n-p$. We have

$$
P_o(3)\le 3n B^3 . \tag{2}
$$

To prove this, first sum $3^{\Omega(v)}$ over $v\le X$ coprime to six. Expand it as $\sum_{d\mid v}h(d)$ with multiplicative $h(r^i)=2\cdot3^{i-1}$ for primes $r$ and $i\ge1$. The sum over $v$ is bounded by $X\sum_{d\le X,(d,6)=1} h(d)/d$. Separate primes occurring once in $d$ from those occurring at least twice. Dropping coprimality between the two parts, the first contributes at most $(1+\log X)^2$ by comparison with the divisor function. The second contributes at most

$$
\prod_{r\ge5,\ r\ {\rm prime}}\left(1+\frac6{r(r-3)}\right)
\le\exp\left(\sum_{m\ge5}\frac6{m(m-3)}\right)
=e^{13/6}<9 .
$$

Write $m=3^a v$. Summation with $X=n/3^a$ cancels $3^a$, there are at most $B$ choices of $a$, and $1+\log n\le B$. Dividing by three gives (2).

For $a>1$ define the probability weights

$$
\rho_{k,a}(j)=
\binom{j-1}{k-1}(a-1)^k a^{-j}\quad(j\ge k),\qquad
\rho_{k,a}(j)=0\quad(j<k).
$$

The generating function is $((a-1)t/(a-t))^k$, giving total mass one. Since each weight is at most one, (2) yields

$$
T_k\le\frac{3nB^3}{(3D-1)^k}+\frac1{(D-1)^k} . \tag{3}
$$

Indeed use $a=3D$ on the odd part and $a=D$ on the single remaining term. Thus $(3D-1)^k\ge6nB^3$ suffices for $G_k<0\iff R>0$ at even $k\ge2$, since $D\ge32$.

**Changed variable.** Put $a=3D$ and

$$
W(u)=P_o\left(3\,\frac{1+au}{a+u}\right).
$$

Let $S_K$ be the value at $u=-1/a$ of the Taylor polynomial of $W$ through degree $K-1$ at zero, plus $[n=4]$. The bracket restores the contribution of $p=2$ to $R$. The new test is $1/2-S_K$. For **every** integer $K\ge1$ with

$$
(3D)^K\ge 7n B^3 ,
$$

it is negative exactly when $R>0$, and $R$ is the nearest integer to $S_K$.

Indeed the argument in $W$ maps the unit disk to the disk of radius three, takes zero to $1/D$, and takes $-1/a$ to zero. Thus $|W(u)|\le P_o(3)$ on the unit circle by nonnegativity. Cauchy's estimate gives

$$
|S_K-R|\le \frac{3n B^3 a^{-K}}{1-1/a}<1/2 .
$$

All coefficients used are rational and require only the derivatives of $P$ through order $K-1$ at $1/D$ and the known term for $p=2$. For instance one can substitute the truncated power series of $3(1+au)/(a+u)-1/D$ in the Taylor polynomial at $1/D$. This is an exact criterion, with no asserted advantage over directly counting prime pairs.

For comparison, from (1) with $q=3$, on $n=2^s$ the order needed for $T_k<1/2$ in the stated range exceeds this new sufficient order by

$$
(1+o(1))\frac{L}{3D\log^2(3D)} .
$$

This follows by subtracting the two logarithmic ratios, since the $O(\ell)$ changes to the numerators cost only $O(\ell/\log D)$ orders. The base $3D$ is sharp for the broader problem of estimating $f(0)$ from the same derivatives of an arbitrary analytic function bounded by one in $|t|<3$. Indeed the functions

$$
\pm\left(\frac{a(t/3)-1}{a-t/3}\right)^K
$$

have the same zero data through order $K-1$ and their values at zero differ by $2a^{-K}$. This comparison gives no optimality assertion for the arithmetic polynomials.

**Using the arithmetic of $n$.** There is a version at radius $q$ valid for any least omitted prime $q$, even when it varies. Remove all summands at primes dividing $n$, leaving $P_*(t)$. Their contribution to $R$ is $[n/2\text{ is prime}]$, since $p\mid n$ implies $p\mid n-p$. Put $a=qD$ and use the same Taylor prescription with

$$
W(u)=P_*\left(q\,\frac{1+au}{a+u}\right).
$$

Restore the new bracket instead of $[n=4]$. A sufficient integer stopping rule is

$$
a^K\ge 3E_q n B^q/q,\qquad
E_q=3^{\lceil(q-1)(1+1/2+\cdots+1/q)\rceil}.
$$

Indeed each remaining $m=n-p$ has only prime factors at least $q$. Split off the exact power of $q$ as in (2). For the other factors $v$, expand $q^{\Omega(v)}$ with divisor coefficients $(q-1)q^{i-1}$ at $r^i$. The primes occurring once in the divisor contribute at most $(1+\log n)^{q-1}$ to the reciprocal sum by comparison with the number of ordered factorizations into $q-1$ factors, allowing ones. The primes occurring at least twice contribute at most

$$
\exp\left(\sum_{m>q}\frac{q(q-1)}{m(m-q)}\right)
=\exp\left((q-1)\sum_{i=1}^q1/i\right)\le E_q .
$$

Consequently $P_*(q)\le E_q n B^q/q$, giving the stopping rule by Cauchy's estimate. For fixed $q$ the difference between the cutoff for $T_k<1/2$ in (1) and this sufficient order is asymptotic to $L/(qD\log^2(qD))$.

## 2. Isolating the smallest available prime

For the rest of the proof fix $q$ as in (1). Use the product

$$
V=\prod_{\substack{q<r\le n\\r\nmid n}}\left(1+\frac{q-1}{r-1}\right)
\asymp_q \left(L\frac{\varphi(n)}n\right)^{q-1},
$$

where $r$ in products is prime. The comparison follows by matching each factor to $(1-1/r)^{1-q}$ up to $1+O_q(r^{-2})$, then applying Mertens' product theorem. In particular $nV/L\asymp_q N_q(n)$.

For each $a\ge0$ let $\mathcal M_a$ consist of the positive integers $m$ for which

$$
p=n-q^a m\ \text{is prime},\quad p\le n-2,\quad p\nmid n,\quad q\nmid m .
$$

Then $(m,nq)=1$ and all prime factors of $m$ exceed $q$. Each eligible $p$ occurs exactly once, with $a$ the exact order of $q$ in $n-p$. We will prove that for some sufficiently small constant $\xi>0$, uniformly for $1\le a$ with $q^a\le n^\xi$,

$$
\sum_{m\in\mathcal M_a}q^{\Omega(m)}
\asymp_q \frac{n}{q^a L}V . \tag{4}
$$

The upper bound also holds at $a=0$.

### Lower bound and exceptional conductors

We use the following consequence of [Landau–Page, as stated in Exercise 54 of Tao's notes](https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/) and [Thorner and Zaman, Theorem 1.1](https://arxiv.org/pdf/2108.10878#page=1). For sufficiently small fixed $\xi>0$, among odd moduli $2\le M\le n^{3\xi}$ one can omit the multiples of at most one prime $r_*\ne q$ so that for every remaining modulus and every reduced class $b$,

$$
\left|\sum_{\substack{p\le n\\p\equiv b\bmod M}}\log p-\frac{n}{\varphi(M)}\right|
\le\frac{n}{10\varphi(M)}. \tag{5}
$$

Here and below $\xi$ may be decreased. To check this, take the conductor bound $n^{3\xi}$ in Landau–Page. For small enough $\xi$ there is at most one primitive real character with a real zero above $1-10/L$. If its conductor divides some odd modulus under consideration, take any prime factor $r_*$ of the conductor different from $q$. Such a factor exists for sufficiently large $n$. Indeed a real character of conductor a power of the fixed odd prime $q$ factors modulo $q$ since the reduction kernel has odd order. The finitely many fixed nonprincipal characters have $L(1,\chi)\ne0$ and cannot supply such a zero as $n$ increases. A zero of an induced character near one is also a zero of the primitive character by the Euler factors.

Apply Thorner and Zaman with $x=h=n$ and $\varepsilon=1/100$. A possible real zero $\beta$ in their exceptional region now has $\beta\le1-10/L$ and $\beta>1/2$. Their main-term multiplier differs from one by at most $n^{\beta-1}/\beta\le2e^{-10}$, or equals one in the absence of such a zero. The required main-term size exceeds $n^{32/37+1/100}$ for small $\xi$. Their relative error is $O(\exp(-c L/(\log M+L^{2/5}\ell^{1/5})))$, which is small enough for (5) by first choosing $\xi$ small and then $n$ large.

Let $h_q$ be multiplicative with $h_q(1)=1$ and $h_q(r^i)=(q-1)q^{i-1}$ for $i\ge1$. Thus $q^{\Omega(m)}=\sum_{d\mid m}h_q(d)$. For squarefree $d\le n^\xi$ supported on primes $r>q$ not dividing $n$ and different from $r_*$, use (5) at $M=q^a d$ and $qM$, both at most $n^{3\xi}$ for large $n$. Subtracting the latter class $n$ from the former leaves weighted mass at least

$$
(0.9-1.1/q)\,n/\varphi(M).
$$

The condition $a\ge1$ ensures $\varphi(qM)=q\varphi(M)$. Removing primes dividing $n$ costs at most $\log n$, and $q^a\mid n-p$ excludes $n-p=1$. Hence the number of $m\in\mathcal M_a$ divisible by $d$ is $\gg n/(q^a L\varphi(d))$.

The sum of $h_q(d)/\varphi(d)$ over these squarefree $d$ is $\gg_q V$. Indeed restrict first to allowed primes through $n^\delta$, for a sufficiently small fixed $\delta>0$. The unrestricted product on these primes is $\asymp_q V$ by Mertens' estimate, since omitting one prime costs a bounded factor. With the normalized product weights the expected $\log d$ is at most $\sum_{r\le n^\delta}(q-1)\log r/(r-1)\ll_q\delta L$ by the prime number theorem. For small enough $\delta$ at least half the weight lies on $d\le n^\xi$. Summing the preceding counts with weights $h_q(d)$ proves the lower bound of (4).

### Upper bound by truncated divisor sums

Set $Y=n/q^a$. If $e\le Y^{3/8}$ is supported on primes $r>q$ not dividing $n$, the number of $m\in\mathcal M_a$ divisible by $e$ is

$$
\ll_q Y/(L\varphi(e)). \tag{6}
$$

This follows from the [Brun–Titchmarsh inequality](https://math.dartmouth.edu/~carlp/aks240817.pdf#page=36) for the reduced class $n$ modulo $q^a e\le n^{1/2}$, or the prime number theorem for modulus one.

Write $m_j$ for the part of $m$ supported on primes up to $Y^{1/j}$, including their full powers. For $m_8\le Y^{1/4}$, at most eight prime factors with multiplicity remain outside $m_8$, so

$$
q^{\Omega(m)}\le q^8\sum_{e\mid m_8} h_q(e).
$$

Using (6) gives a total $\ll_q YV/L$. Indeed for the allowed primes $r$ the first term $h_q(r)/\varphi(r)$ is $(q-1)/(r-1)$ and all higher terms together are $O_q(1/r^2)$ by a geometric series.

Next consider $j\ge8$ with $m_j>Y^{1/4}$ but $m_{j+1}\le Y^{1/4}$. Starting at $m_{j+1}$, multiply by factors of $m_j/m_{j+1}$ one at a time until the product $d$ exceeds $Y^{1/4}$. Then $d\le Y^{3/8}$ and at most $j+1$ factors remain in $m/d$. Under the probability weights $h_q(e)/q^{\Omega(d)}$ on divisors $e\mid d$, the full exponent of each prime dividing $d$ is retained with probability $1-1/q$. Hence the mean of $\log e$ is at least $(1-1/q)\log d$. Since $\log e\le\log d$, at least $1-2/q$ of the weight lies on $e\ge\sqrt d$. Therefore the total for this $j$ is by (6) at most

$$
\ll_q q^{j+1}\frac Y L
\sum_{\substack{e>Y^{1/8}\\r\mid e\Rightarrow r\le Y^{1/j}}}
\frac{h_q(e)}{\varphi(e)}, \tag{7}
$$

with only allowed prime factors throughout.

Choose $A>8\log(2q)$, and then $\sigma_0\in(0,1/4)$ so small that $q/(q+1)^{1-\sigma_0}<1$. For $j\le J=\lfloor\sigma_0\log Y/A\rfloor$ put $\sigma=Aj/\log Y$. Multiply each term of the sum in (7) by $(e/Y^{1/8})^\sigma\ge1$. Its upper bound becomes

$$
e^{-Aj/8}\prod_{r\le Y^{1/j}}
\left(1+\sum_{i\ge1}\frac{h_q(r^i)r^{i\sigma}}{\varphi(r^i)}\right)
\ll_q e^{-Aj/8} V .
$$

The terms with $i\ge2$ sum over all primes to $O_q(1)$ by the choice of $\sigma_0$. The additional first-order terms cost a bounded factor since $r^\sigma-1\le e^A\sigma\log r$ and $\sigma\sum_{r\le Y^{1/j}}\log r/r\ll A$. Thus (7) sums to $O_q(YV/L)$ through $J$.

The leftover case $m_{J+1}>Y^{1/4}$ involves a part supported on primes at most the fixed number $U=\exp(A/\sigma_0)$. Summing over all integers with allowed factors, write $m=dv$ with $d=m_{J+1}$. For $v\le Y/d$ the divisor expansion gives $\sum_v q^{\Omega(v)}\ll_q(Y/d)V$. The remaining sum over $d>Y^{1/4}$ of $q^{\Omega(d)}/d$ is

$$
\le Y^{-\sigma_0/4}\prod_{q<r\le U}(1-q/r^{1-\sigma_0})^{-1}
\ll_q Y^{-\sigma_0/4}.
$$

This contribution is $o(YV/L)$, proving (4).

## 3. Averaging the exact orders of divisibility

Let $b=qD-1$ and abbreviate $\rho_k=\rho_{k,qD}$. For $p$ counted by $\mathcal M_a$ the contribution to $b^kT_k$ is

$$
q^{a-1}q^{\Omega(m)}\rho_k(a+\Omega(m)-1).
$$

The omitted primes $p\mid n$ cost at most

$$
O\left(L\left(\frac{qD-1}{D-1}\right)^k\right)=o(nV/L)
$$

by the bound $\rho_{k,D}\le1$, provided $c_q$ is small enough that $c_q\log(2q)<1/2$.

We next remove all residual values $\Omega(m)>H=\lceil C_q\ell\rceil$, with $C_q$ a sufficiently large constant. For $\tau=q+1/2$ we have

$$
\sum_{\substack{m\le Y\\r\mid m\Rightarrow r>q}}\tau^{\Omega(m)}
\ll_q Y L^{\tau-1}\qquad (1\le Y\le n).
$$

This follows by the same divisor expansion, now with $h_\tau(r^i)=(\tau-1)\tau^{i-1}$, and Mertens' estimate. The higher terms converge because $\tau<q+1$. Multiplying by $(q/\tau)^H$ bounds the removed weight by $O_q(Y L^{-5})$ at each $a$ even without the primality condition. After multiplication by $q^{a-1}$ and summation over $O_q(L)$ possible $a$ this is $o(nV/L)$. In particular the remaining sums

$$
W_a=q^{a-1}\sum_{\substack{m\in\mathcal M_a\\\Omega(m)\le H}} q^{\Omega(m)}
$$

still satisfy $W_a\asymp_q nV/L$ for $1\le a\le A_0=\lfloor\xi L/\log q\rfloor$ by (4). We have the upper bound at zero as well.

Decrease $c_q$ so $k\le A_0/4$ for large $n$, also allowing $k+2$ when comparing adjacent orders. For $j\ge A_0$ the estimate $\rho_k(j)\le 2^j(qD)^{k-j}$ gives exponential decay in $j$ for large $n$. Thus $a>A_0$ costs $o(nV/L)$ even using the crude bound $W_a\ll_q nL^{\tau-1}$. We have used only $j\ge a-1$ here.

To replace the shifted probabilities by $\rho_k(a)$, note that $\rho_k$ is unimodal by the successive ratio $j/((j-k+1)qD)$. Also

$$
\sup_j\rho_k(j)\ll_q\sqrt{D/k}.
$$

Indeed the modulus of its generating function on $e^{it}$ is

$$
\left(1+\frac{2qD(1-\cos t)}{(qD-1)^2}\right)^{-k/2}
\le \exp(-c'_q k t^2/D)\qquad (|t|\le\pi).
$$

Integrating gives the bound for each coefficient. On the integers the sum of absolute consecutive differences is twice the maximum. Hence

$$
\sum_{a\in\mathbb Z}\max_{|u|\le H+1,\ u\in\mathbb Z}
|\rho_k(a+u)-\rho_k(a)|
\ll_q (H+1)\sqrt{D/k}=o_q(1),
$$

by telescoping inside each interval. Here $D=O(\ell)$ and $k\ge\ell^4$. We conclude

$$
b^k T_k=\sum_{a=0}^{A_0} W_a\rho_k(a)+o_q(nV/L). \tag{8}
$$

The probability in $[1,A_0]$ is $1-o(1)$, so (8) proves (1).

Finally $\rho_{k+2}$ is the convolution of $\rho_k$ with $\rho_{2,qD}$. The latter has mean $2qD/(qD-1)$ by differentiating its generating function. Telescoping again gives $\sum_j|\rho_{k+2}(j)-\rho_k(j)|\ll_q\sqrt{D/k}$. The same $W_a$ occur in (8) at both orders. Their upper bound and (1) prove the stated ratio. In particular the tail decreases strictly along the even orders in this range for large $n$.

At the low end of the range (1) tends to infinity, and at the high end it tends to zero. Thus the first even order in this range at which $T_k<1/2$ lies within $O_q(1)$ of $\log N_q(n)/\log(qD-1)$. None of these estimates determines whether the unknown constant term $R$ vanishes. The individual Goldbach problem and a proof of the required negative sign remain open here.

## 4. A uniform upper bound

For some fixed $c>0$, uniformly in all sufficiently large even $n$ and $\ell^4\le k\le c\log n$,
$$
T_k\ll \frac{n\log n}{(3D-1)^k}.
$$
For $3\nmid n$ this is (1). For $3\mid n$ discard $p=2,3$ at cost at most $2/(D-1)^k$. The remaining $n-p$ have no factor two or three, so the divisor expansion above at radius four bounds the moment by $O(n(1+\log n)^3)$, since the prime factors are all strictly larger than four. Apply the probability bound with $a=4D$. This contributes $O(n(1+\log n)^3/(4D-1)^k)$, negligible since $k\ge\ell^4$. Decreasing $c$ makes the discarded terms negligible too. Along powers of two the scale is sharp up to absolute constants by (1).
