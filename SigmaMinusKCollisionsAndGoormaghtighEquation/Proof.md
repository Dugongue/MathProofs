# Collisions of $\sigma_k(n)/n^k$: structural results

Throughout $k\ge2$ is an integer, $\sigma_k(n)=\sum_{d\mid n}d^k$, and
$$r(n)=r_k(n)=\frac{\sigma_k(n)}{n^k}=\sum_{d\mid n}d^{-k}.$$
The function $r$ is multiplicative, and for a prime power
$$f(p,e):=r(p^e)=1+p^{-k}+\dots+p^{-ek}=\frac{1-p^{-k(e+1)}}{1-p^{-k}}.$$
Write $D(n)$ for the denominator of $r(n)$ in lowest terms. A *collision* is a pair $m\neq n$ with $r(m)=r(n)$, and $n$ is *$k$-solitary* if it belongs to no collision.

**Conjecture (Z.-W. Sun, OEIS A001157).** For every $k\ge2$ the fractional parts of $\sigma_k(n)/n^k$, $n\ge1$, are pairwise distinct.

## 1. Reformulation and basic lemmas

**Lemma 1.1.** $1\le r(n)<\zeta(k)\le\zeta(2)<2$, and $r(n)=1$ only for $n=1$.

*Proof.* $r(n)\le\sum_{d=1}^{n}d^{-k}<\zeta(k)$, and $\zeta(2)=\pi^2/6<2$ since $\pi^2<10$. The sum equals $1$ only if $1$ is the only divisor. ∎

Hence the fractional part of $\sigma_k(n)/n^k$ is $r(n)-1$, and **Sun's conjecture says exactly that $r_k$ is injective on the positive integers for every $k\ge2$.** (For $k=1$ this fails: $r_1(6)=r_1(28)=2$.)

**Lemma 1.2.** If $m\mid n$ and $m\neq n$ then $r(m)<r(n)$.

*Proof.* The divisors of $m$ are a proper subset of those of $n$. ∎

**Lemma 1.3 (unitary cancellation).** If $u$ is a unitary divisor of both $m$ and $n$ (that is, $u\mid m$, $\gcd(u,m/u)=1$, and likewise for $n$), then $r(m)=r(n)\iff r(m/u)=r(n/u)$.

*Proof.* $r(m)=r(u)r(m/u)$ and $r(n)=r(u)r(n/u)$ by multiplicativity, and $r(u)>0$. ∎

Call a pair $(m,n)$ *reduced* if there is no prime $p$ with $v_p(m)=v_p(n)\ge1$. Dividing $m$ and $n$ by $u=\prod_{p:\,v_p(m)=v_p(n)\ge1}p^{v_p(m)}$, a unitary divisor of both, turns any collision into a reduced collision with the same ratio $m/n$ (Lemma 1.3).

**Lemma 1.4.** If $r(m)=r(n)$, then $D(m)=D(n)$ divides $g^k$, where $g=\gcd(m,n)$. Consequently $(m/g)^k\mid\sigma_k(m)$ and $(n/g)^k\mid\sigma_k(n)$.

*Proof.* $D(m)\mid m^k$ and $D(n)\mid n^k$, and equal rationals have equal reduced denominators, so $D:=D(m)=D(n)$ divides $\gcd(m^k,n^k)=g^k$. Since $D=m^k/\gcd(m^k,\sigma_k(m))$, we get $\gcd(m^k,\sigma_k(m))=m^k/D$, a multiple of $m^k/g^k$. ∎

## 2. Pairs with unitary gcd

**Theorem 2.1.** Let $m\neq n$ be such that $\gcd(m,n)$ is a unitary divisor of both $m$ and $n$ (every common prime occurs to the same power in both). Then $r_k(m)\neq r_k(n)$ for every $k\ge2$. In particular there are no collisions with $\gcd(m,n)=1$, and none with $m$ and $n$ both squarefree.

