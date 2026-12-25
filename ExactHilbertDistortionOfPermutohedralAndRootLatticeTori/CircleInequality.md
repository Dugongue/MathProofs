# A sharp inequality between intrinsic variance and mean resultant length on the circle

## 1. Notation and results

Let $\|t\|$ denote the distance from $t\in\mathbb R$ to $\mathbb Z$. For $N\ge2$ and $c\in\mathbb R^N$ put
- $Q(y)=\sum_{i<j}(y_i-y_j)^2=N\sum_jy_j^2-\big(\sum_jy_j\big)^2=N^2\operatorname{Var}(y)$, where $\operatorname{Var}(y)=\frac1N\sum_j(y_j-\bar y)^2$;
- $d_N(c)^2=\min_{m\in\mathbb Z^N}Q(c-m)$;
- $\Psi_N(c)=\sum_{i<j}\sin^2(\pi(c_i-c_j))$;
- $S(c)=\sum_je^{2\pi ic_j}$ and $r=|S|/N\in[0,1]$ (the mean resultant length);
- $C_N=\dfrac{N^2-1}{3N^2}$ and $K=K_N=\dfrac{N^2-1}{12N^2}$, the variance of $N$ equally spaced numbers with step $1/N$;
- $V_F(c)=\min_{a\in\mathbb R}\frac1N\sum_j\|c_j-a\|^2$, the intrinsic (Fréchet) variance of the points $c_j$ modulo $1$.

Expanding $\sin^2x=(1-\cos2x)/2$ and using $\sum_{i<j}\cos2\pi(c_i-c_j)=(|S|^2-N)/2$ gives $\Psi_N=(N^2-|S|^2)/4$, hence
$$C_N\Psi_N(c)=N^2K_N(1-r^2).$$

Think of $c_1,\dots,c_N$ as points on the circle $\mathbb R/\mathbb Z$ of length $1$. We use Jordan's inequality (J): $\sin(\pi x)\ge2x$ for $x\in[0,\frac12]$ (concavity of $\sin(\pi x)$ and its chord), so $\sin^2(\pi x)\ge4x^2$ for $|x|\le\frac12$, with equality only for $x\in\{0,\pm\frac12\}$.

**Theorem 1.1 (circle inequality).** For every $N\ge2$ and every $c\in\mathbb R^N$,
$$d_N(c)^2\le C_N\Psi_N(c),\qquad\text{equivalently}\qquad V_F(c)\le K_N(1-r^2).$$
Equality holds if and only if all $c_j$ are congruent modulo $1$ (both sides vanish) or $\{c_j\bmod1\}=\{a+k/N:k=0,\dots,N-1\}$ for some $a$ (the regular $N$-gon).

The two forms are equivalent because $d_N(c)^2=N^2V_F(c)$ (Lemma 2.1(b)).

**Theorem 1.2 (the smoothed cut, $N\ge4$).** Let $N\ge4$ and $c\in\mathbb R^N$. Let $\theta$ be a mean direction, that is $S=|S|e^{2\pi i\theta}$ (any $\theta$ if $S=0$). Choose $\tau\in\mathbb R/\mathbb Z$ at random with density $2\sin^2(\pi(\tau-\theta))$, and let $X(\tau)$ be the lift of the points $c_j$ to the interval $(\tau,\tau+1]$. Then
$$\mathbb E\operatorname{Var}X(\tau)\le K_N(1-r^2),$$
with equality if and only if the points form a regular $N$-gon or all coincide.

Since $\min_\tau\operatorname{Var}X(\tau)\ge V_F(c)$, Theorem 1.2 implies Theorem 1.1 for $N\ge4$ (with Lemma 2.1(b)).

**Corollary 1.3 (continuum version).** For every Borel probability measure $\mu$ on $\mathbb R/\mathbb Z$,
$$V_F(\mu):=\min_a\int\|x-a\|^2\,d\mu(x)\le\frac{1-|\hat\mu(1)|^2}{12},\qquad\hat\mu(1)=\int e^{2\pi ix}\,d\mu(x).$$
The uniform measure gives equality.

## 2. Cut lifts and the reference polygon

