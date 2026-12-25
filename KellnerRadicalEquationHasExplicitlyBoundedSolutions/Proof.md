# Denominators of Bernoulli polynomials and the equation $a(n-1)=\mathrm{rad}(n+1)$

## 0. Notation and statement

For $N\ge1$ let $D_N$ be the least common multiple of the denominators of the coefficients of $B_N(x)-B_N$, where $B_N(x)$ is the Bernoulli polynomial and $B_N=B_N(0)$. OEIS A195441 is $a(n)=D_{n+1}$, so $a(n-1)=D_n$. Let $s_p(N)$ be the sum of the base-$p$ digits of $N$ and $\mathrm{rad}(m)$ the product of the primes dividing $m$. (The sign convention for $B_1$ does not affect denominators.)

B. C. Kellner conjectured (OEIS A195441) that for $n\ge1$,
$$a(n-1)=\mathrm{rad}(n+1)\iff n\in\{3,5,8,9,11,27,29,35,59\}.$$

We prove that every solution satisfies $n+1<3\,594\,641^2$, that the nine listed values are solutions, and the analogous statements for Bernoulli polynomials whose derivative has integral coefficients.

## 1. The denominators

**Lemma 1.1 (Kellner–Sondow).** For $N\ge1$,
$$D_N=\prod_{p\ \text{prime},\ s_p(N)\ge p}p.$$
In particular $D_N$ is squarefree.

*Proof.* We have $B_N(x)-B_N=\sum_{k=1}^{N}\binom Nk B_{N-k}x^k$, so the coefficients are $c_j=\binom NjB_j$ for $0\le j\le N-1$, with $c_0=1$.

By the von Staudt–Clausen theorem, for even $j\ge2$ the number $B_j+\sum_{(p-1)\mid j}1/p$ is an integer; moreover $B_1=\pm\frac12$ and $B_j=0$ for odd $j\ge3$. Hence for every prime $p$ and $j\ge1$: either $B_j=0$ or $v_p(B_j)\ge-1$, and $v_p(B_j)=-1$ exactly when $(p-1)\mid j$ and ($j$ is even or $j=1$). So $v_p(c_j)\ge-1$, $D_N$ is squarefree, and $p\mid D_N$ if and only if there is $j\in[1,N-1]$ with $v_p(B_j)=-1$ and $p\nmid\binom Nj$.

By Lucas' theorem, $p\nmid\binom Nj$ if and only if each base-$p$ digit of $j$ is at most the corresponding digit of $N$ (write $j\preceq N$); then there are no carries in $j+(N-j)$, so $s_p(N)=s_p(j)+s_p(N-j)$. Recall $s_p(j)\equiv j\pmod{p-1}$, and for odd $p$ also $s_p(j)\equiv j\pmod2$.

($\Leftarrow$) Let $s_p(N)\ge p$. Lowering digits of $N$ we find $j\preceq N$ with $s_p(j)=p-1$. Then $1\le j<N$ and $(p-1)\mid j$. If $p$ is odd, $j\equiv p-1\equiv0\pmod 2$; if $p=2$, $j$ is a power of $2$, so $j=1$ or $j$ is even. Hence $v_p(c_j)=-1$ and $p\mid D_N$.

($\Rightarrow$) Let $p\mid D_N$ and take $j$ as above, so $1\le j\le N-1$, $(p-1)\mid j$, $j\preceq N$. Then $s_p(j)\equiv0\pmod{p-1}$ and $s_p(j)\ge1$, so $s_p(j)\ge p-1$; and $s_p(N-j)\ge1$. So $s_p(N)\ge p$. ∎

This formula is due to Kellner and Sondow [KS]; we include the proof for completeness.

## 2. Reduction to a digit condition

**Lemma 2.1.** Let $n\ge1$ and $m=n+1$.
1. If $p\nmid m$, then $s_p(n)=s_p(m)-1$.
2. If $p\mid m$, then $p\mid D_n$ if and only if $m\ne p$.
3. Consequently $a(n-1)=\mathrm{rad}(n+1)$ if and only if $m$ is composite and $s_p(m)\le p$ for every prime $p\nmid m$.