*Proof.* Let $u=\gcd(m,n)$ and suppose $r(m)=r(n)$. By Lemma 1.3, $r(m/u)=r(n/u)$. If a prime divided both $m/u$ and $n/u$, it would divide $u$, contradicting $\gcd(u,m/u)=1$; so $\gcd(m/u,n/u)=1$. By Lemma 1.4 the common value $r(m/u)$ has denominator $1$, so it is an integer in $[1,2)$ by Lemma 1.1. Hence $r(m/u)=r(n/u)=1$, so $m/u=n/u=1$ and $m=n$, a contradiction. For squarefree $m,n$ every divisor is unitary. ∎

For $k=1$ the argument fails because $r_1$ takes integer values $\ge2$.

**Corollary 2.2 (structure of a reduced collision).** Let $(m,n)$ be a reduced collision and $C=\{p:\ p\mid m,\ p\mid n\}$. Then:
1. $C\neq\emptyset$, and $v_p(m)\neq v_p(n)$ for every $p\in C$;
2. $D(m)$ divides $\prod_{p\in C}p^{k\min(v_p(m),v_p(n))}$;
3. if $p\mid m$ and $p\nmid n$, then $p^{k\,v_p(m)}\mid\sigma_k(m)$; symmetrically for $n$;
4. for every prime $p$, $k\bigl(v_p(m)-v_p(n)\bigr)=v_p(\sigma_k(m))-v_p(\sigma_k(n))$.

*Proof.* (1) If $C=\emptyset$ then $\gcd(m,n)=1$, excluded by Theorem 2.1; the second claim is reducedness. (2) Lemma 1.4, since $\gcd(m,n)=\prod_{p\in C}p^{\min(v_p(m),v_p(n))}$. (3) Then $p\nmid D(m)$ by (2), so the $p$-adic valuation of $\sigma_k(m)/m^k$ is $\ge0$. (4) Take $v_p$ of $\sigma_k(m)n^k=\sigma_k(n)m^k$. ∎

## 3. A solitude criterion

**Theorem 3.1.** If $r(m)=r(n)$ with $m\neq n$, then $b:=n/\gcd(m,n)>1$ and $p^{k\,v_p(b)}\mid\sigma_k(n)$ for every prime $p\mid b$. Consequently, if $n>1$ and $p^k\nmid\sigma_k(n)$ for every prime $p\mid n$, then $n$ is $k$-solitary.

*Proof.* If $b=1$ then $n\mid m$ and $n\ne m$, so $r(n)<r(m)$ by Lemma 1.2. Hence $b>1$, and $b^k\mid\sigma_k(n)$ by Lemma 1.4. For the last statement, a partner $m$ would give a prime $p\mid b\mid n$ with $p^k\mid\sigma_k(n)$. ∎

**Corollary 3.2.** Every $n$ with $\gcd(n,\sigma_k(n))=1$ is $k$-solitary. In particular every prime power is $k$-solitary, since $\sigma_k(p^e)\equiv1\pmod p$.

Corollary 3.2 is the analogue for $k\ge2$ of Greening's classical criterion for $k=1$ [Gr]; criteria of this type for generalised abundancy indices also appear in [De1]. The hypothesis of Theorem 3.1 is implied by $\gcd(n,\sigma_k(n))=1$, so Theorem 3.1 is the stronger statement.

## 4. Small primes and parity

For a prime $p$ put
$$R_k(p)=\prod_{q>p\ \text{prime}}(1-q^{-k})^{-1}-1=\sum_{\substack{j>1\\ \text{all prime factors of } j\text{ exceed }p}}j^{-k}.$$

**Lemma 4.1.** $p^kR_k(p)$ is non-increasing in $k$. Moreover $R_k(2)<2^{-k}$ and $R_k(3)<3^{-k}$ for all $k\ge2$, and $R_k(5)<5^{-k}$, $R_k(7)<7^{-k}$ for all $k\ge3$.

*Proof.* $p^kR_k(p)=\sum_j(p/j)^k$ with every $j>p$, so each term decreases in $k$; it suffices to treat the least $k$ in each case.

