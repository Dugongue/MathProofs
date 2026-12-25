# Two congruences of Sun for alternating sums of A179537

Let
$$a(n)=\sum_{k=0}^{n}\binom nk^2\binom{n-k}k^2(-16)^k\qquad(a(0),a(1),a(2),a(3),\dots=1,1,-63,-575,\dots)$$
and for $n\ge1$
$$S(n)=\sum_{k=0}^{n-1}(-1)^ka(k),\qquad T(n)=\sum_{k=0}^{n-1}(42k+37)(-1)^ka(k).$$
$\left(\frac p7\right)$ is the Legendre symbol; for odd $p\ne7$ quadratic reciprocity gives $\left(\frac p7\right)=\left(\frac{-7}p\right)$.

Z.-W. Sun conjectured (OEIS A179537) the following two congruences, which we prove.

**Theorem A.** If $p\ne7$ is a prime with $\left(\frac p7\right)=-1$, then $S(p)\equiv0\pmod{p^2}$.

**Theorem B.** For every prime $p$, $T(p)\equiv p\bigl(21\left(\frac p7\right)+16\bigr)\pmod{p^2}$ (with $\left(\frac77\right)=0$).

More precisely, for every odd prime $p$ and $h=(p-1)/2$,
$$S(p)\equiv\sum_{j=0}^{h}\binom{2j}j^3\pmod{p^2},\qquad T(p)\equiv21p(-63)^{h}+16p\pmod{p^2}.\tag{0.1}$$

Congruences between rationals are taken in $\mathbb Z_{(p)}$.

## 1. Decomposition

Since $\binom kj\binom{k-j}j=\frac{k!}{j!^2(k-2j)!}=\binom k{2j}\binom{2j}j$, we have $a(k)=\sum_j\binom k{2j}^2\binom{2j}j^2(-16)^j$. For $j\ge0$, $n\ge1$ put
$$S_j(n)=\sum_{k=0}^{n-1}(-1)^k\binom k{2j}^2,\qquad U_j(n)=\sum_{k=0}^{n-1}(-1)^k(2k+1-2j)\binom k{2j}^2.$$
Using $42k+37=21(2k+1-2j)+(42j+16)$ and exchanging sums,
$$S(n)=\sum_j(-16)^j\binom{2j}j^2S_j(n),\qquad T(n)=\sum_j(-16)^j\binom{2j}j^2\bigl[21U_j(n)+(42j+16)S_j(n)\bigr].\tag{1.1}$$
For $n=p$ odd, only $0\le j\le h$ contributes, since $\binom k{2j}=0$ for $k<2j$ and $k\le p-1$.

## 2. Three lemmas

**Lemma 2.1.** For an odd prime $p$ and $0\le j\le h$: $(-16)^jS_j(p)\equiv\binom{2j}j\pmod{p^2}$.

*Proof.* Let $f(X)=\binom X{2j}^2$, a polynomial of degree $4j$ with coefficients in $\mathbb Z_{(p)}$ because $2j<p$. Let $\nabla G(X)=G(X)-G(X-1)$; it preserves $\mathbb Z_{(p)}[X]$ and lowers degrees. The operator $G\mapsto G(X)+G(X-1)$ equals $2-\nabla$, which is injective on polynomials (if $2G=\nabla G$, compare degrees) and has the inverse $\sum_{t\ge0}2^{-t-1}\nabla^t$ on polynomials of degree $\le4j$. So there is a unique $G\in\mathbb Z_{(p)}[X]$ with
$$G(X)+G(X-1)=f(X).\tag{2.1}$$

*Telescoping.* $\sum_{k=0}^{n-1}(-1)^k\bigl(G(k)+G(k-1)\bigr)=G(-1)+(-1)^{n-1}G(n-1)$, so $S_j(p)=G(-1)+G(p-1)$. Since $G(X+p)=\sum_i\frac{G^{(i)}(X)}{i!}p^i$ and $G^{(i)}/i!$ has coefficients in $\mathbb Z_{(p)}$, we get $S_j(p)\equiv2G(-1)+pG'(-1)\pmod{p^2}$.