*Proof.* (1) The last digit of $m$ in base $p$ is nonzero, so subtracting $1$ causes no borrow.

(2) Write $m=p^vw$, $v\ge1$, $p\nmid w$. Then $n=(w-1)p^v+(p^v-1)$, so $s_p(n)=s_p(w-1)+v(p-1)=s_p(w)-1+v(p-1)$. If $m=p$, then $s_p(n)=p-1<p$. If $v\ge2$, $s_p(n)\ge2p-2\ge p$. If $v=1$ and $w\ge2$, then $w$ is not a power of $p$, so $s_p(w)\ge2$ and $s_p(n)\ge p$. Now use Lemma 1.1.

(3) If $m$ is prime, $m\nmid D_n$ by (2), so $D_n\ne\mathrm{rad}(m)=m$. If $m$ is composite, every prime $p\mid m$ divides $D_n$ by (2), so $\mathrm{rad}(m)\mid D_n$; as $D_n$ is squarefree, equality holds if and only if no prime $p\nmid m$ has $s_p(n)\ge p$, i.e. by (1) no prime $p\nmid m$ has $s_p(m)\ge p+1$. ∎

Let
$$\mathcal E=\{m\ge1:\ s_p(m)\le p\ \text{for every prime }p\nmid m\}.$$
A prime $p\nmid m$ with $s_p(m)\ge p+1$ is a *witness* for $m$; so $m\in\mathcal E$ iff $m$ has no witness. By Lemma 2.1 the solutions are exactly the $n=m-1$ with $m\in\mathcal E$ composite.

## 3. The lap lemma

**Lemma 3.1.** Let $m\ge4$ and $s=\sqrt m$. For an integer $p>s$ put $q=\lfloor m/p\rfloor$ and $b=m-qp$. Call $p$ *good* if $p\mid m$ or $s_p(m)\le p$.
1. $q\le p-1$, so $m$ has the two base-$p$ digits $q,b$ and $s_p(m)=q+b$.
2. $p$ is good if and only if $b\le p-q$.
3. Put $\ell(p)=p+\lfloor m/p\rfloor$. If $s<p<p'$ are good integers with $\ell(p)=\ell(p')$, then $p'=p+1$.
4. For every real $P>s$, the number of good primes in $(s,P]$ is less than $(P-s)^2/P+2$.

*Proof.* (1) $q\le m/p<p$ because $p^2>m$.

(2) If $b=0$ both sides hold. If $b\ge1$, then $p\nmid m$ and $p$ is good iff $q+b\le p$.

(3) Let $k=p'-p\ge1$. From $\ell(p)=\ell(p')$, $q':=\lfloor m/p'\rfloor=q-k$, and $b':=m-q'p'=m-(q-k)(p+k)=b+k(p-q)+k^2$. Goodness of $p'$ gives $b'\le p'-q'=(p-q)+2k$, hence
$$b+(k-1)(p-q)+k(k-2)\le0.$$
If $k\ge2$, the left side is at least $k-1\ge1$, because $p-q\ge1$, $b\ge0$ and $k(k-2)\ge0$. So $k=1$.

(4) The function $f(x)=x+m/x$ is strictly increasing on $(s,\infty)$ and $\ell(p)=\lfloor f(p)\rfloor$, so $\ell$ is non-decreasing on the integers in $(s,P]$. By (3), two good integers in $(s,P]$ with the same value of $\ell$ are consecutive integers, both $>s\ge2$; they cannot both be prime. So the number of good primes is at most the number of distinct values of $\ell$ on the integers of $(s,P]$. If $p_1$ is the least and $p_2$ the largest such integer, this number is at most $\ell(p_2)-\ell(p_1)+1$. Here $\ell(p_2)\le f(p_2)\le f(P)$, and $\ell(p_1)>f(p_1)-1\ge2s-1$ because $f(x)\ge2\sqrt m$. Hence the number is less than $f(P)-2s+2=(P-s)^2/P+2$. ∎

