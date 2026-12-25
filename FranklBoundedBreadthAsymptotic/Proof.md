# Bounded breadth and the constant one half: proofs

**Status:** informal hand proof, for review.

## 0. Conventions

$F$ is a finite union-closed family of $m\ge2$ distinct sets with union $V$. $X,Y$ are independent uniform members and $X_i=\mathbf 1[i\in X]$. Write $p_i=P(i\in X)$ and $q_i=1-p_i$. Logarithms are natural unless marked, $M=\log m$, and $h(t)=-t\log t-(1-t)\log(1-t)$. For $J\subseteq V$, $X_J$ is the trace of $X$ on $J$.

The *breadth* of $F$ is the largest $k$ such that some $k$ members each contain a point in none of the other $k-1$. If $A_1,\dots,A_k$ are such members, then $A_1\subsetneq A_1\cup A_2\subsetneq\cdots$ is a chain of $k$ members, so breadth is at most height.

An *$\eta$-net* is a set $R\subseteq V$ such that every $i\in V$ has some $r(i)\in R$ with $P(X_i\ne X_{r(i)})\le\eta$. A maximal set of elements whose columns pairwise satisfy $P(X_i\neq X_j)>\eta$ is an $\eta$-net.

## 1. The deficit

For $x\in[0,1]$ let $\varphi(x)$ be the sequence
$$\varphi_j(x)=\frac{x(1-x^j)}{\sqrt{j(j+1)}}\qquad(j\ge1).$$

**Lemma 1.** For $x,y\in[0,1]$,
$$h(xy)=y\,h(x)+x\,h(y)-\langle\varphi(x),\varphi(y)\rangle,\qquad \|\varphi(x)\|^2\le2\mu(x),\quad \mu(x)=\min(x,1-x).$$

*Proof.* The identity is Peng's and Ganz's. The terms $-xy\log x-xy\log y$ cancel. For the rest use $-(1-t)\log(1-t)=t-\sum_{j\ge1}\frac{t^{j+1}}{j(j+1)}$ and $\sum_j\frac1{j(j+1)}=1$. The left-over is $\sum_j\frac{xy}{j(j+1)}(1-x^j-y^j+x^jy^j)$, which is the inner product.

For the norm, $\|\varphi(x)\|^2\le x^2\sum_j\frac1{j(j+1)}=x^2\le x$. With $\varepsilon=1-x>0$ we have $1-x^j\le\min(1,j\varepsilon)$. Put $L=\lfloor1/\varepsilon\rfloor$. Then
$$\|\varphi(x)\|^2\le\sum_{j\le L}\frac{j^2\varepsilon^2}{j(j+1)}+\sum_{j>L}\frac1{j(j+1)}\le L\varepsilon^2+\frac1{L+1}\le2\varepsilon.\qquad∎$$

**Lemma 2.** Let $a\in[0,1]$ be a random variable with $E\mu(a)\le\eta<1$, and let $b=E\varphi(a)$. Then $\|b\|^2\le\delta(\eta)\,E\,h(a)$ with $\delta(\eta)=8/\log(1/\eta)$.

*Proof.* By the triangle inequality and Lemma 1, $\|b\|\le E\sqrt{2\mu(a)}$. Put $\gamma=\sqrt\eta$ and split at $\mu\le\gamma$. By $(s+t)^2\le2s^2+2t^2$ and Cauchy–Schwarz,
$$\|b\|^2\le4E[\mu\mathbf 1_{\mu\le\gamma}]+4P(\mu>\gamma)\,E[\mu\mathbf 1_{\mu>\gamma}].$$
Since $h(a)\ge\mu\log(1/\mu)$, the first term is at most $\frac4{\log(1/\gamma)}E[h\mathbf 1_{\mu\le\gamma}]$, and $4/\log(1/\gamma)=\delta(\eta)$. Since $h\ge2\log2\cdot\mu\ge\mu$ (concavity) and $P(\mu>\gamma)\le\eta/\gamma=\sqrt\eta$ (Markov), the second is at most $4\sqrt\eta\,E[h\mathbf 1_{\mu>\gamma}]$. Finally $4\sqrt\eta\le\delta(\eta)$, because $\sqrt\eta\log(1/\eta)\le2/e<2$. ∎

