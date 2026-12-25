# Derangement numbers that are perfect powers

Let $D(n)=n!\sum_{i=0}^n(-1)^i/i!$ be the number of derangements of $n$ objects: $D(0),\dots,D(9)=1,0,1,2,9,44,265,1854,14833,133496$. A *perfect power* is an integer $y^k$ with $y\ge2$, $k\ge2$.

**Conjecture (Z.-W. Sun, OEIS A000166).** For $n>2$, $D(n)$ is a perfect power only for $n=4$, where $D(4)=3^2$.

## 1. Basic identities and congruences

We use $D(n)=nD(n-1)+(-1)^n$ $(n\ge1)$, $D(n)=(n-1)(D(n-1)+D(n-2))$ $(n\ge2)$, and, writing $n^{(j)}=n(n-1)\cdots(n-j+1)$ and putting $j=n-i$,
$$D(n)=\sum_{j=0}^{n}(-1)^{n-j}n^{(j)}.$$
For $n\ge2$ put $A(n)=D(n-1)+D(n-2)=D(n)/(n-1)$; so $A(2),\dots,A(10)=1,1,3,11,53,309,2119,16687,148329$.

**Lemma 1.1 (shift congruence).** For integers $r\ge0$, $m\ge1$: $D(r+m)\equiv(-1)^mD(r)\pmod m$.

*Proof.* In $D(r+m)=\sum_{j=0}^{r+m}(-1)^{r+m-j}(r+m)^{(j)}$, a term with $j\ge r+1$ contains the factor $(r+m)-r=m$. For $j\le r$, $(r+m)^{(j)}\equiv r^{(j)}\pmod m$. Hence $D(r+m)\equiv\sum_{j=0}^{r}(-1)^{r+m-j}r^{(j)}=(-1)^mD(r)$. ∎

**Lemma 1.2.** For $r\ge2$, $m\ge1$: $A(r+m)\equiv(-1)^mA(r)\pmod m$.

*Proof.* Apply Lemma 1.1 to $r-1$ and to $r-2$ and add. ∎

**Lemma 1.3.** If $n$ is even, $D(n)$ is odd. If $n\ge3$ is odd, $A(n)$ is odd and $v_2(D(n))=v_2(n-1)$.

*Proof.* $D(n)\equiv nD(n-1)+1\pmod2$, so $D(n)$ is odd for even $n$. For odd $m\ge3$, $D(m)=(m-1)A(m)$ is even, and $D(1)=0$. So for odd $n\ge3$, $D(n-1)$ is odd and $D(n-2)$ is even, whence $A(n)$ is odd and $v_2(D(n))=v_2(n-1)$. ∎

## 2. Odd $n$

**Theorem 2.1.** For odd $n\ge3$, $D(n)$ is not a perfect square.

*Proof.* $D(3)=2$. Let $n\ge5$ be odd. Lemma 1.1 with $(r,m)=(0,n)$ gives $D(n)\equiv-D(0)=-1\pmod n$, and with $(r,m)=(2,n-2)$ gives $D(n)\equiv-D(2)=-1\pmod{n-2}$. One of the odd numbers $n$, $n-2\ge3$ is $\equiv3\pmod4$, so it has a prime factor $q\equiv3\pmod4$. Then $D(n)\equiv-1\pmod q$, and $-1$ is not a square modulo $q$. ∎

**Corollary 2.2.** If $n\ge3$ is odd and $D(n)=y^k$ with $k\ge2$, then $k$ is odd and $k\mid v_2(n-1)$. In particular $D(n)$ is not a perfect power for odd $n$ with $v_2(n-1)$ a power of $2$ (for instance $n\equiv3\pmod4$ or $n\equiv5\pmod8$).

*Proof.* $k$ is odd by Theorem 2.1, and $v_2(D(n))=k\,v_2(y)$ equals $v_2(n-1)\ge1$ by Lemma 1.3. ∎

## 3. Exceptional primes and valuations