*$G'(-1)=0$.* For $j=0$, $G=1/2$. Let $j\ge1$. The polynomial $f$ has double roots at $0,1,\dots,2j-1$, so differentiating (2.1) gives $G'(k)=-G'(k-1)$ for $0\le k\le2j-1$, hence $G'(2j-1)=G'(-1)$. Moreover $f(2j-1-X)=f(X)$, because $\prod_{i=0}^{2j-1}(2j-1-X-i)=\prod_{i=0}^{2j-1}(X-i)$. So $\tilde G(X)=G(2j-2-X)$ also satisfies (2.1): $\tilde G(X)+\tilde G(X-1)=G(Y-1)+G(Y)=f(Y)=f(X)$ with $Y=2j-1-X$. By uniqueness $\tilde G=G$, and differentiating at $X=-1$ gives $G'(-1)=-G'(2j-1)=-G'(-1)$. So $G'(-1)=0$.

*The value $G(-1)$.* As formal power series, $A(x):=\sum_{k\ge0}f(k)x^k=(1+x)\sum_{k\ge0}G(k)x^k+G(-1)$ by (2.1). Both $A(x)$ and $\sum_kG(k)x^k$ are rational functions whose only pole is at $x=1$, so evaluating at $x=-1$ gives $G(-1)=A(-1)$. To evaluate $A$, count ordered pairs of $m$-subsets of a $k$-set by the size $m+s$ of their union:
$$\binom km^2=\sum_{s=0}^{m}\binom ms\binom{m+s}m\binom k{m+s}.$$
With $\sum_k\binom krx^k=x^r/(1-x)^{r+1}$ and $m=2j$,
$$A(-1)=\sum_{s}\binom{2j}s\binom{2j+s}s\frac{(-1)^{2j+s}}{2^{2j+s+1}}=2^{-2j-1}\sum_s\binom{2j}s\binom{2j+s}s\Bigl(-\frac12\Bigr)^s=2^{-2j-1}P_{2j}(0),$$
by Murphy's formula $P_n(x)=\sum_s\binom ns\binom{n+s}s\bigl(\frac{x-1}2\bigr)^s$ for the Legendre polynomials. From $\sum_nP_n(0)t^n=(1+t^2)^{-1/2}$, $P_{2j}(0)=(-1)^j\binom{2j}j4^{-j}$. Hence $2G(-1)=\binom{2j}j(-16)^{-j}$ and the lemma follows. ∎

**Lemma 2.2.** For all $n\ge1$, $j\ge0$,
$$\binom{2j}jU_j(n)=(-1)^{n-1}n\sum_{r=0}^{j}\binom{2j+r}j\binom jr\binom{n+r}r\binom{n-1}{2j+r}.\tag{2.2}$$
Consequently, for an odd prime $p$ and $0\le j\le h$, $\binom{2j}jU_j(p)\equiv(-1)^jp\pmod{p^2}$.

*Proof.* *Step 1.* For $N\ge0$:
$$\binom{2j}j\binom{2j+N}N=\sum_r\binom{2j}{j-r}\binom Nr\binom{2j+N+r}r.\tag{2.3}$$
Write $\binom{2j+N+r}r=\sum_s\binom{2j+N}s\binom rs$ (Vandermonde) and $\binom Nr\binom rs=\binom Ns\binom{N-s}{r-s}$. The sum over $r$ is $\sum_r\binom{2j}{j-r}\binom{N-s}{r-s}=\binom{2j+N-s}{j-s}$ (Vandermonde). Then $\binom{2j+N}s\binom{2j+N-s}{j-s}=\binom{2j+N}j\binom js$, and $\sum_s\binom Ns\binom js=\binom{N+j}j$. Finally $\binom{2j+N}j\binom{N+j}j=\frac{(2j+N)!}{j!^2N!}=\binom{2j}j\binom{2j+N}N$.

*Step 2.* Multiplying (2.3) by $\binom k{2j}$ with $N=k-2j$ and comparing factorials termwise gives, for all $k\ge0$ (both sides vanish for $k<2j$),
$$\binom{2j}j\binom k{2j}^2=\sum_{r=0}^{j}\binom{2j+2r}r\binom{2j+r}j\binom jr\binom{k+r}{2j+2r}.$$
(Each term equals $\frac{(k+r)!}{r!^2(j-r)!(j+r)!(k-2j-r)!}$.)