In Sections 2 to 6, $N\ge2$ and $c\in\mathbb R^N$ are fixed. None of $d_N$, $\Psi_N$, $V_F$, $r$ changes if the coordinates are permuted. Choose a sequence $(P_j)_{j\in\mathbb Z}$ that is non-decreasing, satisfies $P_{j+N}=P_j+1$, and such that $P_1,\dots,P_N$ are representatives of $c_1,\dots,c_N$ modulo $1$ in some order (for instance the representatives in $[0,1)$ in increasing order). The rotation $P_j\mapsto P_j-\theta$ (that is, $c\mapsto c-\theta\mathbf 1$) preserves this class of sequences and multiplies $S$ by $e^{-2\pi i\theta}$.

Define, for $i\in\mathbb Z$:
- $V_i=\operatorname{Var}(P_{i+1},\dots,P_{i+N})$, so $V_{i+N}=V_i$;
- $g_i=P_{i+1}-P_i\ge0$, so $\sum_{i=1}^Ng_i=1$;
- $\bar P=\frac1N\sum_{j=1}^NP_j$, the *reference regular polygon* $m_j=\bar P+(j-\frac{N+1}2)/N$, which satisfies $m_{j+N}=m_j+1$;
- $\delta_j=P_j-m_j$; then $\delta_{j+N}=\delta_j$ and $\sum_{j=1}^N\delta_j=0$; put $\|\delta\|^2=\sum_{j=1}^N\delta_j^2$.

Since $m_{i+1}-m_i=1/N$, we have $g_i=1/N+\delta_{i+1}-\delta_i$.

**Lemma 2.1 (cuts).** (a) For every $i$, $(P_{i+1},\dots,P_{i+N})$ is a reordering of $c-m$ for some $m\in\mathbb Z^N$; hence $d_N(c)^2\le N^2V_i$.
(b) $d_N(c)^2/N^2=\min_iV_i=V_F(c)$.

*Proof.* (a) The indices $i+1,\dots,i+N$ meet every residue class modulo $N$ once, and $P_{j+N}\equiv P_j\pmod1$; so the residues of $P_{i+1},\dots,P_{i+N}$ modulo $1$ are those of $c_1,\dots,c_N$. As $Q$ is symmetric and $Q=N^2\operatorname{Var}$, (a) follows.

(b) If $x=c-m$ with $m\in\mathbb Z^N$ has mean $\bar x$, then $\operatorname{Var}(x)=\frac1N\sum_j(x_j-\bar x)^2\ge\frac1N\sum_j\|c_j-\bar x\|^2\ge V_F(c)$. Conversely, let $a$ attain $V_F(c)$ (the function of $a$ is continuous and periodic). The indices $j$ with $P_j\in[a-\frac12,a+\frac12)$ form a set of consecutive integers (the sequence is non-decreasing) containing exactly one index from each residue class modulo $N$ (because $P_{j+lN}=P_j+l$); so they are $i+1,\dots,i+N$ for some $i$. A variance is at most the mean squared deviation about any point, so $V_i\le\frac1N\sum_{j=i+1}^{i+N}(P_j-a)^2=\frac1N\sum_j\|c_j-a\|^2=V_F(c)$. Together with (a): $d_N^2/N^2\le\min_iV_i\le V_F\le\min_x\operatorname{Var}(x)=d_N^2/N^2$. ∎

**Lemma 2.2 (jump).** $V_i-V_{i-1}=\frac2N\delta_i$ for every $i$.

*Proof.* The block of $V_i$ arises from the block of $V_{i-1}$ by replacing $P_i$ with $P_{i+N}=P_i+1$. The block of $V_{i-1}$ has mean $\bar x=\bar P+(i-1)/N$, since each such step adds $1/N$ to the mean. Replacing an entry $\alpha$ by $\alpha+1$ changes the mean of squares by $(2\alpha+1)/N$ and the square of the mean by $2\bar x/N+1/N^2$. So $V_i-V_{i-1}=\frac2N(P_i-\bar x)+\frac{N-1}{N^2}$. Since $m_i=\bar x-\frac{N-1}{2N}$, we have $P_i-\bar x=\delta_i-\frac{N-1}{2N}$, and the claim follows. ∎