For a prime $p$ put $S(p)=\sum_{j=1}^{p-1}j!$, and call $p$ *exceptional* if $p\mid S(p)$. For example $S(2)=1$, $S(3)=3$, $S(5)=33$, $S(7)=873\equiv5\pmod7$, and $S(11)=4037913=11\cdot367083$; so $2,5,7$ are not exceptional while $3$ and $11$ are. Miska [Mi, Conjecture 3] conjectured that $3$ and $11$ are the only exceptional primes.

**Lemma 3.1.** Let $p$ be a prime, $l\ge1$ and $n\ge2$ with $p^l\mid n-1$. Then
$$A(n)\equiv(-1)^n\sum_{j=1}^{p^l-1}j!\pmod{p^l}.$$
In particular, for odd $p$ and $p\mid n-1$, $A(n)\equiv(-1)^nS(p)\pmod p$.

*Proof.* Put $P=p^l$. Lemma 1.1 with $(r,m)=(0,n-1)$ gives $D(n-1)\equiv(-1)^{n-1}\pmod P$. Since $P\mid n-1$ we have $n-1\ge P$ and $n-2=(P-1)+(n-1-P)$ with $P\mid n-1-P$, so Lemma 1.1 (trivial if $n-1=P$) gives $D(n-2)\equiv(-1)^{n-1-P}D(P-1)\pmod P$. Next, for $0\le i\le P-1$,
$$\frac{(P-1)!}{i!}=\prod_{s=i+1}^{P-1}s\equiv\prod_{s=i+1}^{P-1}(s-P)=(-1)^{P-1-i}(P-1-i)!\pmod P,$$
so $D(P-1)=\sum_{i}(-1)^i\frac{(P-1)!}{i!}\equiv(-1)^{P-1}\sum_{j=0}^{P-1}j!\pmod P$. Therefore
$$A(n)\equiv(-1)^{n-1}+(-1)^{n-1-P}(-1)^{P-1}\Bigl(1+\sum_{j=1}^{P-1}j!\Bigr)=(-1)^n\sum_{j=1}^{P-1}j!\pmod P.$$
For $l=1$ and odd $p$ the sum is $S(p)$. ∎

Since $p^l\mid j!$ for $j\ge p^l$, the sum in Lemma 3.1 may be extended to any upper limit $\ge p^l-1$.

**Theorem 3.2.** Let $p$ be a non-exceptional prime and $n\ge2$ with $p\mid n-1$. Then $p\nmid A(n)$ and $v_p(D(n))=v_p(n-1)$. Consequently:
1. every prime dividing $\gcd(n-1,A(n))$ is exceptional;
2. if $D(n)=y^k$ with $k\ge2$, then $k\mid v_p(n-1)$ for every non-exceptional prime $p$;
3. if some non-exceptional prime divides $n-1$ exactly once, then $D(n)$ is not a perfect power. For example this holds for $n\equiv3\pmod4$, for $n\equiv6,11,16,21\pmod{25}$, and for $v_7(n-1)=1$.

*Proof.* For $p=2$ this is Lemma 1.3 ($n$ is odd). For odd $p$, Lemma 3.1 gives $A(n)\equiv\pm S(p)\not\equiv0\pmod p$, and $v_p(D(n))=v_p(n-1)+v_p(A(n))$. The consequences are immediate. ∎

This extends the idea of Miska's treatment of the equation $D(n)=p^k$ [Mi] from prime powers to all perfect powers.

**Proposition 3.3 (the exceptional primes $3$ and $11$).** Let $n\ge2$.
1. If $v_3(n-1)=1$, then $v_3(A(n))=1$ and $v_3(D(n))=2$.
2. If $n\equiv10\pmod{27}$, then $v_3(A(n))=2$ and $v_3(D(n))=4$.
3. If $v_3(n-1)=l\ge3$, then $v_3(A(n))=2$ and $v_3(D(n))=l+2$.
4. If $v_{11}(n-1)=l\ge2$, then $v_{11}(A(n))=1$ and $v_{11}(D(n))=l+1$.