- $k=2$, $p=2$: $4R_2(2)=4\bigl(\tfrac{\pi^2}{8}-1\bigr)=\tfrac{\pi^2}{2}-4<1$, since $\pi^2<10$.
- $k=2$, $p=3$: $\prod_{q>3}(1-q^{-2})^{-1}=\zeta(2)\cdot\tfrac34\cdot\tfrac89=\tfrac{\pi^2}{9}$, so $9R_2(3)=\pi^2-9<1$.

For odd $j\ge j_0+2$ we have $j^{-3}\le\frac12\int_{j-2}^{j}x^{-3}\,dx$, hence $\sum_{j\ge j_0+2,\ j\text{ odd}}j^{-3}\le\frac12\int_{j_0}^\infty x^{-3}dx=\frac1{4j_0^2}$.

- $k=3$, $p=5$: the relevant $j$ are odd and $\ge7$, so
$125R_3(5)\le\frac{125}{343}+125\cdot\frac1{4\cdot81}<0.3645+0.3859<1$.
- $k=3$, $p=7$: the relevant $j$ are odd and $\ge11$, so
$343R_3(7)\le\frac{343}{1331}+\frac{343}{2197}+343\cdot\frac1{4\cdot225}<0.2578+0.1562+0.3812<1$. ∎

**Theorem 4.2.** Let $r_k(m)=r_k(n)$ and let $p$ be a prime with $R_k(p)<p^{-k}$ such that $v_q(m)=v_q(n)$ for every prime $q<p$. Then $p\mid m\iff p\mid n$. In particular, for every $k\ge2$:
1. $m$ and $n$ have the same parity;
2. if $v_2(m)=v_2(n)$, then $3\mid m\iff3\mid n$;

and for $k\ge3$ also:

3. if $v_q(m)=v_q(n)$ for $q=2,3$, then $5\mid m\iff5\mid n$;
4. if $v_q(m)=v_q(n)$ for $q=2,3,5$, then $7\mid m\iff7\mid n$.