*Step 3.* With $N'=k+r$, $M=2j+2r$ and $F(k)=\binom{k+r}{2j+2r+1}$, Pascal's rule gives $\binom{N'+1}{M+1}+\binom{N'}{M+1}=2\binom{N'}{M+1}+\binom{N'}M=\binom{N'}M\frac{2N'-M+1}{M+1}$, that is,
$$(2k+1-2j)\binom{k+r}{2j+2r}=(2j+2r+1)\bigl[F(k+1)+F(k)\bigr].$$
Since $\sum_{k=0}^{n-1}(-1)^k(F(k+1)+F(k))=F(0)-(-1)^nF(n)$ and $F(0)=0$, we obtain
$$\binom{2j}jU_j(n)=(-1)^{n-1}\sum_r\binom{2j+2r}r\binom{2j+r}j\binom jr(2j+2r+1)\binom{n+r}{2j+2r+1}.$$

*Step 4.* $(2j+2r+1)\binom{2j+2r}r\binom{n+r}{2j+2r+1}=\frac{(n+r)!}{r!(2j+r)!(n-2j-r-1)!}=n\binom{n+r}r\binom{n-1}{2j+r}$. This gives (2.2).

*The congruence.* Take $n=p$. For $r\le j<p$, $\binom{p+r}r\equiv1\pmod p$; and $\binom{p-1}{i}\equiv(-1)^i\pmod p$ for $i\le p-1$, while $\binom{p-1}i=0$ for $i\ge p$. So the sum in (2.2) is congruent modulo $p$ to $\sum_r(-1)^r\binom{2j+r}j\binom jr$ over $r\le\min(j,p-1-2j)$. The remaining $r\le j$ have $2j+r=p+s$ with $0\le s<j$ (as $j+r\le2j<p$), and for them $\binom{p+s}j\equiv\binom10\binom sj=0\pmod p$ by Lucas' theorem. Hence the sum is $\equiv\sum_{r=0}^j(-1)^r\binom jr\binom{2j+r}j\pmod p$. As a polynomial in $r$, $\binom{2j+r}j$ has degree $j$ and leading coefficient $1/j!$, and $\sum_r(-1)^r\binom jr r^i$ is $0$ for $i<j$ and $(-1)^jj!$ for $i=j$. So the sum is $\equiv(-1)^j\pmod p$, and $\binom{2j}jU_j(p)=p\cdot(\text{an integer}\equiv(-1)^j\pmod p)$. ∎

**Lemma 2.3.** For every odd prime $p$: $\sum_{j=0}^{h}(21j+8)\binom{2j}j^3\equiv8p\pmod{p^2}$.

*Proof.* Let $B(m)=\sum_{r=0}^m\binom{m+r}r^2$. We claim that for $m\ge1$
$$8(2m+1)B(m)=4mB(m-1)+(21m+8)\binom{2m}m^2.\tag{2.4}$$
Put $g(0)=0$ and $g(k)=(12m+8k)\binom{m-1+k}{k-1}^2$ for $k\ge1$. Then for $k\ge0$
$$g(k+1)-g(k)=8(2m+1)\binom{m+k}k^2-4m\binom{m-1+k}k^2.$$
Indeed, using $\binom{m-1+k}{k-1}=\frac k{m+k}\binom{m+k}k$ and $\binom{m-1+k}k=\frac m{m+k}\binom{m+k}k$, and multiplying by $(m+k)^2/\binom{m+k}k^2$, this becomes $(12m+8k+8)(m+k)^2-(12m+8k)k^2=8(2m+1)(m+k)^2-4m^3$, i.e. $(8k-4m)(m+k)^2-12mk^2-8k^3+4m^3=0$, which holds identically. Summing over $k=0,\dots,m$:
$$g(m+1)=8(2m+1)B(m)-4m\bigl(B(m-1)+\tbinom{2m-1}m^2\bigr).$$
With $g(m+1)=(20m+8)\binom{2m}m^2$ and $4m\binom{2m-1}m^2=m\binom{2m}m^2$ this is (2.4).