*Proof.* (1) Then $n\equiv4$ or $7\pmod9$, and by Lemma 1.2, $A(n)\equiv\pm A(4)$ or $\pm A(7)\pmod 9$, with $A(4)=3$ and $A(7)=309=34\cdot9+3$. So $A(n)\equiv\pm3\pmod9$.

(2) By Lemma 1.2, $A(n)\equiv\pm A(10)\pmod{27}$, and $A(10)=148329=5493\cdot27+18$; so $A(n)\equiv\pm18\pmod{27}$, which has $v_3=2$.

(3) By Lemma 3.1 with $p^l$ replaced by $27$ and the remark after it, $A(n)\equiv\pm\sum_{j=1}^{8}j!\pmod{27}$, because $27\mid j!$ for $j\ge9$. Now $\sum_{j=1}^8j!=46233=1712\cdot27+9$, so $A(n)\equiv\pm9\pmod{27}$.

(4) By Lemma 3.1 with modulus $121$, $A(n)\equiv\pm\sum_{j=1}^{21}j!\pmod{121}$, since $121\mid j!$ for $j\ge22$. First, $\sum_{j=1}^{10}j!=11\cdot367083$ and $367083=11\cdot33371+2$, so this part is $\equiv22\pmod{121}$. For $11\le j\le21$ write $j!=11\cdot10!\cdot\prod_{i=12}^{j}i$. Modulo $11$, $10!\equiv-1$ by Wilson's theorem and $\prod_{i=12}^{j}i\equiv(j-11)!$, so $j!\equiv-11\,(j-11)!\pmod{121}$. Hence
$$\sum_{j=11}^{21}j!\equiv-11\sum_{u=0}^{10}u!=-11\bigl(1+S(11)\bigr)\equiv-11\pmod{121}.$$
So $\sum_{j=1}^{21}j!\equiv22-11=11\pmod{121}$ and $v_{11}(A(n))=1$. ∎

**Corollary 3.4.** For odd $n$, $D(n)$ is not a perfect power if $v_3(n-1)=1$ or $n\equiv10\pmod{27}$.

*Proof.* Then $v_3(D(n))\in\{2,4\}$, so a representation $D(n)=y^k$ with $k\ge2$ forces $k$ even, which Theorem 2.1 excludes. ∎

## 4. Perfect squares

**Theorem 4.1.** Let $n\ge3$, $n\ne4$, and suppose $D(n)$ is a perfect square. Then:
1. $n\equiv4$ or $6\pmod8$;
2. $n-1=gs^2$ and $A(n)=gt^2$ with $g>1$ squarefree, $g\equiv3$ or $5\pmod8$, $s$ odd, and every prime factor of $g$ exceptional and dividing $A(n)$;
3. $11\nmid n-1$; in particular $11\nmid g$;
4. if $3\mid g$ then $v_3(n-1)=1$;
5. if $g=3$, then $3\nmid s$, $11\nmid s$ and $s\equiv\pm3,\pm4,\pm5\pmod{11}$.

*Proof.* By Theorem 2.1, $n$ is even, so $n-1$ is odd; $D(6)=265$ is not a square, so $n\ge8$. Write $D(n)=(n-1)A(n)=y^2$. For a prime $p$, if $p$ divides only one of $n-1$, $A(n)$, then both valuations are even; otherwise $v_p(n-1)\equiv v_p(A(n))\pmod2$. So the primes with $v_p(n-1)$ odd are exactly those with $v_p(A(n))$ odd, and with $g$ their product we get $n-1=gs^2$, $A(n)=gt^2$. Each $p\mid g$ divides $\gcd(n-1,A(n))$, so it is exceptional by Theorem 3.2(1). Since $n-1$ is odd, so are $g$ and $s$, and $s^2\equiv1\pmod8$.