**Summation by parts.** For $N$-periodic sequences $\alpha,\beta$, $\sum_{i=1}^N(\alpha_{i+1}-\alpha_i)\beta_i=\sum_{i=1}^N\alpha_i(\beta_{i-1}-\beta_i)$. With $\beta=V$ and Lemma 2.2,
$$\sum_{i=1}^N(\alpha_{i+1}-\alpha_i)V_i=-\frac2N\sum_{i=1}^N\alpha_i\delta_i .\tag{2.1}$$

**Lemma 2.3 (two averages).** $\displaystyle\frac1N\sum_{i=1}^NV_i=K+\frac{\|\delta\|^2}N$ and $\displaystyle\sum_{i=1}^Ng_iV_i=K-\frac{\|\delta\|^2}N$.

*Proof.* Since $P_j-\bar P=(j-\frac{N+1}2)/N+\delta_j$ and $\sum_{j=1}^N(j-\frac{N+1}2)^2=N(N^2-1)/12$,
$$V_0=K+\frac2{N^2}\sum_j\Big(j-\frac{N+1}2\Big)\delta_j+\frac{\|\delta\|^2}N .$$
By Lemma 2.2, $V_i=V_0+\frac2N\sum_{l=1}^i\delta_l$ for $1\le i\le N$, so $\frac1N\sum_{i=1}^NV_i=V_0+\frac2{N^2}\sum_{l=1}^N(N-l+1)\delta_l$. As $N-l+1=\frac{N+1}2-(l-\frac{N+1}2)$ and $\sum_l\delta_l=0$, the last sum is $-\frac2{N^2}\sum_l(l-\frac{N+1}2)\delta_l$, which cancels the middle term of $V_0$. For the second identity, $\sum_ig_iV_i=\frac1N\sum_iV_i+\sum_i(\delta_{i+1}-\delta_i)V_i$, and the last sum equals $-\frac2N\|\delta\|^2$ by (2.1). ∎

**Lemma 2.4 (the regular polygon).** For a bijection $\sigma:\{1,\dots,N\}\to\{0,\dots,N-1\}$ let $p^\sigma=(\sigma(1)/N,\dots,\sigma(N)/N)$. Then $d_N(p^\sigma)^2=(N^2-1)/12$.

*Proof.* For $m\in\mathbb Z^N$ the numbers $\sigma(i)/N-m_i$ lie in $\frac1N\mathbb Z$ and have distinct residues modulo $1$, so they are distinct; sorted as $y_1<\dots<y_N$ they satisfy $y_j-y_i\ge(j-i)/N$. Hence $Q\ge\sum_{i<j}(j-i)^2/N^2=(N^2-1)/12$, using $\sum_{i<j}(j-i)^2=\sum_{k=1}^{N-1}(N-k)k^2=N^2(N^2-1)/12$. Equality holds for $m=0$. ∎

## 3. The cosine-smoothed cut

**Proposition 3.1.** For $\theta\in\mathbb R$ let $w_i=w_i(\theta)=\int_{P_i}^{P_{i+1}}\big(1-\cos2\pi(\tau-\theta)\big)\,d\tau$. Then $w_i\ge0$, $\sum_{i=1}^Nw_i=1$, and
$$\sum_{i=1}^Nw_iV_i=K-\frac{L(\theta)}N,\qquad L(\theta):=\|\delta\|^2-\frac1\pi\sum_{j=1}^N\delta_j\sin2\pi(P_j-\theta).$$

*Proof.* The integrand equals $2\sin^2(\pi(\tau-\theta))\ge0$ and the intervals $[P_i,P_{i+1}]$, $1\le i\le N$, tile one period. With the $N$-periodic sequence $s_i=\sin2\pi(P_i-\theta)$ we have $w_i=g_i-(s_{i+1}-s_i)/(2\pi)$. By Lemma 2.3 and (2.1),
$\sum_iw_iV_i=K-\frac{\|\delta\|^2}N-\frac1{2\pi}\big(-\frac2N\sum_is_i\delta_i\big)=K-\frac{L(\theta)}N$. ∎

If $\tau$ has density $2\sin^2(\pi(\tau-\theta))$ on one period and $\tau\in(P_i,P_{i+1})$, the lift with coordinates in $(\tau,\tau+1]$ is $(P_{i+1},\dots,P_{i+N})$, whose variance is $V_i$; this event has probability $w_i$. So $\sum_iw_iV_i=\mathbb E\operatorname{Var}X(\tau)$.