Multiply (2.4) by $\binom{2m}m$ and use $4m\binom{2m}m=8(2m-1)\binom{2m-2}{m-1}$. With $H(n)=8(2n-1)\binom{2n-2}{n-1}B(n-1)$ for $n\ge1$ and $H(0)=0$, we get $(21m+8)\binom{2m}m^3=H(m+1)-H(m)$ for $m\ge1$, and also for $m=0$ ($8=H(1)$). Therefore
$$\sum_{j=0}^{n-1}(21j+8)\binom{2j}j^3=8(2n-1)\binom{2n-2}{n-1}B(n-1)\qquad(n\ge1).$$
For $n=h+1$ the right side is $8p\binom{p-1}hB(h)$. Now $\binom{p-1}h\equiv(-1)^h\pmod p$. Since $h+i\equiv-(h+1-i)\pmod p$, $\binom{h+r}r\equiv(-1)^r\binom hr\pmod p$, so $B(h)\equiv\sum_r\binom hr^2=\binom{2h}h=\binom{p-1}h\equiv(-1)^h\pmod p$. The total is $\equiv8p\pmod{p^2}$. ∎

## 3. Proof of Theorem B

Let $p$ be odd. In (1.1), Lemma 2.2 gives $(-16)^j\binom{2j}j^2U_j(p)=(-16)^j\binom{2j}j\cdot\binom{2j}jU_j(p)\equiv16^j\binom{2j}jp$, and Lemma 2.1 gives $(-16)^j\binom{2j}j^2S_j(p)\equiv\binom{2j}j^3$, both modulo $p^2$. Hence, by Lemma 2.3,
$$T(p)\equiv21p\sum_{j=0}^h16^j\binom{2j}j+2\sum_{j=0}^h(21j+8)\binom{2j}j^3\equiv21p\sum_{j=0}^h16^j\binom{2j}j+16p\pmod{p^2}.$$
For $j\le h$, $h-i\equiv-\frac{2i+1}2\pmod p$ gives $\binom hj\equiv\bigl(-\frac12\bigr)^j\frac{1\cdot3\cdots(2j-1)}{j!}=\bigl(-\frac14\bigr)^j\binom{2j}j$, so $\binom{2j}j\equiv(-4)^j\binom hj\pmod p$ and $\sum_{j\le h}16^j\binom{2j}j\equiv(1-64)^h=(-63)^h\pmod p$. This proves the second part of (0.1).

If $p\ne3,7$, Euler's criterion gives $(-63)^h\equiv\left(\frac{-63}p\right)=\left(\frac{-7}p\right)=\left(\frac p7\right)\pmod p$, which gives Theorem B. If $p\in\{3,7\}$ then $21p\equiv0\pmod{p^2}$, and both sides are $\equiv16p$. For $p=2$: $T(2)=37a(0)-79a(1)=-42\equiv2\pmod4$, and $2(21+16)=74\equiv2\pmod4$, as $\left(\frac27\right)=1$. ∎

## 4. Proof of Theorem A

By (1.1) and Lemma 2.1, for every odd prime $p$,
$$S(p)\equiv\sum_{j=0}^h\binom{2j}j^3\pmod{p^2}.\tag{4.1}$$
For $p\equiv3,5,6\pmod 7$, $p>3$, Z.-H. Sun proved $\sum_{j=0}^h\binom{2j}j^3\equiv0\pmod{p^2}$ [ZHS]; this case is also contained in [KLMSY, Theorem 2]. This, with (4.1), gives Theorem A. For $p=3$ directly: $S(3)=1-1-63=-63\equiv0\pmod9$. For completeness we give a self-contained proof of the needed congruence, valid for every odd prime $p$ inert in $K=\mathbb Q(\sqrt{-7})$, i.e. with $\left(\frac p7\right)=-1$.

**Step 1 (square of a Legendre polynomial).**
$$P_n(x)^2=\sum_{k=0}^n\binom{2k}k^2\binom{n+k}{2k}\Bigl(\frac{x^2-1}4\Bigr)^k.$$
By Laplace's addition theorem, $P_n(x)^2=\frac1\pi\int_0^\pi P_n\bigl(x^2+(1-x^2)\cos\varphi\bigr)d\varphi$. For $y=x^2+(1-x^2)\cos\varphi$ we have $\frac{y-1}2=(x^2-1)\sin^2\frac\varphi2$. Expanding by Murphy's formula and using $\frac1\pi\int_0^\pi\sin^{2k}\frac\varphi2\,d\varphi=\binom{2k}k4^{-k}$ and $\binom nk\binom{n+k}k=\binom{n+k}{2k}\binom{2k}k$ gives the claim.