*The residue of $g$ modulo $8$.* By Lemma 1.2 with $(r,m)=(3,n-3)$ and $n-3$ odd, $A(n)\equiv-A(3)=-1\pmod{n-3}$. Put $m=n-3=gs^2-2$, odd and $\ge5$, with $m\equiv g-2\pmod 8$. Then $\gcd(A(n),m)=1$, so $\gcd(t,m)=1$, and $\gcd(g,m)=\gcd(g,2)=1$. Taking Jacobi symbols in $gt^2\equiv-1\pmod m$ gives $\left(\frac gm\right)=\left(\frac{-1}m\right)$. By reciprocity $\left(\frac gm\right)=\left(\frac mg\right)(-1)^{\frac{g-1}2\frac{m-1}2}$ with $\left(\frac mg\right)=\left(\frac{-2}g\right)$.
- If $g\equiv1\pmod8$: $m\equiv7\pmod 8$, $\left(\frac{-1}m\right)=-1$, while $\left(\frac gm\right)=\left(\frac{-2}g\right)=1$.
- If $g\equiv7\pmod8$: $m\equiv5\pmod8$, $\left(\frac{-1}m\right)=1$, while $\left(\frac gm\right)=\left(\frac{-2}g\right)=-1$.

Both are contradictions, so $g\equiv3,5\pmod8$, in particular $g>1$, and $n-1=gs^2\equiv g\pmod8$ gives (1).

*The prime $11$.* By Lemma 1.2 with $(r,m)=(5,n-5)$, $A(n)\equiv-A(5)=-11\pmod{n-5}$. Put $m=n-5=gs^2-4$, odd and $\ge3$. Suppose $11\mid g$. Then $m\equiv-4\pmod{11}$, so $\gcd(A(n),m)=\gcd(11,m)=1$; hence $\gcd(t,m)=1$ and $\gcd(g,m)=\gcd(g,4)=1$. From $gt^2\equiv-11\pmod m$, $\left(\frac gm\right)=\left(\frac{-11}m\right)=\left(\frac m{11}\right)=\left(\frac{-4}{11}\right)=-1$, using reciprocity and $-11\equiv1\pmod4$. On the other hand $\left(\frac mg\right)=\left(\frac{-4}g\right)=\left(\frac{-1}g\right)$. If $g\equiv1\pmod4$ then $\left(\frac gm\right)=\left(\frac{-1}g\right)=1$. If $g\equiv3\pmod4$ then $m\equiv g\equiv3\pmod4$ and $\left(\frac gm\right)=-\left(\frac{-1}g\right)=1$. Either way $\left(\frac gm\right)=1$, a contradiction. So $11\nmid g$. If $11\mid n-1$, then $v_{11}(n-1)$ is even and $\ge2$, so $v_{11}(D(n))=v_{11}(n-1)+1$ is odd by Proposition 3.3(4), contradicting that $D(n)$ is a square. This proves (3).

(4) If $3\mid g$ then $v_3(n-1)$ is odd; if it were $\ge3$, $v_3(D(n))=v_3(n-1)+2$ would be odd by Proposition 3.3(3).

(5) Let $g=3$. Then $3\nmid s$ by (4) and $11\nmid s$ by (3). With $m=n-5=3s^2-4$ we have $m\equiv7\pmod8$ and $m\equiv2\pmod3$, so $\left(\frac3m\right)=-\left(\frac m3\right)=-\left(\frac23\right)=1$. If $11\nmid m$, then $\gcd(A(n),m)=1$ and, as above, $1=\left(\frac3m\right)=\left(\frac{-11}m\right)=\left(\frac m{11}\right)$, so $3s^2-4$ is a nonzero square modulo $11$. The nonzero squares modulo $11$ are $1,3,4,5,9$, and $s^2\bmod11\in\{1,3,4,5,9\}$ gives $3s^2-4\equiv10,5,8,0,1$ respectively. So either $s^2\equiv3$ or $9$ (that is, $s\equiv\pm5$ or $\pm3$), or $11\mid m$, which happens exactly for $s^2\equiv5$ ($s\equiv\pm4$). ∎