**Corollary 3.2.** If $L(\theta)\ge NKr^2$ for some $\theta$, then $d_N(c)^2\le N^2\min_iV_i\le N^2\sum_iw_iV_i\le N^2K(1-r^2)=C_N\Psi_N(c)$, and the last inequality is strict if $L(\theta)>NKr^2$.

**Normalisation (†).** Choose $\theta$ with $S=Nr\,e^{2\pi i\theta}$ (any $\theta$ if $S=0$) and rotate by $\theta$. This changes none of $V_i$, $g_i$, $\delta_j$, $r$, and turns $L(\theta)$ into $L(0)$. From now on we assume
$$\sum_j\sin2\pi P_j=0,\qquad\sum_j\cos2\pi P_j=Nr,\qquad L:=L(0)=\sum_{j=1}^N\Big(\delta_j^2-\frac1\pi\delta_j\sin2\pi P_j\Big),$$
and our goal is $L\ge NKr^2$.

## 4. The spread regime

**Proposition 4.1.** Under (†), $L\ge Nr/(2\pi^2)$, with equality only if $\delta=0$. Hence $L\ge NKr^2$ whenever $r\le\rho_1:=\frac1{2\pi^2K}=\frac{6N^2}{\pi^2(N^2-1)}$, strictly if $0<r<\rho_1$, or if $r=0$ and $\delta\ne0$.

*Proof.* Put $\alpha_j=2\pi P_j$ and $u_j=2\pi\delta_j$, so $2\pi m_j=\alpha_j-u_j$. The $m_j$ are $N\ge2$ equally spaced points with step $1/N$, so $0=\sum_j\cos2\pi m_j=\sum_j(\cos\alpha_j\cos u_j+\sin\alpha_j\sin u_j)$. Also $2\pi^2L=\sum_j(u_j^2/2-u_j\sin\alpha_j)$ and $Nr=\sum_j\cos\alpha_j$. Adding the vanishing sum,
$$2\pi^2L-Nr=\sum_j\Big[\frac{u_j^2}2-\cos\alpha_j(1-\cos u_j)-\sin\alpha_j(u_j-\sin u_j)\Big].$$
By Cauchy–Schwarz, $\cos\alpha(1-\cos u)+\sin\alpha(u-\sin u)\le|(1-\cos u)+i(u-\sin u)|=|e^{iu}-1-iu|$, and
$$|e^{iu}-1-iu|=\Big|\int_0^ui(e^{it}-1)\,dt\Big|\le\int_0^{|u|}2|\sin(t/2)|\,dt\le\frac{u^2}2,$$
the last inequality being strict for $u\ne0$ since $2|\sin(t/2)|<t$ for $t>0$. So every bracket is $\ge0$, and $>0$ if $u_j\ne0$. Finally $Nr/(2\pi^2)\ge NKr^2$ if and only if $r=0$ or $r\le\rho_1$, strictly if $0<r<\rho_1$. ∎

## 5. The clustered regime

**Lemma 5.1.** $\Phi(x):=2x^2+4x\sin x-\pi^2(1-\cos x)\ge0$ for all real $x$, with equality exactly for $x\in\{0,\pm\pi\}$.

*Proof.* $\Phi$ is even and $\Phi(0)=0$. For $x\in(0,2\pi)$ write $x=2y$ with $y\in(0,\pi)$ and $v=y/\sin y$. Using $\sin2y=2\sin y\cos y$ and $1-\cos2y=2\sin^2y$,
$$\Phi(2y)=8y^2+16y\sin y\cos y-2\pi^2\sin^2y=8\sin^2y\,\big(\phi(y)-\tfrac{\pi^2}4\big),\qquad\phi(y)=v^2+2v\cos y .$$
With $v'=(\sin y-y\cos y)/\sin^2y$ a direct computation gives $\phi'(y)=2\cos y\,(\sin^2y-y^2)/\sin^3y$. Since $\sin y<y$ on $(0,\pi)$, $\phi'<0$ on $(0,\frac\pi2)$ and $\phi'>0$ on $(\frac\pi2,\pi)$, so $\phi(y)\ge\phi(\frac\pi2)=\frac{\pi^2}4$ with equality only at $y=\frac\pi2$. Hence $\Phi\ge0$ on $(0,2\pi)$ with equality only at $x=\pi$. For $x\ge2\pi$, $\Phi(x)\ge2x^2-4x-2\pi^2$, which is increasing for $x\ge1$ and equals $2(3\pi^2-4\pi)>0$ at $x=2\pi$. ∎