**Step 2.** For $k\le h$, $\binom{h+k}{2k}\equiv(-1)^k\binom{2k}k16^{-k}\pmod{p^2}$. Indeed $\binom{h+k}{2k}=\frac1{(2k)!}\prod_{i=1}^k(h+i)(h+1-i)$ and $(h+i)(h+1-i)=\frac{p^2-(2i-1)^2}4\equiv-\frac{(2i-1)^2}4\pmod{p^2}$, so the product is $\equiv(-1)^k4^{-k}\bigl(\frac{(2k)!}{2^kk!}\bigr)^2$. Taking $x=3\sqrt{-7}$, so $\frac{x^2-1}4=-16$, Steps 1–2 give
$$\sum_{k=0}^h\binom{2k}k^3\equiv P_h(3\sqrt{-7})^2\pmod{p^2},$$
where $P_h(3\sqrt{-7})^2=\sum_k\binom{2k}k^2\binom{h+k}{2k}(-16)^k$ is an integer.

**Step 3 (reduction modulo $p$).** Since $\binom{h+s}s\equiv(-1)^s\binom hs\pmod p$, Murphy's formula gives $P_h(x)\equiv H_p(\lambda):=\sum_{i=0}^h\binom hi^2\lambda^i\pmod p$ with $\lambda=\frac{1-x}2$. For $x=3\sqrt{-7}$, $\lambda=\frac{1-3\sqrt{-7}}2\in\mathcal O_K$, $\lambda(1-\lambda)=16$ and $\lambda^2-\lambda+1=-15$. The curve $E_\lambda:\ y^2=x(x-1)(x-\lambda)$ has discriminant $16\lambda^2(\lambda-1)^2=2^{12}$, so it has good reduction at every odd prime, and
$$j(E_\lambda)=\frac{256(\lambda^2-\lambda+1)^3}{\lambda^2(\lambda-1)^2}=\frac{256\cdot(-15)^3}{256}=-3375.$$
This is the $j$-invariant of the elliptic curves with complex multiplication by $\mathcal O_K$; so $E_\lambda$ has CM by $\mathcal O_K$ over $\overline{\mathbb Q}$.

**Step 4 (supersingularity).** Let $p$ be an odd prime inert in $K$. By Deuring's criterion [Deu; La, Ch. 13, §4], an elliptic curve with CM by an order of $K$ has supersingular reduction at primes of good reduction above $p$ when $p$ is not split in $K$. Hence the reduction of $E_\lambda$ modulo $p\mathcal O_K$ is supersingular. By the Hasse invariant criterion for the Legendre family [Si, Theorem V.4.1(b)], $H_p(\bar\lambda)=0$ in $\mathcal O_K/p\mathcal O_K=\mathbb F_{p^2}$, i.e. $H_p(\lambda)\in p\mathcal O_K$.

**Step 5.** By Step 3, $P_h(3\sqrt{-7})\in p\,\mathcal O_K[\tfrac12]$, so its square lies in $p^2\mathcal O_K[\frac12]\cap\mathbb Z=p^2\mathbb Z$ ($p$ odd). By Step 2, $\sum_{k\le h}\binom{2k}k^3\equiv0\pmod{p^2}$. ∎

**Remark.** Kibelbek, Long, Moss, Sheller and Yuan [KLMSY, Theorem 2, case $\lambda=64$] proved Z.-W. Sun's conjecture that $\sum_{k=0}^{h}\binom{2k}k^3\equiv4x^2-2p\pmod{p^2}$ for primes $p=x^2+7y^2$. Combined with (4.1) this gives $S(p)\equiv4x^2-2p\pmod{p^2}$ for such $p$.

## References

- [Deu] M. Deuring, Die Typen der Multiplikatorenringe elliptischer Funktionenkörper, Abh. Math. Sem. Hansischen Univ. 14 (1941), 197–272.
- [KLMSY] J. Kibelbek, L. Long, K. Moss, B. Sheller and H. Yuan, Supercongruences and complex multiplication, J. Number Theory 164 (2016), 166–178; arXiv:1210.4489.
- [La] S. Lang, Elliptic Functions, 2nd ed., Springer, 1987.
- [Si] J. H. Silverman, The Arithmetic of Elliptic Curves, 2nd ed., Springer, 2009.
- [ZHS] Z.-H. Sun, Congruences concerning Legendre polynomials II, J. Number Theory 133 (2013), 1950–1976; arXiv:1012.3898.