## 2. Revealing a net first

Fix an order of $V$ and write $X_{<i}$ for the bits before $i$. Put
$$a_i=P(X_i=0\mid X_{<i}),\qquad h_i=E\,h(a_i),\qquad b_i=E\varphi(a_i).$$
Then $E a_i=q_i$, and $\sum_{i\in I}h_i=H(X_I)$ for every initial segment $I$.

**Lemma 3.** (a) $M\ge\sum_iE\,h(a_ia_i')$, where $a_i'$ is an independent copy of $a_i$, and $E\,h(a_ia'_i)=2q_ih_i-\|b_i\|^2\ge0$.
(b) If the order starts with an $\eta$-net $R$, then $\|b_i\|^2\le\delta(\eta)h_i$ for every $i\notin R$.

*Proof.* (a) $X\cup Y\in F$, so $M\ge H(X\cup Y)$. By the chain rule and because conditioning on the finer history $(X_{<i},Y_{<i})$ lowers entropy, $H(X\cup Y)\ge\sum_iE\,h(a_ia_i')$, where $a'_i$ is computed from $Y$. Take expectations in Lemma 1, using independence.

(b) For $i\notin R$ the history contains $X_{r(i)}$, so $\mu(a_i)\le P(X_i\ne X_{r(i)}\mid X_{<i})$. Hence $E\mu(a_i)\le\eta$, and Lemma 2 applies. ∎

This is the point of the argument. The loss is quadratic in the undecided part of a single sample. Once the net is known each sample is rarely undecided at $i$, and two independent samples are almost never undecided together.

**Theorem 4.** Let $0<\zeta<1/2$, let $R$ be an $\eta$-net with $\eta=e^{-8/\zeta}$, and let $J=\{i:p_i>1/2-\zeta\}$. Then
$$H(X_J\mid X_{V\setminus J})\ \ge\ \frac{\zeta}{1+\zeta}\,M-|R|\log2 .$$
If $J=\varnothing$, then moreover $H(X_R)>(3+\sqrt5)\,\zeta M$, and so $|R|>(3+\sqrt5)\,\zeta\log_2m$.

*Proof.* Here $\delta(\eta)=\zeta$. Order $V$ as $R$, then $V\setminus(J\cup R)$, then $J\setminus R$. Drop the nonnegative terms of Lemma 3(a) for $i\in R\cup J$. For the others $2q_i\ge1+2\zeta$, so $M\ge(1+\zeta)\sum_{i\notin J\cup R}h_i$. The sum is $H(X_{R\cup(V\setminus J)})-H(X_R)\ge H(X_{V\setminus J})-|R|\log2$, and $H(X_{V\setminus J})=M-H(X_J\mid X_{V\setminus J})$ because $X$ is uniform. Rearranging gives the first claim.

Now let $J=\varnothing$. On $R$ use the inequality of Alweiss, Huang and Sellke, $h(xy)\ge\frac\phi2\,(x\,h(y)+y\,h(x))$ with $\phi=\frac{1+\sqrt5}2$. It gives $E\,h(a_ia_i')\ge\phi q_ih_i$. With $H_R=H(X_R)=\sum_{i\in R}h_i$ and $q_i\ge\frac12+\zeta$,
$$M\ \ge\ \phi(\tfrac12+\zeta)H_R+(1+\zeta)(M-H_R),$$
so $\zeta M\le H_R\,\big[1+\zeta-\phi(\tfrac12+\zeta)\big]=H_R\,\big[\tfrac{2-\phi}2-(\phi-1)\zeta\big]<\tfrac{3-\sqrt5}4H_R$. Since $\frac4{3-\sqrt5}=3+\sqrt5$, the second claim follows, and $H_R\le|R|\log2$. ∎

Taking for $R$ a maximal set of pairwise far columns gives statement 1 of the README. The order of magnitude is right in general: the power set $2^{[n]}$ has $\log_2m=n$ pairwise far columns.

## 3. Bounded breadth

**Lemma 5.** If $F$ has breadth at most $d$, then for $0<\eta<1$ there is an $\eta$-net with at most $K(d,\eta)=e(d+1)(2e/\eta)^d$ elements.

*Proof.* Consider the columns $F_i=\{A\in F:i\in A\}$ as subsets of $F$. Suppose they shatter a set $S\subseteq F$ of members. Then for each $s\in S$ there is an $i$ with $F_i\cap S=\{s\}$, so $s$ contains a point in no other member of $S$. Hence $|S|\le d$, and the columns form a set system of VC-dimension at most $d$ on $F$ with the uniform measure. By Haussler's packing theorem (J. Combin. Theory Ser. A 69, 1995), a collection of its sets pairwise at distance more than $\eta$ has at most $e(d+1)(2e/\eta)^d$ members. A maximal such collection is a net. ∎

**Theorem 6.** Let $F$ have breadth at most $d$, where $d\ge1$, and let $m\ge3$. Then some element has frequency greater than $\frac12-\dfrac{11d}{\ln\ln m}$.

*Proof.* Let $\zeta=\frac12-\max_ip_i$ and assume $\zeta>0$. Also $\zeta<\frac12$, as some set is nonempty. Theorem 4 with $J=\varnothing$ (note $J$ is defined by a strict inequality) and Lemma 5 give
$$(3+\sqrt5)\,\zeta\log_2m<e(d+1)(2e)^d\,e^{8d/\zeta}.$$
Take logarithms and use $\ln(1/\zeta)\le1/\zeta$, $\ln(d+1)\le d$ and $\ln(2e)<2$:
$$\ln\ln m\le\ln\log_2m<\frac1\zeta+1+d+2d+\frac{8d}\zeta\le\frac{9d}\zeta+4d\le\frac{11d}\zeta,$$
the last step because $\zeta\le\frac12$. ∎

**Theorem 7.** Let $F$ have breadth at most $d$ and let $0<\zeta<\frac12$. The number of distinct incidence columns with frequency above $\frac12-\zeta$ is at least $\frac{\zeta}{1+\zeta}\log_2m-K(d,e^{-8/\zeta})$. In particular, for fixed $d$ and $k$, the $k$-th largest frequency among distinct columns is at least $\frac12-o(1)$ as $m\to\infty$.

*Proof.* If $J$ has $k$ distinct columns, then $H(X_J\mid X_{V\setminus J})\le H(X_J)\le k\log2$. Use Theorem 4 and Lemma 5. ∎

**Corollary 8.** Let $c^{(d)}$ be the infimum of $\max_ip_i$ over families of breadth at most $d$. Then $c^{(d)}\le\frac12$. If $c^{(d)}<\frac12$, the infimum is attained, and every family of breadth at most $d$ with $\max_ip_i\le\frac12-\zeta$ has $\ln\ln m<11d/\zeta$.

*Proof.* The family $\{\varnothing,\{1\}\}$ gives $c^{(d)}\le\frac12$. The size bound is Theorem 6. Identifying equal columns changes neither $m$, nor the set of frequencies, nor the breadth, and then the ground set has at most $2^m$ points. So up to isomorphism only finitely many families have largest frequency at most $\frac12-\zeta$. If $c^{(d)}<\frac12$, take $\zeta=\frac12(\frac12-c^{(d)})$; the infimum is over a finite nonempty set. ∎

Consequently, for each $d$ and $\zeta$, the assertion "breadth at most $d$ implies a frequency above $\frac12-\zeta$" is a finite problem. For the unrestricted infimum the behaviour is opposite: Long (hexagon 2612.06645, Proposition 4) shows that it is not attained if it is below $\frac12$. The amplification behind that result takes products, which increase breadth.

## 4. Unbounded families whose frequencies stay away from 1

For breadth one (chains) the largest frequency tends to 1 as $m\to\infty$. This fails from breadth three on.

**Proposition 9.** Let $d=2h+1\ge3$ be odd. There are union-closed families of breadth at most $d$ with $m\to\infty$ and largest frequency tending to $1-\frac h{2d}=\frac{3d+1}{4d}$.

*Proof.* Let $V=\mathbb Z_d\times\{1,\dots,N\}$ and $\operatorname{out}(x)=\{x+1,\dots,x+h\}\subset\mathbb Z_d$. For $x\ne y$ exactly one of $y\in\operatorname{out}(x)$, $x\in\operatorname{out}(y)$ holds. A vector $\lambda\in\{0,\dots,N\}^{\mathbb Z_d}$ encodes the set $S_\lambda=\{(x,s):s\le\lambda_x\}$, and $S_\lambda\cap S_{\lambda'}=S_{\min(\lambda,\lambda')}$. Let $G$ consist of the $S_\lambda$ with

1. $\lambda\in\{0,N\}^{\mathbb Z_d}$, or
2. exactly one $x$ with $0<\lambda_x<N$, all other coordinates in $\{0,N\}$, and $\{y:\lambda_y=N\}\subseteq\operatorname{out}(x)$.

*$G$ is closed under intersection.* Let $\lambda,\lambda'\in G$. A coordinate of the minimum lies strictly between $0$ and $N$ only if it does so in $\lambda$ or in $\lambda'$. If no coordinate does, the minimum is of type 1. Suppose two different coordinates $x\ne y$ do. Then, up to exchange, $x$ is the intermediate coordinate of $\lambda$ and $y$ that of $\lambda'$, and $\lambda'_x=N$, $\lambda_y=N$. So $x\in\operatorname{out}(y)$ and $y\in\operatorname{out}(x)$, which is impossible. If exactly one coordinate $x$ is intermediate, say in $\lambda$, then the full coordinates of the minimum are full in $\lambda$, hence lie in $\operatorname{out}(x)$, and the minimum is of type 2.

*Count.* $|G|=2^d+d\,2^h(N-1)$. The number of $\lambda$ with $\lambda_z=N$ is $2^{d-1}+h\,2^{h-1}(N-1)$, because $z\in\operatorname{out}(x)$ for exactly $h$ values of $x$.

*The family.* Let $F=\{V\setminus S:S\in G\}$, which is union-closed. The element $(z,s)$ lies in $V\setminus S_\lambda$ iff $\lambda_z<s$, so its frequency is largest for $s=N$. There it equals $1-\frac{2^{d-1}+h2^{h-1}(N-1)}{2^d+d2^h(N-1)}\to1-\frac h{2d}$.

*Breadth.* Let $V\setminus S_{\lambda^1},\dots,V\setminus S_{\lambda^k}$ have private points $(x_j,s_j)$. So $(x_j,s_j)\notin S_{\lambda^j}$ and $(x_j,s_j)\in S_{\lambda^l}$ for $l\ne j$. If $x_j=x_l$ with $j\ne l$ and $s_l\le s_j$, then $(x_l,s_l)\in S_{\lambda^l}$, because $S_{\lambda^l}$ contains the higher point $(x_j,s_j)$. This is a contradiction. So the $x_j$ are distinct and $k\le d$. ∎

For $d=3$ the family has $6N+2$ members and largest frequency $\frac{5N+1}{6N+2}$. It is a cyclic arrangement of three chains in which a partly filled chain allows only the next chain to be full. As $d\to\infty$ the limits decrease to $\frac34$. We do not know whether limits below $\frac34$ occur at bounded breadth.

## 5. External inputs

* The inequality $h(xy)\ge\frac\phi2(xh(y)+yh(x))$: Alweiss, Huang, Sellke, arXiv:2211.11731. It is used only for the constant $3+\sqrt5$. Without it, the first part of Theorem 4 with $J=\varnothing$ gives $|R|\ge\frac{\zeta}{1+\zeta}\log_2m$, which suffices for all qualitative statements.
* Haussler's packing theorem. Any bound depending only on $d$ and $\eta$ would do for the qualitative statements.
* The identity in Lemma 1: X. Peng (hexagon 2612.00255) and D. Ganz (hexagon 2612.04713). Its proof is included.