**Lemma 5.2 (decoupling).** For real $P,m$ put $h(P;m)=(P-m)^2-\frac1\pi(P-m)\sin2\pi P-\frac18\cos2\pi P$. Then $h(P;m)\ge\|m\|^2-\frac18$.

*Proof.* Both sides are invariant under $(P,m)\mapsto(P+k,m+k)$ for $k\in\mathbb Z$ and under $(P,m)\mapsto(-P,-m)$. So we may assume $|m|\le\frac12$ (then $\|m\|=|m|$) and $P\ge0$. Since $h(0;m)=m^2-\frac18$, it suffices to show $h(P;m)-h(0;m)\ge0$. Using $\frac18(1-\cos2\pi P)=\frac14\sin^2\pi P$,
$$h(P;m)-h(0;m)=\Big[P^2-\frac P\pi\sin2\pi P+\frac14\sin^2\pi P\Big]-2m\,F(P),\qquad F(P)=P-\frac{\sin2\pi P}{2\pi}.$$
As $F(P)\ge0$ for $P\ge0$ and $m\le\frac12$, the right side is at least its value at $m=\frac12$. Substitute $x=2\pi P-\pi$, so that $P-\frac12=x/(2\pi)$, $\sin2\pi P=-\sin x$ and $\sin^2\pi P=(1+\cos x)/2$. The value at $m=\frac12$ is
$$\Big(P-\frac12\Big)^2-\frac14+\frac14\sin^2\pi P-\frac1\pi\Big(P-\frac12\Big)\sin2\pi P=\frac{x^2}{4\pi^2}+\frac{x\sin x}{2\pi^2}-\frac{1-\cos x}8=\frac{\Phi(x)}{8\pi^2}\ge0$$
by Lemma 5.1. ∎

**Proposition 5.3.** Under (†), $L\ge N\big(K-\frac{1-r}8\big)$. Hence
$$L-NKr^2\ge N(1-r)\Big(K(1+r)-\frac18\Big),$$
which is $\ge0$ when $r\ge\rho_2:=\frac1{8K}-1=\frac{N^2+2}{2(N^2-1)}$, and $>0$ when $\rho_2<r<1$.

*Proof.* Each term of $L$ is $\delta_j^2-\frac1\pi\delta_j\sin2\pi P_j=h(P_j;m_j)+\frac18\cos2\pi P_j$. By Lemma 5.2 and $\sum_j\cos2\pi P_j=Nr$, $L\ge\sum_j\|m_j\|^2-\frac N8+\frac{Nr}8$. It remains to show $\sum_j\|m_j\|^2\ge NK$. The residues of $m_1,\dots,m_N$ modulo $1$ form a coset of $\frac1N\mathbb Z/\mathbb Z$; if $b$ is its least representative in $[-\frac12,\frac12)$, the representatives in $[-\frac12,\frac12)$ are $b,b+\frac1N,\dots,b+\frac{N-1}N$. Their sum of squares is at least $N$ times their variance, which is $NK$. Therefore $L-NKr^2\ge N\big[K(1-r^2)-\frac{1-r}8\big]=N(1-r)\big(K(1+r)-\frac18\big)$. ∎

## 6. Proofs of Theorems 1.1 and 1.2

**Lemma 6.1.** For $N\ge4$, $\rho_2<\rho_1$.

*Proof.* $\rho_2<\rho_1$ is equivalent to $\pi^2(N^2+2)<12N^2$, that is $N^2(12-\pi^2)>2\pi^2$. The left side increases with $N$, and for $N=4$ the inequality reads $18\pi^2<192$, which holds since $\pi^2<9.93$. ∎

*Proof of Theorem 1.1 for $N\ge4$.* Assume (†). By Lemma 6.1 every $r\in[0,1]$ satisfies $r\le\rho_1$ or $r\ge\rho_2$, so Propositions 4.1 and 5.3 give $L\ge NKr^2$, and Corollary 3.2 gives $d_N^2\le C_N\Psi_N$.

