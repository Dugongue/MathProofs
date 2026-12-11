# q-Legendre formula for cyclotomic content (proofs)

Written proof, not independently audited.

## 0. Definitions

For $m\ge1$ and $M\ge0$ define the **cyclotomic content of level $m$**
$$C_m(M;q)=\prod_{\substack{d\le M\\ m\mid d}}\Phi_d(q)^{\lfloor M/d\rfloor}\in\mathbb Z[q].$$
This is the common factor forced on a polynomial that vanishes at every primitive $d$-th root of unity with $m\mid d$, $d\le M$, to order $\lfloor M/d\rfloor$. Write $\psi(m)=m\prod_{p\mid m}(1+1/p)$ (Dedekind's psi function) and $N_j=\lfloor M/p^j\rfloor$.

Recall $q^k-1=\prod_{d\mid k}\Phi_d(q)$, hence $\Phi_d$ divides $q^k-1$ exactly once if $d\mid k$ and not at all otherwise.

## 1. The q-Legendre product

**Theorem 1.** Let $p$ be prime and $a\ge1$. Then
$$C_{p^a}(M;q)=\prod_{j\ge a}\ \prod_{k=1}^{N_j}\frac{q^{p^a k}-1}{q^{p^{a-1}k}-1}.$$
In particular
$$C_2(M;q)=\prod_{j\ge1}(-q;q)_{\lfloor M/2^j\rfloor},\qquad C_3(M;q)=\prod_{j\ge1}\prod_{k\le\lfloor M/3^j\rfloor}(1+q^k+q^{2k}),\qquad C_4(M;q)=\prod_{j\ge2}(-q^2;q^2)_{\lfloor M/2^j\rfloor}.$$

*Proof.* Fix $k\ge1$ and write $k=p^t k'$ with $p\nmid k'$. The ratio $(q^{p^ak}-1)/(q^{p^{a-1}k}-1)$ is the product of $\Phi_d$ over the divisors $d$ of $p^ak=p^{a+t}k'$ that do not divide $p^{a-1}k=p^{a-1+t}k'$, i.e. over $d=p^{a+t}d'$ with $d'\mid k'$. So a given $d=p^{a+u}d'$ ($u\ge0$, $p\nmid d'$) occurs in the factor indexed by $k\le N$ exactly when $v_p(k)=u$ and $d'\mid k$. The number of such $k\le N$ is $\lfloor N/(p^ud')\rfloor-\lfloor N/(p^{u+1}d')\rfloor$. With $N=N_j=\lfloor M/p^j\rfloor$ and $\lfloor\lfloor M/x\rfloor/y\rfloor=\lfloor M/(xy)\rfloor$, the exponent of $\Phi_d$ in the right side is
$$\sum_{j\ge a}\Big(\Big\lfloor\frac{M}{p^{j+u}d'}\Big\rfloor-\Big\lfloor\frac{M}{p^{j+u+1}d'}\Big\rfloor\Big)=\Big\lfloor\frac{M}{p^{a+u}d'}\Big\rfloor=\Big\lfloor\frac Md\Big\rfloor$$
(telescoping; the terms vanish for large $j$). Divisors $d$ with $v_p(d)<a$ never occur. This is the exponent of $\Phi_d$ in $C_{p^a}(M;q)$ for $p^a\mid d$, and $0$ otherwise. The special cases: $(q^{2k}-1)/(q^k-1)=1+q^k$, $(q^{3k}-1)/(q^k-1)=1+q^k+q^{2k}$, $(q^{4k}-1)/(q^{2k}-1)=1+q^{2k}$. $\square$

**Corollary 2 (Legendre).** $C_{p^a}(M;1)=p^{\sum_{j\ge a}\lfloor M/p^j\rfloor}$. For $a=1$ this is the $p$-part of $M!$, i.e. Legendre's formula $v_p(M!)=\sum_{j\ge1}\lfloor M/p^j\rfloor$.

*Proof.* Each factor $(Q^{p}-1)/(Q-1)$ with $Q=q^{p^{a-1}k}$ equals $1+Q+\dots+Q^{p-1}$, which is $p$ at $q=1$. (Equivalently $\Phi_{p^i}(1)=p$ for $i\ge1$ and $\Phi_d(1)=1$ when $d$ is not a prime power.) $\square$

So $C_{p^a}(M;q)$ is a $q$-deformation of the $p$-part of $M!$; Theorem 1 is the corresponding deformation of Legendre's formula.

## 2. The size of the content

**Theorem 3.** For every $m\ge1$,
$$\deg C_m(M;q)=\sum_{\substack{d\le M\\ m\mid d}}\varphi(d)\Big\lfloor\frac Md\Big\rfloor=\frac{M^2}{2\psi(m)}+O_m(M).$$

*Proof.* Swap the sum: $\sum_{d\le M,\,m\mid d}\varphi(d)\lfloor M/d\rfloor=\sum_{n\le M}g_m(n)$ with $g_m(n)=\sum_{d\mid n,\ m\mid d}\varphi(d)$. By multiplicativity over primes, for $m\mid n$,
$$g_m(n)=\prod_{p\nmid m}p^{v_p(n)}\prod_{p^a\| m}\sum_{i=a}^{v_p(n)}\varphi(p^i)=n\prod_{p^a\| m}\big(1-p^{\,a-1-v_p(n)}\big),$$
and $g_m(n)=0$ if $m\nmid n$. Write $g_m(n)=nF(n)$, $0\le F\le1$.

*Mean value with bounded error.* Put $n=mk$. Then $F(mk)=\prod_{p\mid m}(1-p^{-1-v_p(k)})=\sum_{S}(-1)^{|S|}\prod_{p\in S}p^{-1}\prod_{p\in S}p^{-v_p(k)}$, the sum over subsets $S$ of the primes dividing $m$. For fixed $S$ and exponent tuple $(j_p)_{p\in S}$, the count $\#\{k\le Y: v_p(k)=j_p\ \forall p\in S\}$ is $Y\prod_{p\in S}p^{-j_p}(1-1/p)+O(2^{|S|})$ and is $0$ when $\prod p^{j_p}>Y$. Summing with weights $\prod p^{-j_p}$: the $O(2^{|S|})$ errors sum to $O(2^{|S|}\prod_{p\in S}\frac{p}{p-1})$; the main terms omitted for $\prod p^{j_p}=N>Y$ contribute at most $Y\sum_{N>Y}N^{-2}\cdot\#\{\text{tuples with product }N\}\le\sum_{N\ S\text{-smooth}}N^{-1}=\prod_{p\in S}\frac{p}{p-1}$. Hence
$$\sum_{k\le Y}\prod_{p\in S}p^{-v_p(k)}=Y\prod_{p\in S}\frac{p}{p+1}+O_m(1),$$
using $\sum_{j\ge0}p^{-j}\cdot p^{-j}(1-1/p)=\frac{1-1/p}{1-p^{-2}}=\frac{p}{p+1}$. Therefore
$$\sum_{n\le X}F(n)=\frac Xm\sum_S(-1)^{|S|}\prod_{p\in S}\frac{1}{p+1}+O_m(1)=\frac Xm\prod_{p\mid m}\frac{p}{p+1}+O_m(1)=\frac{X}{\psi(m)}+O_m(1).$$
*Partial summation.* With $A(X)=\sum_{n\le X}F(n)=X/\psi(m)+E(X)$, $|E|\le K_m$:
$\sum_{n\le M}nF(n)=MA(M)-\int_1^MA(t)\,dt=\frac{M^2}{2\psi(m)}+O_m(M)$. $\square$

*Checks.* $m=1$: $\sum_{d\le M}\varphi(d)\lfloor M/d\rfloor=\sum_{n\le M}n=M(M+1)/2$. $m=2$: $g_2(n)=n(1-2^{-v_2(n)})$ for even $n$ ($g_2(2)=1$, $g_2(4)=3$), total $M^2/6+O(M)$; from Theorem 1, $\deg\prod_j(-q;q)_{N_j}=\sum_jN_j(N_j+1)/2=M^2/6+O(M)$. $m=3$: $\sum_j N_j^2=M^2/8+O(M)$, and $\psi(3)=4$. $m=4$: $\sum_{j\ge2}N_j^2=M^2/12+O(M)$, and $\psi(4)=6$.

**Corollary 4 (value at an integer).** For an integer $b\ge2$,
$$\log_b C_m(M;b)=\frac{M^2}{2\psi(m)}+O_{m,b}(M\log M).$$

*Proof.* $\log\Phi_d(b)=\sum_{e\mid d}\mu(d/e)\log(b^e-1)=\varphi(d)\log b+\sum_{e\mid d}\mu(d/e)\log(1-b^{-e})$, and the last sum is bounded in absolute value by $\kappa_b=-\sum_{e\ge1}\log(1-b^{-e})<\infty$. Summing with weights $\lfloor M/d\rfloor$ gives an error $\le\kappa_b\sum_{d\le M}M/d=O(M\log M)$. $\square$

## 3. Transfer to irrationality exponents

**Lemma 5 (exponent transfer).** Let $x\in\mathbb R$, $b\ge2$, and let $(P_M,Q_M)$ be integer pairs, $M\ge M_0$, with
1. $|Q_M|\le b^{\alpha M^2+o(M^2)}$ and $0<|Q_Mx-P_M|\le b^{-\beta M^2+o(M^2)}$;
2. $P_MQ_{M+1}\ne P_{M+1}Q_M$ for all $M\ge M_0$;
3. a positive integer $D_M$ divides both $P_M$ and $Q_M$, with $D_M\ge b^{\gamma M^2+o(M^2)}$, where $0\le\gamma\le\alpha$ and $\beta+\gamma>0$.

Then $\mu(x)\le1+\dfrac{\alpha-\gamma}{\beta+\gamma}$.

*Proof.* Put $q'_M=Q_M/D_M$, $p'_M=P_M/D_M$, $r_M=|q'_Mx-p'_M|$. Then $|q'_M|\le b^{(\alpha-\gamma)M^2+o(M^2)}$, $0<r_M\le b^{-(\beta+\gamma)M^2+o(M^2)}$, and condition 2 still holds for $(p'_M,q'_M)$. Given $p/q$ with $q$ large, let $M$ be least such that $r_{M'}<1/(2q)$ for all $M'\ge M$. Then $r_{M-1}\ge1/(2q)$, so $(\beta+\gamma)(M-1)^2\le\log_bq\,(1+o(1))$. One of $M,M+1$, call it $M^*$, has $pq'_{M^*}\ne qp'_{M^*}$ (otherwise $p'_M/q'_M=p/q=p'_{M+1}/q'_{M+1}$, contradicting 2). Then $1\le|pq'_{M^*}-qp'_{M^*}|\le|q'_{M^*}|\,|qx-p|+q\,r_{M^*}<|q'_{M^*}|\,|qx-p|+\tfrac12$, so $|qx-p|>1/(2|q'_{M^*}|)\ge b^{-(\alpha-\gamma)(M+1)^2-o(M^2)}=q^{-\frac{\alpha-\gamma}{\beta+\gamma}-o(1)}$. Hence $|x-p/q|>q^{-1-\frac{\alpha-\gamma}{\beta+\gamma}-o(1)}$. $\square$

**Theorem 6 (cyclotomic content law).** Let $F$ be a power series and $b\ge2$. Suppose $A_M(q),B_M(q)\in\mathbb Z[q]$ are approximants with $P_M=b^{e_M}A_M(1/b)$, $Q_M=b^{e_M}B_M(1/b)$ for some $e_M\ge\deg A_M,\deg B_M$ satisfying 1 and 2 of Lemma 5 for $x=F(1/b)$. If $A_M$ and $B_M$ vanish at every primitive $d$-th root of unity with $m\mid d\le M$ to order at least $\lfloor M/d\rfloor-c$ ($c$ fixed), then
$$\mu(F(1/b))\le1+\frac{\alpha-\gamma_m}{\beta+\gamma_m},\qquad\gamma_m=\frac{1}{2\psi(m)}.$$

*Proof.* By Gauss's lemma (cyclotomic polynomials are monic and irreducible), $A_M=C\cdot A'_M$, $B_M=C\cdot B'_M$ in $\mathbb Z[q]$ with $C=\prod_{m\mid d\le M}\Phi_d^{\max(0,\lfloor M/d\rfloor-c)}$. Every $\Phi_d$ with $d\ge2$ is self-reciprocal, so $b^{\deg C}C(1/b)=C(b)$, an integer dividing both $P_M$ and $Q_M$. By Theorem 3 and Corollary 4 (the loss of $c$ per $d$ costs $O(M)$ in degree and $O(M\log M)$ in size) $C(b)\ge b^{\gamma_mM^2+o(M^2)}$. Apply Lemma 5. $\square$

The constant $\gamma_m$ depends only on $m$: the saving produced by vanishing along the orders divisible by $m$ is $1/\psi(m)$ of the full $q$-factorial saving $M^2/2$.