The case $g=3$ contains the genuine solution $n=4$ ($s=1$), which is why it resists the congruence method: further applications of Lemma 1.2 with larger $r$ remove residue classes of $s$ only modulo new primes.

## 5. Fixed exponents

**Theorem 5.1.** For every prime $k$, the set of $n$ such that $D(n)$ is a $k$-th power has natural density $0$.

*Proof.* We use $r=3$, $D(3)=2$. If $n>3$ and $q$ is a prime dividing $n-3$, Lemma 1.1 gives $D(n)\equiv\pm2\pmod q$.

*Case $k=2$.* By Theorem 2.1 only even $n$ matter, and then $n-3$ is odd, so $D(n)\equiv-2\pmod q$ for every prime $q\mid n-3$. If $q\equiv5$ or $7\pmod8$, then $-2$ is not a square modulo $q$. Let $\mathcal Q$ be the set of such primes. If $D(n)$ is a square and $n>3$ is even, then $n\not\equiv3\pmod q$ for all $q\in\mathcal Q$. For any finite $\mathcal Q_0\subseteq\mathcal Q$, the integers avoiding these residue classes have density $\prod_{q\in\mathcal Q_0}(1-1/q)$ by the Chinese remainder theorem. By Dirichlet's theorem, $\sum_{q\in\mathcal Q}1/q=\infty$, so this product can be made arbitrarily small.

*Case $k$ odd.* Let $L=\mathbb Q(\zeta_k,2^{1/k})$. Since $x^k-2$ is irreducible over $\mathbb Q$ (Eisenstein), $\mathbb Q(2^{1/k})$ has degree $k$, which is prime to $[\mathbb Q(\zeta_k):\mathbb Q]=k-1$; so $[L:\mathbb Q]=k(k-1)$. Let $q\equiv1\pmod k$ be a prime not dividing $2k$. Since $q$ does not divide the discriminant $\pm k^k2^{k-1}$ of $x^k-2$, Dedekind's criterion shows that $q$ splits completely in $\mathbb Q(2^{1/k})$ if and only if $x^k-2$ has $k$ distinct roots modulo $q$, which (as $\mathbb F_q$ contains the $k$-th roots of unity) happens if and only if $2$ is a $k$-th power modulo $q$. Hence the primes $q\equiv1\pmod k$ for which $2$ is not a $k$-th power residue are the primes splitting completely in $\mathbb Q(\zeta_k)$ but not in $L$, a set $\mathcal Q$ of Dirichlet density $\frac1{k-1}-\frac1{k(k-1)}=\frac1k>0$ by the Chebotarev density theorem. In particular $\sum_{q\in\mathcal Q}1/q=\infty$. For $q\in\mathcal Q$, $\pm2$ is not a $k$-th power modulo $q$ (as $-1=(-1)^k$), and it is nonzero. So if $D(n)=y^k$ and $n>3$, then $n\not\equiv3\pmod q$ for all $q\in\mathcal Q$, and we conclude as before. ∎

## 6. A $p$-adic interpolation and density zero

**Proposition 6.1.** Let $p$ be a prime and $r\ge0$. There are $c_m\in\mathbb Z_p$ with $v_p(c_m)\ge m$ such that, for every integer $t\ge0$,
$$(-1)^{r+pt}D(r+pt)=\sum_{m\ge0}c_mt^m.$$

*Proof.* Put $F(n)=(-1)^nD(n)=\sum_{j\ge0}(-1)^jn^{(j)}$; the sum is finite because $n^{(j)}=0$ for $j>n$. Expanding,
$$(r+pt)^{(j)}=\prod_{i=0}^{j-1}(r-i+pt)=\sum_{m=0}^{j}p^mt^mE(j,m),$$
where $E(j,m)$ is the elementary symmetric polynomial of degree $j-m$ in the $j$ consecutive integers $r,r-1,\dots,r-j+1$. At least $\lfloor j/p\rfloor$ of these integers are divisible by $p$, and each monomial of $E(j,m)$ omits only $m$ of them, so $v_p(E(j,m))\ge\lfloor j/p\rfloor-m$. Hence $T(j,m)=(-1)^jp^mE(j,m)$ satisfies $v_p(T(j,m))\ge\max(m,\lfloor j/p\rfloor)$, which tends to infinity as $j+m\to\infty$. For a fixed integer $t\ge0$ we have $F(r+pt)=\sum_j\sum_{m\le j}T(j,m)t^m$, a finite sum over $j$. Since $v_p(T(j,m)t^m)\to\infty$, the double family is summable in $\mathbb Z_p$ in any order, so we may sum over $j$ first: $c_m=\sum_jT(j,m)$ converges and $v_p(c_m)\ge m$. ∎