*Equality.* If $0<r<1$, then either $r<\rho_1$ (Proposition 4.1 is strict) or $r\ge\rho_1>\rho_2$ (Proposition 5.3 is strict). If $r=0$ and $\delta\ne0$, Proposition 4.1 is strict. In these cases $L>NKr^2$, and the inequality is strict by Corollary 3.2. The remaining cases are $r=1$, which means that all $c_j$ are congruent modulo $1$ and both sides vanish, and $r=0$ with $\delta=0$, which means $P_j=m_j$, a regular $N$-gon. For the regular $N$-gon both sides equal $(N^2-1)/12$: the left side by Lemma 2.4, the right side because $S=0$ and $C_NN^2/4=(N^2-1)/12$. Conversely a regular $N$-gon has $\delta=0$. ∎

*Proof of Theorem 1.2.* By Proposition 3.1, $\mathbb E\operatorname{Var}X(\tau)=\sum_iw_i(\theta)V_i=K-L(\theta)/N$ with $\theta$ the mean direction, and the argument above shows $L(\theta)\ge NKr^2$, strictly except for the regular $N$-gon and for coincident points. In those two cases equality holds: for the regular $N$-gon $\delta=0$ and $r=0$, so $L(\theta)=0=NKr^2$; for coincident points every $w_i$ vanishes except the one for the gap of length $1$, whose lift has variance $0$, and $K(1-r^2)=0$. ∎

*Proof of Theorem 1.1 for $N=2$.* Here $d_2(c)^2=\|t\|^2$ with $t=c_1-c_2$, and $C_2\Psi_2=\frac14\sin^2(\pi t)$. By (J), $\|t\|^2\le\frac14\sin^2(\pi\|t\|)=\frac14\sin^2(\pi t)$, with equality if and only if $\|t\|\in\{0,\frac12\}$: coincident points or the regular $2$-gon. ∎

**Lemma 6.2 (tangent line).** Let $G(g)=\big(\frac8{27}\sin^2\pi g-g^2\big)/(1-2g)$ for $g\in[0,\frac12)$ and $\kappa=4\sqrt3\pi/9$. Then $G(g)\ge\frac13+\kappa(g-\frac13)$ on $[0,\frac12)$, with equality only at $g=\frac13$; moreover $G(0)=0$ and $G>0$ on $(0,\frac12)$.

*Proof.* Let $\eta(g)=\frac8{27}\sin^2\pi g-g^2-(1-2g)\big(\frac13+\kappa(g-\frac13)\big)$. Then $\eta(\frac13)=\frac29-\frac19-\frac19=0$, $\eta'(\frac13)=\frac{4\sqrt3\pi}{27}-\frac\kappa3=0$, and $\eta''(g)=\frac{16\pi^2}{27}\cos2\pi g-2+4\kappa\ge\frac{16\sqrt3\pi}9-\frac{16\pi^2}{27}-2$. With $3.14<\pi<3.15$ and $\sqrt3>1.73$ this is $>9.65-5.89-2>0$. So $\eta$ is strictly convex with a double zero at $\frac13$, and $\eta>0$ elsewhere on $[0,\frac12)$; divide by $1-2g>0$. Positivity of $G$ on $(0,\frac12)$ follows from (J): $\frac8{27}\sin^2\pi g\ge\frac{32}{27}g^2>g^2$. ∎

*Proof of Theorem 1.1 for $N=3$.* Let $g_1,g_2,g_3\ge0$ be the gaps between consecutive points on the circle, $\sum_kg_k=1$; $C_3=\frac8{27}$. Cutting the circle inside gap $k$ gives a lift whose pairwise differences are $g_i$, $g_j$ and $g_i+g_j=1-g_k$ ($\{i,j,k\}=\{1,2,3\}$). By Lemma 2.1(a), $d_3^2\le Q_k:=\sum_ig_i^2+1-2g_k$. Moreover $\Psi_3=\sum_k\sin^2\pi g_k$, since $\sin^2\pi(1-g_k)=\sin^2\pi g_k$.

