# Exact one-bit entropy for union-closed families at small frequencies

Section 9 of [*The residual entropy curve of union-closed families*, Hexagon 2612.07043v1](https://hexagonmath.org/pdf/2612.07043v1#page=12) asks for the small-frequency limit of $E(u)/(u\log(1/u))$ and whether the one-bit formula holds throughout $0<u<1/2$. We prove the limit is $1/\log 2$ by proving exact equality on an interval adjoining zero. The full interval question remains open here.

## Statement

Use natural logarithms, put $\lambda=\log 2$, and write $h(x)=-x\log x-(1-x)\log(1-x)$ with the continuous endpoint values. For a finite union-closed family $S$ of at least two subsets of a finite ground set and a random member $Y$ of $S$, put

$$
E(u)=\sup_{S,Y}\frac{H(Y)}{\log |S|},
\qquad \Pr(i\in Y)\le u\quad\text{for all }i.
$$

The law may give some members zero probability. For a uniform member $X$ of any such family $\mathcal F$, let $X_{\le u}$ be its projection onto the coordinates of frequency at most $u$. Put

$$
R(u)=\inf_{\mathcal F}\frac{H(X\mid X_{\le u})}{\log |\mathcal F|}.
$$

**Theorem.** There exists $u_0>0$ such that for every $0<u<u_0$,

$$
E(u)=1-R(u)=\frac{h(u)}{\lambda}.
$$

The same identity holds at every $u=1-2^{-1/j}$ for integers $j\ge2$. In particular $E(u)/(u\log(1/u))\to1/\lambda$ as $u\downarrow0$. We give no explicit value for $u_0$.

The independent-union argument is due to [Gilmer](https://arxiv.org/abs/2211.09055). [Sawin](https://arxiv.org/abs/2211.11504) obtained the sharp two-sample inequality and studied sequential couplings. We first prove an independent-sample inequality for arbitrary sample counts, using the monotonicity behind [Ho's power inequality](https://arxiv.org/abs/2601.19327). To treat a continuum of small caps we couple just the last two samples. This makes the union exactly unbiased at constant input bias $u$, even when no integer number of independent samples would do so.

## Independent samples

For $j\ge2$ and $0<m<1$ with $m^j\ge1-m$, let $x$ be a random variable in $[0,1]$ with $\mathbb E x\ge m$. For independent copies $x_i$ we claim

$$
\mathbb E h\left(\prod_{i=1}^j x_i\right)
\ge \frac{h(m^j)}{h(m)}\,\mathbb E h(x). \tag{1}
$$

It suffices to treat mean $m$. Indeed, independently replacing $x$ by zero with probability $1-m/\mathbb E x$ multiplies the left side by $(m/\mathbb E x)^j$ and the right side by $m/\mathbb E x$.

Put $c=h(m^j)/h(m)$. Minimize the left side minus the right side over probability laws of mean $m$ on $[0,1]$. A minimizer $\mu$ exists by weak compactness and continuity, since the integrands are continuous on compact sets and taking a finite product of measures preserves weak convergence. Suppose the minimum is negative. Then $\mu$ gives positive mass to $(0,1)$. Writing $V$ for the product of $j-1$ independent samples from $\mu$, put

$$
\phi(t)=j\,\mathbb E h(tV)-c h(t).
$$

The right derivative along $(1-s)\mu+s\nu$ at $s=0$ is $\int\phi\,d(\nu-\mu)$ for every law $\nu$ of mean $m$. Thus $\mu$ minimizes $\int\phi\,d\nu$ at that mean. The minimum as a function of the prescribed mean is convex by mixing and bounded since $\phi$ is bounded. Take a supporting line at the interior point $m$. It is a lower bound for $\phi$ by considering point masses, and $\mu$ is supported on the contact set by equality of integrals.

For $0<t<1$,

$$
t(1-t)\phi''(t)=c-j\,\mathbb E\frac{V(1-t)}{1-tV}.
$$

Differentiation is valid locally inside the interval by boundedness of the differentiated integrands there, interpreting the term for $V=0$ by continuity. The right side increases strictly since $\Pr(0<V<1)>0$. After subtracting the line the function is therefore strictly concave and then strictly convex, allowing either interval to be empty. Its minima can occur only at zero and at most one further point. Indeed, a strictly concave initial segment has its minimum at an endpoint, and the remaining closed convex segment has a unique minimum. Thus $\mu$ is supported on $\{0,s\}$ for some $m\le s<1$ with mass $m/s$ at $s$.

For completeness, $Q(t)=t^{j-1}h(t)/h(t^j)$ is decreasing where $t^j\ge1-t$ in $(0,1)$. As in Section 4 of the Hexagon paper, put $U(t)=\log t\log(1-t)/h(t)$. Then

$$
\frac1{U(t)}=\int_0^1(t^r+(1-t)^r)\,dr,\qquad
\frac{tQ'(t)}{Q(t)}=\frac{U(t)-U(t^j)}{\log t}.
$$

The first identity follows by integration, the second by $th'(t)=h(t)+\log(1-t)$. Since $1/U$ is symmetric and concave, $U(t^j)\le U(t)$ for $1-t\le t^j\le t$. The ratio of the two entropy expectations for $\mu$ is therefore $m^{j-1}/Q(s)\ge m^{j-1}/Q(m)=c$, a contradiction. This proves (1).

## A coupled pair and an unbiased union

For small $u>0$ write

$$
m=1-u,\quad L=\log(1/u),\quad
k=\left\lceil\frac{\lambda}{-\log m}\right\rceil-2.
$$

Thus $ku\to\lambda$, and $m^{k+2}\le1/2\le m^{k+1}$. Choose $\theta\in[0,1]$ so that

$$
w(x,y)=\theta xy+(1-\theta)\min(x,y),\qquad
m^k w(m,m)=1/2.
$$

This is the joint absence probability of two bits of absence probabilities $x,y$ when we mix independent draws with a common uniform draw.

Let $p$ be any random variable in $[0,1]$ with $\mathbb E p\le u$. Take $k$ independent copies $p_i$ and, independently of these, any pair $p',p''$ each having the law of $p$. Write

$$
T=\prod_{i=1}^k(1-p_i),\qquad W=w(1-p',1-p'').
$$

We prove that for all sufficiently small $u$, uniformly over these choices,

$$
\frac{\mathbb E h(TW)}{\lambda}\ge \frac{\mathbb E h(p)}{h(u)}. \tag{2}
$$

Suppose there are violations along a sequence $u\downarrow0$. Put

$$
d=u-\mathbb E p,\quad v=\mathbb E(p-u)^2,\quad
a=d/u,\quad b=v/u,\quad s=a+b.
$$

Since $s=1-\mathbb E[p(1-p)]/u-2\mathbb E p+u$, passing to a subsequence we may assume $a\to A$, $b\to B$, $s\to S=A+B\in[0,1]$. We have $s>0$ at every violation, since $p=u$ almost surely gives equality.

### Comparing entropy deficits when $S<1$

The input deficit satisfies

$$
1-\frac{\mathbb E h(p)}{h(u)}\ge (1-o(1))s. \tag{3}
$$

Indeed $h(u)-\mathbb E h(p)=h'(u)d+\mathbb E D(p\Vert u)$ for the binary relative entropy $D(t\Vert u)=t\log(t/u)+(1-t)\log((1-t)/(1-u))$. Uniformly in $t$ we have $D(t\Vert u)\ge (1-o(1))L(t-u)^2$. For $t\le1/(2L)$ the second derivative in $t$ is at least $2L$ between $u$ and $t$, and the value and slope at $u$ vanish. For $t>1/(2L)$ use $D(t\Vert u)\ge t(L-\log(2L)-1)$ from $h(t)\le t\log(1/t)+t$, and $t\ge(t-u)^2$. Now $h'(u)\sim L$ and $h(u)\sim uL$, proving (3).

We use $1-h(z)/\lambda\le(2z-1)^2$. In fact, for $y=2z-1$, integration of the logarithmic series gives

$$
\lambda-h(z)=\sum_{r\ge1}\frac{y^{2r}}{2r(2r-1)}.
$$

The coefficients sum to $\lambda$ by passage to $y=1$. Also $w$ is 1-Lipschitz in each coordinate separately, so $\mathbb E(W-w(m,m))^2\le4v$. By the triangle inequality in $L^2$ and $0\le T\le1$,

$$
\begin{aligned}
\left(1-\mathbb E h(TW)/\lambda\right)^{1/2}
&\le \|2TW-1\|_2\\
&\le \|T/m^k-1\|_2+4\sqrt v.
\end{aligned}
$$

Independence gives the exact expression

$$
\|T/m^k-1\|_2^2=
(1+2d/m+v/m^2)^k-2(1+d/m)^k+1. \tag{4}
$$

If $0<S<1$, (4) tends to $2^{2A+B}-2\cdot 2^A+1=1+2^A(2^S-2)\le2^S-1<S$ by strict convexity. Since $v\to0$, this contradicts (3) at a violation. If $S=0$, expand $(1+y)^k=1+ky+O(k^2y^2)$ for $ky=o(1)$ and $y\ge0$. In (4) the linear terms in $d$ cancel, leaving $kv/m^2+O(s^2)\le(\lambda+o(1))s$. Since $v\le us$, the output deficit is at most $(\lambda+o(1))s$, again contradicting (3) because $\lambda<1$.

### The case $S=1$

Here $\mathbb E[p(1-p)]=o(u)$. We show that $\mathbb E h(p)\le o(1)\,uL\,\mathbb E h(T)$. This contradicts a violation of (2), since $h(TW)\ge W h(T)$ by concavity, $W$ is independent of $T$, and $\mathbb E W\ge1-2u$.

Split $p=r+b_*$ with $r=p\mathbf 1_{\{p\le1/2\}}$ and $b_*=p\mathbf 1_{\{p>1/2\}}$. Then $h(p)=h(r)+h(b_*)$ and $\mathbb E r\le2\mathbb E[p(1-p)]=o(u)$. To bound the large values, restrict to exactly one $p_i>1/2$ and use $h(yz)\ge z h(y)$ with $y=1-p_i$. This gives

$$
\mathbb E h(T)\ge k\,\mathbb E h(b_*)
\left(\mathbb E[(1-p)\mathbf 1_{\{p\le1/2\}}]\right)^{k-1}.
$$

The base is at least $1-3u$ by Markov's inequality. The power stays bounded below by a positive constant, so $\mathbb E h(b_*)=O(u)\mathbb E h(T)$.

For the small values use $1-p=(1-b_*)(1-r)$ and $h(yz)\ge z h(y)$ again. Change the law of each copy independently by the density $(1-b_*)/C$, with $C=1-\mathbb E b_*\ge1-u$, writing a tilde for expectation under the changed law. Then

$$
\mathbb E h(T)\ge C^k\,\widetilde{\mathbb E} h\left(\prod_{i=1}^k(1-r_i)\right),\qquad
q=\widetilde{\mathbb E} r=\mathbb E r/C=o(u).
$$

If $q=0$ the small part contributes zero. Otherwise $(1-q)^k\to1$ so (1) applies with mean $1-q$, giving

$$
\mathbb E h(T)\ge C^{k-1}\frac{h((1-q)^k)}{h(q)}\,\mathbb E h(r).
$$

Here $\widetilde{\mathbb E} h(r)=\mathbb E h(r)/C$ since $b_*r=0$. The factor $C^{k-1}$ stays bounded away from zero. With $J=\log(1/(kq))\to\infty$ and $1-(1-q)^k\sim kq$,

$$
uL\,\frac{h((1-q)^k)}{h(q)}
\sim uk\,\frac{LJ}{J+\log k}\longrightarrow\infty.
$$

This proves the claimed estimate for the small part as well. All possible subsequences of violations have been excluded, proving (2).

## From the bias inequalities to the family

Order the coordinates. For a random member $Y$ of $S$, at coordinate $i$ put $p=\Pr(i\in Y\mid Y_{<i})$. Then $\mathbb E p\le u$ and $\mathbb E h(p)=H(Y_i\mid Y_{<i})$.

For sufficiently small $u$ take $k$ independent copies of $Y$ and a pair of further samples, independent of the first $k$, with the following joint law. Generate the pair successively in the coordinate order. At each coordinate use each sample's own conditional bit distribution given its past. With probability $\theta$ use fresh independent uniforms to generate the two absence events, and otherwise use one fresh common uniform with the two absence probabilities as thresholds. Use fresh mixture choices at each step. Each sample has the prescribed marginal distribution by induction, and the pair is independent of the first $k$ samples. The two histories within the pair may be dependent, as permitted in (2).

Let $Z$ be the union of all samples. Given all input histories before $i$, the probability of absence in $Z$ at $i$ is $TW$ in the notation of (2). Since those histories determine $Z_{<i}$,

$$
H(Z_i\mid Z_{<i})\ge\mathbb E h(TW)
\ge\frac{\lambda}{h(u)}H(Y_i\mid Y_{<i}).
$$

For $u=1-2^{-1/j}$, simply use $j$ independent copies and apply (1) at $m=1-u$, since $m^j=1/2\ge1-m$. The same bound follows. In both cases summing over $i$ gives $\log|S|\ge H(Z)\ge\lambda H(Y)/h(u)$ by union closure. A single bit of bias $u$ attains the resulting upper bound for $E(u)$.

## Uniform families

Projection preserves unions, so $H(X_{\le u})\le E(u)\log|\mathcal F|$, including the case of a constant projection. Hence $1-R(u)\le E(u)$. We give a direct matching lower bound using the integer multiplicity construction of Section 2 of the Hexagon paper.

Fix $0<v<u<1/2$. On all subsets $A$ of $[n]$ take the independent bit law $P$ of bias $v$. Set $M=n2^n$, $b_A=\lceil M P(A)\rceil$, $m=\sum_A b_A$. Then $M\le m\le M+2^n$. The law $b_A/m$ contains the law $P$ as a mixture component of weight $M/m$. Thus its entropy is at least $(M/m)n h(v)$ and its coordinate probabilities are at most $v+1/n$, which is below $u$ for large $n$.

To realize the multiplicities, take disjoint fresh ordered blocks $D_A$ of sizes $b_A-1$, with union $D$. Above each $A$ put the $b_A$ sets obtained by adjoining $D\setminus D_A$ and any initial segment of $D_A$, including the empty segment. Within a fibre they form a chain. Across distinct fibres the union contains all of $D$ and lies over the union of the original sets. This gives a union-closed family of $m$ distinct sets. The revealed coordinates include $[n]$, so the revealed entropy is at least $(M/m)n h(v)$. Divide by $\log m$ and let $n$ tend to infinity to obtain $1-R(u)\ge h(v)/\lambda$. Letting $v\uparrow u$ completes the proof.