*Proof.* The number $u=\prod_{q<p}q^{v_q(m)}$ is a unitary divisor of both $m$ and $n$; by Lemma 1.3, $r(m')=r(n')$ with $m'=m/u$, $n'=n/u$, all of whose prime factors are $\ge p$. Suppose $p\mid m'$ and $p\nmid n'$. Then $r(m')\ge1+p^{-k}$, since $1$ and $p$ divide $m'$, while all prime factors of $n'$ exceed $p$, so $r(n')\le\prod_{q\mid n'}(1-q^{-k})^{-1}<1+R_k(p)<1+p^{-k}$, a contradiction. Items 1–4 follow from Lemma 4.1. ∎

For $k=2$, item 1 is equivalent to the gap in the range of $\sigma_{-2}$ found by Defant [De2]: odd $n$ have $r_2(n)<\pi^2/8$, even $n$ have $r_2(n)\ge5/4$.

## 5. Valuations at special primes

**Lemma 5.1.** Let $k$ be even and $q$ an odd prime, $e\ge0$.
1. $v_2(\sigma_k(q^e))=v_2(e+1)$.
2. If $\ell\ne q$ is an odd prime with $(\ell-1)\mid k$, then $v_\ell(\sigma_k(q^e))=v_\ell(e+1)$.

*Proof.* Put $y=q^k$, so $\sigma_k(q^e)=(y^{e+1}-1)/(y-1)$. (2) $y\equiv1\pmod\ell$ by Fermat, and the lifting-the-exponent lemma gives $v_\ell(y^{e+1}-1)=v_\ell(y-1)+v_\ell(e+1)$. (1) Since $k$ is even, $y\equiv1\pmod 8$, so $\sigma_k(q^e)\equiv e+1\pmod 8$, which settles odd $e+1$. If $e+1$ is even, the lifting-the-exponent lemma at $2$ gives $v_2(y^{e+1}-1)=v_2(y-1)+v_2(y+1)+v_2(e+1)-1$, and $v_2(y+1)=1$. ∎

Combined with Corollary 2.2(4), this gives linear constraints on the exponents of a reduced collision when $k$ is even. It also shows that the hypothesis of Theorem 3.1 fails at $p=2$ for every even $n$ (with $k$ even) having at least $k$ odd prime factors to the first power, since each contributes $v_2(2)=1$ to $v_2(\sigma_k(n))$.

## 6. Two primes and a generalised Goormaghtigh equation

**Proposition 6.1.** Let $p\neq q$ be primes, $\alpha,\beta,E,E'\ge1$, and
$$m=p^{\alpha-1+E}q^{\beta-1},\qquad n=p^{\alpha-1}q^{\beta-1+E'}.$$
Put $x=p^k$, $y=q^k$, $X=x^E$, $Y=y^{E'}$. Then
$$r(m)=r(n)\iff(x^\alpha-1)X(Y-1)=(y^\beta-1)Y(X-1)\iff\frac{x^{\alpha+E}-1}{x^E-1}=\frac{y^{\beta+E'}-1}{y^{E'}-1}.\tag{★}$$
Every reduced collision with $\operatorname{supp}(mn)=\{p,q\}$ has this shape after naming the primes suitably. Any solution of (★) satisfies $X\mid y^\beta-1$ and $Y\mid x^\alpha-1$; in particular $x^\alpha\equiv1\pmod{q^k}$ and $y^\beta\equiv1\pmod{p^k}$. Further $\frac{x^\alpha-1}{y^\beta-1}=\frac{1-X^{-1}}{1-Y^{-1}}\in(\tfrac34,\tfrac43)$, and with $G=\gcd(X-1,Y-1)$ there is an integer $t\ge1$ with
$$x^\alpha=1+\frac{tY(X-1)}G,\qquad y^\beta=1+\frac{tX(Y-1)}G.$$

*Proof.* If $(m,n)$ is a reduced collision supported on $\{p,q\}$, then $m\nmid n$ and $n\nmid m$ (Lemma 1.2), so some prime has larger exponent in $m$ and the other larger exponent in $n$; this is the displayed shape.

By multiplicativity, $r(m)=r(n)$ iff $f(p,\alpha-1+E)/f(p,\alpha-1)=f(q,\beta-1+E')/f(q,\beta-1)$. Now
$$\frac{f(p,\alpha-1+E)}{f(p,\alpha-1)}=\frac{1-x^{-(\alpha+E)}}{1-x^{-\alpha}}=\frac{x^{\alpha+E}-1}{X(x^\alpha-1)},\qquad\text{so}\qquad \frac{f(p,\alpha-1+E)}{f(p,\alpha-1)}-1=\frac{X-1}{X(x^\alpha-1)},$$
and similarly for $q$. Equating gives the first form of (★). Put $a=x^\alpha$, $b=y^\beta$. Both differences
$$(a-1)X(Y-1)-(b-1)Y(X-1)\quad\text{and}\quad(aX-1)(Y-1)-(bY-1)(X-1)$$
expand to $aX(Y-1)-bY(X-1)+X-Y$, so the two forms of (★) are the same equation.

Since $X$ and $(X-1)Y$ are coprime and $X$ divides $(X-1)Y(b-1)$, we get $X\mid b-1$; symmetrically $Y\mid a-1$. As $p^k\mid X$ and $q^k\mid Y$, the congruences follow. The ratio identity is the first form of (★) rearranged, and $X,Y\ge4$ puts both $1-X^{-1}$ and $1-Y^{-1}$ in $[\tfrac34,1)$. Finally write $b-1=Xv$, $a-1=Yu$ with $u,v\ge1$; then $(X-1)v=(Y-1)u$, and since $(X-1)/G$ and $(Y-1)/G$ are coprime, $u=t(X-1)/G$ and $v=t(Y-1)/G$ for some integer $t\ge1$. ∎

**Theorem 6.2.** Let $p\ne q$ be primes, $i,j,g\ge1$, $s=v_q(g)$, $t=v_p(g)$, $Q=q^k$, $P=p^k$. Then
$$r(gq^i)=r(gp^j)\iff\frac{Q^{s+i+1}-1}{Q^i-1}=\frac{P^{t+j+1}-1}{P^j-1}.$$
In particular $r(gq)=r(gp)\iff\sigma_k(q^{s+1})=\sigma_k(p^{t+1})$. An equality $\sigma_k(q^a)=\sigma_k(p^b)$ with $a,b\ge1$ forces $a,b\ge2$.

*Proof.* The primes other than $p,q$ occur to equal powers in $gq^i$ and $gp^j$, so by Lemma 1.3 we may replace the pair by $(q^{s+i}p^t,\ q^sp^{t+j})$. Apply Proposition 6.1 with the roles: prime $q$, $x=Q$, $\alpha=s+1$, $E=i$; prime $p$, $y=P$, $\beta=t+1$, $E'=j$. The second form of (★) is the claim. For $i=j=1$ the two sides are $\sigma_k(q^{s+1})$ and $\sigma_k(p^{t+1})$. If $b=1$, then $1+P=1+Q+\dots+Q^a$ gives $P=Q(1+\dots+Q^{a-1})$, so $q\mid p$, impossible; similarly $a\ge2$. ∎

**Corollary 6.3.** Suppose $U,W\ge1$ have a common divisor $k\ge2$, $p\ne q$ are primes, and
$$\frac{X^M-1}{X-1}=\frac{Y^N-1}{Y-1},\qquad X=q^U,\ Y=p^W,\ M,N\ge2.$$
Then $r_k$ is not injective. Hence Sun's conjecture (for all $k\ge2$) implies that no integer is written with all digits $1$, and at least two digits, in two bases $q^U$ and $p^W$ with $p\ne q$ primes and $\gcd(U,W)\ge2$.

*Proof.* Write $U=ku$, $W=kw$, and take $i=u$, $j=w$, $s=u(M-1)-1\ge0$, $t=w(N-1)-1\ge0$, $g=q^sp^t$ in Theorem 6.2. Then $Q^i=X$, $Q^{s+i+1}=X^M$, $P^j=Y$, $P^{t+j+1}=Y^N$, and the right side of Theorem 6.2 holds; so $r_k(gq^u)=r_k(gp^w)$ with $gq^u\neq gp^w$. ∎

The equation $\frac{X^M-1}{X-1}=\frac{Y^N-1}{Y-1}$ with $M,N\ge3$ and $X\ne Y$ is Goormaghtigh's equation [Go]; its only known solutions are $31=\frac{2^5-1}{2-1}=\frac{5^3-1}{5-1}$ and $8191=\frac{2^{13}-1}{2-1}=\frac{90^3-1}{90-1}$, and it is open whether there are others. Corollary 6.3 shows that Sun's conjecture contains the special case of the Goormaghtigh conjecture in which both bases are powers of primes with a common exponent factor. For $k=1$ the construction is still valid: from $31$, with $q=2$, $U=1$, $M=5$, $p=5$, $W=1$, $N=3$, one gets $g=2^3\cdot5$ and the classical pair $r_1(80)=r_1(200)=93/40$.

## 7. A density dichotomy

**Proposition 7.1.** If $r_k(m_0)=r_k(n_0)$ with $m_0\ne n_0$, then $r_k(m_0u)=r_k(n_0u)$ for every $u$ coprime to $m_0n_0$. Hence the set of integers lying in some collision is either empty or has positive lower density. In particular, the statement "almost all integers are $k$-solitary" is equivalent to Sun's conjecture for that $k$.

*Proof.* By multiplicativity $r(m_0u)=r(m_0)r(u)=r(n_0)r(u)=r(n_0u)$. The integers $m_0u$ with $\gcd(u,m_0n_0)=1$ have density $\frac1{m_0}\prod_{p\mid m_0n_0}(1-\frac1p)>0$. ∎

## References

- [De1] C. Defant, An extension of the abundancy index to certain quadratic rings, arXiv:1506.05416.
- [De2] C. Defant, On the density of ranges of generalized divisor functions, Notes on Number Theory and Discrete Mathematics 21 (2015); arXiv:1506.05432.
- [Go] R. Goormaghtigh, L'Intermédiaire des Mathématiciens 24 (1917), 88.
- [Gr] M. G. Greening, criterion for solitary numbers (if $\gcd(n,\sigma(n))=1$ then $n$ is solitary), Amer. Math. Monthly 84 (1977), problem section.