**Corollary 6.2.** For every prime $p$, let $\delta_p(K)$ be the natural density of $\{n\equiv1\pmod p:\ v_p(D(n))\ge K\}$. Then $\delta_p(K)\to0$ as $K\to\infty$.

*Proof.* Take $r=1$ and $f(x)=\sum c_mx^m$, which converges on $\mathbb Z_p$. It is not the zero series, since $f(t)=\pm D(1+pt)\ne0$ for integers $t\ge1$. For $x,x'\in\mathbb Z_p$, $f(x)-f(x')=\sum c_m(x^m-x'^m)$ is divisible by $x-x'$; so $f(x)\bmod p^K$ depends only on $x\bmod p^K$. Hence $Z_K=\{x\in\mathbb Z_p:\ v_p(f(x))\ge K\}$ is a union of cosets of $p^K\mathbb Z_p$, the set of integers $t\ge0$ with $v_p(D(1+pt))\ge K$ is the union of the corresponding residue classes, and $\delta_p(K)=p^{-1}\mu(Z_K)$, where $\mu$ is the Haar probability measure on $\mathbb Z_p$. The sets $Z_K$ are closed and decreasing, with intersection the zero set of $f$ in $\mathbb Z_p$, which is finite by Strassmann's theorem [St] (a nonzero power series over $\mathbb Z_p$ whose coefficients tend to $0$ has finitely many zeros in $\mathbb Z_p$). By continuity of $\mu$ from above, $\mu(Z_K)\to0$. ∎

**Theorem 6.3.** The set of $n$ for which $D(n)$ is a perfect power has natural density $0$.

*Proof.* Let $\varepsilon>0$. Choose $Y$ with $\prod_{p\le Y}(1-1/p)<\varepsilon$, and then $K$ with $\sum_{p\le Y}\delta_p(K)<\varepsilon$ (Corollary 6.2). If $D(n)$ is a perfect power, then $D(n)=y^k$ for some prime $k$. The $n$ with $k\le K$ lie in finitely many sets of density $0$ (Theorem 5.1). Suppose $k>K$. If $n\equiv1\pmod p$ for some prime $p\le Y$, then $p\mid n-1\mid D(n)$, so $p\mid y$ and $v_p(D(n))\ge k>K$; so $n$ lies in a set of density $\delta_p(K)$. Otherwise $n$ lies in $\{n:\ n\not\equiv1\pmod p\text{ for all }p\le Y\}$, of density $\prod_{p\le Y}(1-1/p)<\varepsilon$. So the upper density of our set is at most $2\varepsilon$. ∎

**Remark.** Corollary 6.2 is needed for every prime $p\le Y$, including exceptional primes, and the $p$-adic argument does not require knowing whether $\sum_{j\ge1}j!$ vanishes in $\mathbb Z_p$. For non-exceptional $p$ it is elementary: $v_p(D(n))=v_p(n-1)$ by Theorem 3.2, so $\delta_p(K)=p^{-K}$.

## References

- [Mi] P. Miska, Arithmetic properties of the sequence of derangements, J. Number Theory 163 (2016), 114–145; arXiv:1508.01987.
- [St] R. Strassmann, Über den Wertevorrat von Potenzreihen im Gebiet der p-adischen Zahlen, J. Reine Angew. Math. 159 (1928), 13–28.