*Case some $g_{k_0}\ge\frac12$.* The differences $g_i,g_j$ ($i,j\ne k_0$) and $1-g_{k_0}$ lie in $[0,\frac12]$, so by (J) $Q_{k_0}\le\frac14\Psi_3\le\frac8{27}\Psi_3$, and the second inequality is strict unless $\Psi_3=0$, that is unless the points coincide.

*Case all $g_k<\frac12$.* For a probability vector $\lambda$, $\min_kQ_k\le\sum_k\lambda_kQ_k=\sum_k\big[g_k^2+\lambda_k(1-2g_k)\big]$, so it suffices that $\lambda_k\le G(g_k)$ for each $k$. Summing Lemma 6.2 over $k$ gives $\sum_kG(g_k)\ge1$, so $\lambda_k=G(g_k)/\sum_jG(g_j)$ works, and $d_3^2\le\frac8{27}\Psi_3$.

*Equality.* If $(g_k)\ne(\frac13,\frac13,\frac13)$, then $\sum_kG(g_k)>1$, so $\lambda_k<G(g_k)$ whenever $g_k>0$, and the $k$-th term is strict; terms with $g_k=0$ vanish on both sides, and some $g_k>0$. So equality forces the regular triangle (or coincident points, in the first case), and the regular triangle gives equality by Lemma 2.4. ∎

*Remark.* Writing $\theta_0=c_1-c_2$, $\theta_1=c_2-c_3$, $\theta_2=c_3-c_1$, the inequality of Theorem 1.1 for $N=3$ is the case $q=(1,1,1)$ of the weighted inequality $\min_{n\in\mathbb Z^3,\ \sum n_k=0}\sum_kq_k(\theta_k-n_k)^2\le\frac8{27}\sum_kq_k\sin^2(\pi\theta_k)$, proved for all $q\in[0,\infty)^3$ as Lemma 6.2 of the package *The hexagonal torus maximises the Hilbert distortion among flat 2-tori* by a different argument. The proof above is kept because it also gives the equality case in the form needed here.

This completes the proof of Theorem 1.1.

## 7. The continuum version

*Proof of Corollary 1.3.* Let $F$ be the distribution function of $\mu$ on $[0,1)$, $F^{-1}(u)=\inf\{x\in[0,1):F(x)\ge u\}$ (with $\inf\emptyset=1$), and let $\mu_N$ be the uniform measure on the points $x_j=F^{-1}((j-\frac12)/N)$, $j=1,\dots,N$ (repetitions allowed). With $U$ uniform on $(0,1)$, the variables $X=F^{-1}(U)$ and $Y=x_{\lceil NU\rceil}$ have laws $\mu$ and $\mu_N$. If $U\in((j-1)/N,j/N]$, both $X$ and $Y$ lie in $[F^{-1}((j-1)/N),F^{-1}(j/N)]$; summing the lengths of these intervals gives $\mathbb E|X-Y|\le1/N$, and the circular distance is at most $|X-Y|$.

For each $a$ the function $x\mapsto\|x-a\|^2$ is $1$-Lipschitz for the circular distance, because $|\|x-a\|^2-\|y-a\|^2|\le\|x-y\|(\|x-a\|+\|y-a\|)\le\|x-y\|$. Hence the two functions $a\mapsto\int\|x-a\|^2d\mu$ and $a\mapsto\int\|x-a\|^2d\mu_N$ differ by at most $1/N$ everywhere, and $|V_F(\mu)-V_F(\mu_N)|\le1/N$. Similarly $x\mapsto e^{2\pi ix}$ is $2\pi$-Lipschitz, so $|\hat\mu_N(1)-\hat\mu(1)|\le2\pi/N$ and $|\hat\mu_N(1)|^2\ge|\hat\mu(1)|^2-4\pi/N$.

By Theorem 1.1 in the $V_F$ form, applied to the $N$ points $x_j$, and $K_N\le\frac1{12}$,
$$V_F(\mu)\le V_F(\mu_N)+\frac1N\le\frac{1-|\hat\mu_N(1)|^2}{12}+\frac1N\le\frac{1-|\hat\mu(1)|^2}{12}+\Big(\frac\pi3+1\Big)\frac1N .$$
Let $N\to\infty$. For the uniform measure $V_F=\int_{-1/2}^{1/2}x^2\,dx=\frac1{12}$ and $\hat\mu(1)=0$. ∎