**Corollary 3.2.** Let $m\ge4$, $s=\sqrt m$, and suppose a real $P>s$ satisfies $\pi(P)-\pi(s)\ge(P-s)^2/P+2$. Then $m$ has a witness in $(s,P]$, so $m\notin\mathcal E$.

*Proof.* There are more primes in $(s,P]$ than good primes, so some prime $p\in(s,P]$ is not good: $p\nmid m$ and $s_p(m)\ge p+1$. ∎

## 4. Large $m$

We use Dusart's explicit estimate [Du1; Du2]:
$$|\theta(x)-x|<\frac{0.2\,x}{\log^2x}\qquad(x\ge3\,594\,641),$$
where $\theta(x)=\sum_{p\le x}\log p$.

**Lemma 4.1.** Let $s\ge x_0:=3\,594\,641$, $L=\log s$ and $P=s+s/(2L)$. Then $\pi(P)-\pi(s)>(P-s)^2/P+2$.

*Proof.* Put $h=s/(2L)$, so $P=s+h$. We have $L\ge\log x_0>15.0949$ (since $\log 3.594641>1.2794$ and $6\log10>13.8155$). As $\log P\ge\log s=L$,
$$\theta(P)-\theta(s)>h-\frac{0.2(P+s)}{L^2}=h-\frac{0.2(2s+h)}{L^2}=h\Bigl(1-\frac{0.8}L-\frac{0.2}{L^2}\Bigr)\ge0.9461\,h,$$
using $s=2Lh$, $0.8/L<0.0530$ and $0.2/L^2<0.0009$. Each prime in $(s,P]$ contributes at most $\log P=L+\log(1+\frac1{2L})\le L+\frac1{2L}\le1.0022\,L$ to $\theta(P)-\theta(s)$, because $\frac1{2L^2}<0.0022$. Hence
$$\pi(P)-\pi(s)>\frac{0.9461}{1.0022}\cdot\frac s{2L^2}>0.4720\,\frac s{L^2}.$$
On the other hand $(P-s)^2/P+2=h^2/(s+h)+2<h^2/s+2=\frac s{4L^2}+2$. The difference is therefore at least $0.222\,s/L^2-2$. The function $s/\log^2s$ is increasing for $s>e^2$, and at $s=x_0$ it exceeds $3\,594\,641/15.1^2>15\,000$; so the difference is positive. ∎

**Theorem 4.2.** Every $m\ge3\,594\,641^2$ has a witness $p>\sqrt m$. Hence $\mathcal E\subseteq[1,3\,594\,641^2)$, and every solution $n$ of $a(n-1)=\mathrm{rad}(n+1)$ satisfies $n+1<3\,594\,641^2$.

*Proof.* Apply Corollary 3.2 with $P$ from Lemma 4.1 (where $s=\sqrt m\ge3\,594\,641$). The last statement follows from Lemma 2.1. ∎

## 5. The known solutions

**Proposition 5.1.** The numbers $m=4,6,9,10,12,28,30,36,60$ lie in $\mathcal E$. Hence $n=m-1\in\{3,5,8,9,11,27,29,35,59\}$ are solutions of $a(n-1)=\mathrm{rad}(n+1)$.

*Proof.* For a prime $p>m$, $s_p(m)=m<p$. So only primes $p<m$ with $p\nmid m$ need checking. We list $m$ in base $p$ (digits separated by commas) and $s_p(m)$:

- $m=4$: $p=3$: $1,1$; sum $2\le3$.
- $m=6$: $p=5$: $1,1$; $2$.
- $m=9$: $p=2$: $1,0,0,1$; $2\le2$. $p=5$: $1,4$; $5\le5$. $p=7$: $1,2$; $3$.
- $m=10$: $p=3$: $1,0,1$; $2$. $p=7$: $1,3$; $4$.
- $m=12$: $p=5$: $2,2$; $4$. $p=7$: $1,5$; $6$. $p=11$: $1,1$; $2$.
- $m=28$: $p=3$: $1,0,0,1$; $2$. $p=5$: $1,0,3$; $4$. $p=11$: $2,6$; $8$. $p=13$: $2,2$; $4$. $p=17$: $1,11$; $12$. $p=19$: $1,9$; $10$. $p=23$: $1,5$; $6$.
- $m=30$: $p=7$: $4,2$; $6$. $p=11$: $2,8$; $10$. $p=13$: $2,4$; $6$. $p=17$: $1,13$; $14$. $p=19$: $1,11$; $12$. $p=23$: $1,7$; $8$. $p=29$: $1,1$; $2$.
- $m=36$: $p=5$: $1,2,1$; $4$. $p=7$: $5,1$; $6$. $p=11$: $3,3$; $6$. $p=13$: $2,10$; $12$. $p=17$: $2,2$; $4$. $p=19$: $1,17$; $18$. $p=23$: $1,13$; $14$. $p=29$: $1,7$; $8$. $p=31$: $1,5$; $6$.
- $m=60$: $p=7$: $1,1,4$; $6$. $p=11$: $5,5$; $10$. $p=13$: $4,8$; $12$. $p=17$: $3,9$; $12$. $p=19$: $3,3$; $6$. $p=23$: $2,14$; $16$. $p=29$: $2,2$; $4$. $p=31$: $1,29$; $30$. $p=37$: $1,23$; $24$. $p=41$: $1,19$; $20$. $p=43$: $1,17$; $18$. $p=47$: $1,13$; $14$. $p=53$: $1,7$; $8$. $p=59$: $1,1$; $2$.

In every case $s_p(m)\le p$. All nine $m$ are composite, so Lemma 2.1 applies. ∎

## 6. Bernoulli polynomials with integral derivative

**Corollary 6.1.** If $B_n'(x)=nB_{n-1}(x)$ has integral coefficients, then $n\in\mathcal E$; in particular $n<3\,594\,641^2$. Conversely, $B_n'$ has integral coefficients for $n=1,2,4,6,10,12,28,30,36,60$.

*Proof.* The constant term of $nB_{n-1}(x)$ is $nB_{n-1}$, and the other coefficients are $n$ times the coefficients of $B_{n-1}(x)-B_{n-1}$. For $n\ge2$, all of the latter have squarefree denominators dividing $D_{n-1}$, with least common multiple $D_{n-1}$; so the non-constant coefficients are integral iff $D_{n-1}\mid n$. By Lemma 1.1, $D_{n-1}\mid n$ iff every prime $p$ with $s_p(n-1)\ge p$ divides $n$, i.e. (Lemma 2.1(1)) iff no prime $p\nmid n$ has $s_p(n)\ge p+1$, i.e. iff $n\in\mathcal E$. The bound is Theorem 4.2.

For the converse: $B_1'=1$. For the even $n$ listed, $n\ge2$: $n\in\mathcal E$ (for $n=2$ trivially, as $s_p(2)=2\le p$ for every odd $p$; the rest by Proposition 5.1), so the non-constant coefficients are integral; and the constant term $nB_{n-1}$ is $2B_1=\pm1$ for $n=2$ and $0$ for $n\ge4$ since $n-1\ge3$ is odd. ∎

For odd $n\ge3$ the constant term $nB_{n-1}$ is not an integer, because the denominator of $B_{n-1}$ is even by von Staudt–Clausen; so only even $n$ (and $n=1$) can occur.

## References

- [Du1] P. Dusart, Inégalités explicites pour $\psi(X)$, $\theta(X)$, $\pi(X)$ et les nombres premiers, C. R. Math. Rep. Acad. Sci. Canada 21 (1999), 53–59.
- [Du2] P. Dusart, Estimates of some functions over primes without R. H., arXiv:1002.0442.
- [KS] B. C. Kellner and J. Sondow, Power-sum denominators, Amer. Math. Monthly 124 (2017), 695–709.
